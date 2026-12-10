# Verification report

The mathematical source is *Random Surface Growth and Karlin–McGregor
Polynomials*, arXiv:1709.10444v2, dated 14 February 2019. The package uses Lean
4.35.0 and the external revisions listed in
[verification/source.json](verification/source.json). Its mathematical source
identifier is recorded in that file. The theorem correspondence and necessary
mathematical corrections are given in
[CORRESPONDENCE.md](CORRESPONDENCE.md) and [CORRECTIONS.md](CORRECTIONS.md).

## Historical proof evidence

On 5 December 2026, the two official sandboxed Comparator suites accepted all
thirteen configured statements. Both completed with exit status zero. The
Core suite contained eight targets and the Extended suite five. Each suite
passed statement matching, the permitted-axiom check and all six configured kernel
checks distributed with the pinned release:

- Lean paranoid and Lean default.
- Lean4Lean and Nanoda.
- Con-Leche and Con-Ron.

The historical Lean4Lean checks accepted 68,529 declarations for Core and
69,162 for Extended. Con-Leche and Con-Ron accepted 68,532 and 69,165
respectively. The distinct counts reflect the exported proof closures.
[Core evidence](verification/evidence/core-paranoid.txt)
· [Extended evidence](verification/evidence/extended-paranoid.txt)

The historical ordinary project build completed successfully with 3,973 Lake
jobs. Separate transitive axiom reports for all thirteen solution declarations
contained only `propext`, `Classical.choice` and `Quot.sound`.
[Build evidence](verification/evidence/ordinary-build.txt)
· [Core axiom evidence](verification/evidence/axiom-core.txt)
· [Extended axiom evidence](verification/evidence/axiom-extended.txt)

The first Core attempt failed statement matching for the weak-convergence
statement because the two import environments selected different proofs of
countability when constructing the same weak topology. The shared vocabulary
now names the weak topology explicitly, and the final Core run passed. An
additional Lean equality check identified it with the usual inferred topology.
The direct host sandbox probe also failed while setting up the user namespace.
The successful historical runs used Bubblewrap inside an offline Linux
container that supported the required namespaces. These launcher and initial
comparison failures are retained in the evidence record.
[Initial outcome](verification/evidence/initial-mismatch.txt)
· [Sandbox probes](verification/evidence/sandbox-probes.txt)

## Evidence correspondence

The mathematical Lean sources, namespaces, theorem signatures, proof source,
configuration theorem lists and permitted axioms are preserved in the package.
The companion mathematical source is included locally, and commentary has
been edited. Lexical comparisons against the inputs confirm preservation of
executable Lean tokens. The evidence index records the historical inputs,
the public evidence copies and their treatment.
[Evidence index](verification/evidence/index.json)
· [Lean source contracts](verification/lean-sources.json)
· [Statement contracts](verification/statements.json)

Historical Comparator results apply to their recorded inputs. The package
moves the checking files under `comparators/` and replaces the companion Git
source with the included local package. These path and dependency-resolution
changes have not received a new clean build or Comparator run. A fresh clean
build of this exact packaged snapshot is therefore not reported here.

## Preparation checks

The lightweight checks confirmed executable-token agreement for all 704
copied Lean files, 705 Lean source contracts including the new verification
consumer, dependency closure across 2,099 baseline local import edges, and
thirteen exact challenge signatures. File inventory, hashes, documentation
links and public-content checks passed. It checked that
intentional proof placeholders occur only in the designated challenge files,
that all public dependencies retain fixed revisions, and that the companion
source is present. The shell entry points were checked for syntax. These
checks did not elaborate Lean, export proofs, run kernels or invoke a clean
build. Their reproducible source checks are provided by
`python3 verification/check.py`.

No hosted workflow execution is part of this report. Reproduction commands and
the scope of each executable check appear in
[VERIFICATION.md](VERIFICATION.md).
