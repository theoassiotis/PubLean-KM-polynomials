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
source with the included local package. The Cloud checks below compiled this
arrangement and its solution/type consumers. Comparator and independent kernel
checks were not rerun. The historical evidence index is retained unchanged as
a record of the earlier inputs and preparation state.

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

## Cloud compilation — 10 December 2026

The tested release source is commit
`2ff5172689bdbd7482b8cb15ebc48bcae117cb6c`. A fresh isolated clone started
without root or vendored build artifacts. Its 743 tracked files matched the
source snapshot before compilation. All nine public dependencies were copied
from caches only after confirming the exact locked Git revision and clean
tracked source. No private companion artifacts were reused.

The environment was Linux x86_64 (kernel 6.18.64), Python 3.12.14 and the pinned
Lean 4.35.0 compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, with
`LEAN_NUM_THREADS=2`, a four-CPU quota and a 16 GiB memory limit. Toolchain,
public dependency revisions, mathematical source and original Lake files
were unchanged. The full commands, timings and statuses are recorded in the
[result record](verification/evidence/cloud-20261210/results.json).

| Check | Exit status | Elapsed seconds |
| --- | ---: | ---: |
| Default KM library build | 0 | 684.544 |
| Complete bundled DetStructures library | 0 | 148.839 |
| Core and Extended solution compilation | 0 | 9.957 |
| Thirteen exported type/axiom reports | 0 | 3.060 |
| Thirteen complete frozen-type consumers | 0 | 3.143 |
| Source and transitive axiom policy | 0 | 13.142 |

The default build completed 3,973 Lake jobs. Its command was
`lake --no-cache --no-ansi build`; the complete
companion target was `lake --no-cache --no-ansi build @detStructures/DetStructures`.
All 481 KM and 217 bundled companion Lean sources have freshly written
artifacts. The [compiled-source inventory](verification/evidence/cloud-20261210/compiled-sources.json)
records source and artifact hashes.

For solution checks, an additional temporary Lake configuration concatenated
the original configuration and the unchanged optional target fragment. It was
removed after checking. Both solution suites compiled, and
`verification/Check.lean` produced all thirteen transitive axiom reports.
Every report contains only `propext`, `Classical.choice` and `Quot.sound`.
The [full-type consumer](verification/evidence/cloud-20261210/statement-types.lean.txt)
also compiled: each solution proof was applied to its complete type from the
unchanged frozen statement ledger. These are ordinary Lean elaboration and
axiom checks, not fresh Comparator runs or independent kernel replays.

The first timing-launcher attempt exited 127 because `/usr/bin/time` was
unavailable; it did not invoke Lean. The retry used Python timing and resource
collection and completed successfully. Non-fatal existing lint/deprecation
warnings were retained in the build output; no source edits were made to
suppress them. The full-type consumers also emit unused-binder warnings;
all frozen binders are retained. Full command output is available for the
[KM build](verification/evidence/cloud-20261210/clean-build.txt),
[companion build](verification/evidence/cloud-20261210/companion-build.txt),
[solutions](verification/evidence/cloud-20261210/solution-build.txt),
[type and axiom reports](verification/evidence/cloud-20261210/statement-and-axiom.txt),
[frozen-type check](verification/evidence/cloud-20261210/frozen-types.txt), and
[axiom-policy check](verification/evidence/cloud-20261210/axiom-policy.txt).
Output treatment and original/public hashes are recorded in the result record;
absolute checkout/toolchain paths are normalized if present.

Only documentation, new verification evidence and the file inventory changed
after the tested source commit. Mathematical source contracts, definitions,
statements, proofs, original configuration and dependency pins remain identical.
The final [package check](verification/evidence/cloud-20261210/final-package-check.txt)
validates the refreshed inventory and source/axiom contracts. An intermediate
inventory check detected stale evidence hashes after an assembly path error;
the path and hashes were corrected without changing any Lean input. The earlier
mathematical scope, corrections and explicit conditional hypotheses remain as
recorded in the correspondence; compilation does not expand that scope.
No Comparator campaign, standalone proof export, independent kernel replay or
hosted workflow was run for these Cloud checks.
