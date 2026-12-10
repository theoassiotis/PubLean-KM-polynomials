"""Validate the KM source snapshot, dependency pins and verification interfaces."""

from pathlib import Path
import argparse
import hashlib
import json
import re
import tomllib
from lean_lex import spans, token_hash, self_test

if not __debug__:
    raise SystemExit('Run Python without optimization so all checks execute.')
ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
CORE = {
    'KMPaperCheck.theorem11_up_real', 'KMPaperCheck.theorem11_same_real',
    'KMPaperCheck.theorem13_compact', 'KMPaperCheck.lemma21',
    'KMPaperCheck.theorem14_and_105', 'KMPaperCheck.proposition112',
    'KMPaperCheck.scaling_weak', 'KMPaperCheck.remark106',
}
EXTENDED = {
    'KMPaperCheck.proposition36', 'KMPaperCheck.proposition38',
    'KMPaperCheck.theorem104', 'KMPaperCheck.remark114',
    'KMPaperCheck.remark114_factor',
}
EXPECTED_NAMES = CORE | EXTENDED


def load(name):
    return json.loads((ROOT / name).read_text(encoding='utf-8'))


def validate():
    self_test()
    expected = {}
    for line in (ROOT / 'verification/files.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        path = ROOT / name
        assert re.fullmatch('[0-9a-f]{64}', digest), name
        assert path.resolve().is_relative_to(ROOT), name
        assert path.is_file() and not path.is_symlink(), name
        assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        assert name not in expected, name
        expected[name] = digest
    actual = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*')
              if p.is_file() and not any(part in {'.lake', '.git', '__pycache__'}
                                        for part in p.relative_to(ROOT).parts)}
    assert actual == set(expected) | {'verification/files.sha256'}, sorted(actual ^ (set(expected) | {'verification/files.sha256'}))
    assert not (ROOT / '.github').exists(), 'Unexpected automation directory'
    assert not any(p.is_symlink() for p in ROOT.rglob('*')
                   if not any(part in {'.lake', '.git'} for part in p.relative_to(ROOT).parts)), 'Unexpected symlink'
    contracts = load('verification/lean-sources.json')
    actual_lean = {p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*.lean')
                   if not any(part in {'.lake', '.git'} for part in p.relative_to(ROOT).parts)}
    assert actual_lean == set(contracts), 'Lean inventory mismatch'
    holes = []
    for rel, info in contracts.items():
        text = (ROOT / rel).read_text(encoding='utf-8')
        assert token_hash(text) == info['executable_token_sha256'], rel
        for kind, value in spans(text):
            if kind == 'identifier' and value in {'sorry', 'admit', 'axiom'}:
                holes.append((rel, value))
    expected_holes = [('comparators/Core/Challenge.lean', 'sorry')] * 8 + [('comparators/Challenge.lean', 'sorry')] * 5
    assert sorted(holes) == sorted(expected_holes), holes
    root_lock = load('lake-manifest.json')
    companion_lock = load('vendor/DetStructures/lake-manifest.json')
    for lock in (root_lock, companion_lock):
        for package in lock['packages']:
            if package['type'] == 'git':
                assert re.fullmatch('[0-9a-f]{40}', package['rev']), package
                assert package['url'].startswith('https://github.com/'), package
                assert package['url'].split('/')[3] in {'leanprover', 'leanprover-community'}, package
            else:
                assert lock is root_lock and package['type'] == 'path', package
                assert package['name'] == 'detStructures' and package['dir'] == 'vendor/DetStructures', package
    config = tomllib.loads((ROOT / 'lakefile.toml').read_text())
    companion = next(p for p in config['require'] if p['name'] == 'detStructures')
    assert companion.get('path') == 'vendor/DetStructures' and 'git' not in companion
    root_pins = {p['name']: p['rev'] for p in root_lock['packages'] if p['type'] == 'git'}
    companion_pins = {p['name']: p['rev'] for p in companion_lock['packages'] if p['type'] == 'git'}
    assert root_pins == companion_pins, 'Inconsistent public dependency pins'
    source = load('verification/source.json')
    assert (ROOT / 'lean-toolchain').read_text().strip() == source['lean'] == 'leanprover/lean4:v4.35.0'
    assert root_pins == {p['name']: p['rev'] for p in source['external_packages']}, 'Source record pins differ'
    mathematical = {name: value for name, value in contracts.items() if name != 'verification/Check.lean'}
    source_hash = hashlib.sha256(json.dumps(mathematical, sort_keys=True, separators=(',', ':')).encode()).hexdigest()
    assert source_hash == source['mathematical_source_sha256'], 'Mathematical source identifier differs'
    ledger = load('verification/statements.json')
    assert {s['declaration'] for s in ledger['statements']} == EXPECTED_NAMES
    for suite, names, module in [('core', CORE, 'Core.'), ('extended', EXTENDED, '')]:
        comparator = load('comparators/' + suite + '.json')
        assert set(comparator['theorem_names']) == names
        assert set(comparator['permitted_axioms']) == ALLOWED_AXIOMS
        assert not comparator.get('definition_names', [])
        assert comparator['challenge_module'] == module + 'Challenge'
        assert comparator['solution_module'] == module + 'Solution'
    for statement in ledger['statements']:
        name = statement['declaration'].split('.')[-1]
        rel = statement.get('challenge_file') or ('comparators/Core/Challenge.lean' if statement['declaration'] in CORE else 'comparators/Challenge.lean')
        challenge = (ROOT / rel).read_text()
        start = re.search(r'(?m)^theorem ' + re.escape(name) + r'\b', challenge).start()
        finish = challenge.index(':= by', start)
        assert token_hash(challenge[start:finish].rstrip()) == statement['signature_token_sha256'], name
    imports_complete(contracts)
    print(f'Source snapshot: {len(expected)} files checked.')
    print(f'Lean source contracts: {len(contracts)}.')
    print('Bundled companion source and fixed public dependency pins checked.')
    print('Thirteen challenge signatures and isolated placeholders checked.')


def imports_complete(contracts):
    for rel in contracts:
        text = ''.join(' ' if kind == 'comment' else value
                       for kind, value in spans((ROOT / rel).read_text()))
        for module in re.findall(r'(?m)^\s*(?:(?:public|private|meta)\s+)*import\s+(?:all\s+)?([\w.]+)', text):
            if module == 'KM' or module.startswith('KM.'):
                expected = module.replace('.', '/') + '.lean'
            elif module == 'DetStructures' or module.startswith('DetStructures.'):
                expected = 'vendor/DetStructures/' + module.replace('.', '/') + '.lean'
            elif module in {'Solution', 'Challenge', 'CheckVocabulary'} or module.startswith('Core.'):
                expected = 'comparators/' + module.replace('.', '/') + '.lean'
            else:
                continue
            assert expected in contracts, ('Unresolved bundled import', rel, module)
    print('Every KM, DetStructures and Comparator import resolves within the package.')


def axiom_log(path):
    text = Path(path).read_text(encoding='utf-8')
    reports = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S)
    found = set()
    for name, raw in reports:
        axioms = {word.strip() for word in raw.split(',') if word.strip()}
        assert axioms <= ALLOWED_AXIOMS, (name, axioms)
        found.add(name)
    assert EXPECTED_NAMES <= found, ('Missing axiom reports', sorted(EXPECTED_NAMES - found))
    print('All thirteen required transitive axiom reports use only permitted axioms.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    options = parser.parse_args()
    validate()
    if options.axiom_log:
        axiom_log(options.axiom_log)
