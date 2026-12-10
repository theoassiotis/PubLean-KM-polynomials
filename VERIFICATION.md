# Verification

The package supplies source checks, statement consumers, transitive axiom checks
and two main-result Comparator suites for Lean 4.35.0. Their mathematical scope
is recorded in [CORRESPONDENCE.md](CORRESPONDENCE.md).
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) records the checks completed
and the limits of the historical evidence.

## Lightweight source checks

With Python 3.11 or later:

```sh
python3 verification/check.py
```

This checks the file inventory and hashes, executable Lean token contracts,
fixed public dependency revisions, the bundled companion path, the thirteen
challenge signatures and the confinement of intentional proof placeholders to
the two challenge files. It uses a lexer that handles nested comments and Lean
strings. Source hashes establish identity of the recorded source snapshot.
Mathematical statement correspondence is documented separately.

## Build and proof verification

Install the version of Lean selected by `lean-toolchain`. The dependency
manifest fixes all external revisions. The companion package is included
under `vendor/DetStructures` and needs no external source access.

```sh
lake exe cache get
lake build
```

### Compilation and axiom checks without Comparator

The following commands compile the complete companion library, both existing
solution suites, the frozen full-type consumers and the transitive axiom
reports. They do not invoke Comparator or independent kernels.

```sh
lake --no-cache build @detStructures/DetStructures
(
  set -eu
  config=lakefile.verification.toml
  test ! -e "$config"
  trap 'rm -f "$config"' EXIT
  cat lakefile.toml comparators/lakefile.fragment.toml > "$config"
  lake -f "$config" --no-cache build Core.Solution Solution
  lake -f "$config" env lean verification/Check.lean > .lake/statement-and-axiom.log
  cp verification/evidence/cloud-20261210/statement-types.lean.txt .lake/statement-types.lean
  lake -f "$config" env lean .lake/statement-types.lean
)
python3 verification/check.py --axiom-log .lake/statement-and-axiom.log
```

The full-type consumers use the frozen contracts in `verification/statements.json`.
This checks the exported solutions in the combined import environment. The
separate challenge import environments are checked by Comparator; their most
recent recorded outcomes are historical.

### Comparator checks

On Linux with Python 3.11 or later and Bubblewrap supporting user namespaces:

```sh
bash scripts/verify.sh
bash scripts/verify-comparator.sh --independent
```

Both script entry points run the same verification procedure. The optional
`--independent` mode invokes the official Comparator with `--paranoid`, adding
Lean paranoid, Lean4Lean, Nanoda, Con-Leche and Con-Ron to the default Lean
kernel. A nonzero launcher, timeout, statement-comparison or checker status
fails the run. `COMPARATOR_TIMEOUT` sets the timeout for each suite and defaults
to 90 minutes.

The script first runs the lightweight source checks and probes the sandbox.
It copies the recorded package into a new directory beneath
`.lake/release-verification`, adds the optional Comparator library targets
there, and resolves the pinned public dependencies. It runs the Core and
Extended Comparator suites, the ordinary `KM` build and
`verification/Check.lean`, then checks the thirteen transitive axiom reports.
The original Lake configuration keeps `KM` as its default target.

The Core suite covers eight statements, including both intertwinings as
convergent real sums, compact heat correlations, one-particle duality, scaling,
the particle/hole formulas and factorization extremality. The Extended suite
covers increasing and alternating Gibbs evolution, finite-factor correlations
and the two conditional original-row extremality applications. The existing
module names and their different trusted import closures are retained.
[Core configuration](comparators/core.json) · [Extended configuration](comparators/extended.json)

The thirteen intentional challenge placeholders are outside the ordinary
library build. Their matching solution proofs are checked against the challenge
types by Comparator. Accepted solution axiom dependencies are restricted to
`propext`, `Classical.choice` and `Quot.sound`. Explicit mathematical premises,
including Laurent positivity in the original-row extremality application,
remain part of the theorem statements.

Each run records commands, exit statuses, source metadata and logs in its own
`.lake/release-verification/run.*` directory. These commands perform proof
verification and can require substantial time and memory. The packaged
historical evidence has its own scope in the verification report.

## Container sandbox

When the host cannot create the namespaces required by Bubblewrap, the
included container image supplies a Linux environment for the same check.
Build it from the pinned base and mount the package and pinned toolchain.

```sh
docker build -t km-verification - < comparators/Dockerfile
docker run --rm --user "$(id -u):$(id -g)" \
  --security-opt seccomp=unconfined --security-opt systempaths=unconfined \
  --memory 11g --cpus 2 \
  -v "$(pwd):/project" -v "$(lean --print-prefix):/opt/lean:ro" \
  -w /project km-verification \
  env PATH=/opt/lean/bin:/usr/bin:/bin LEAN_NUM_THREADS=2 \
  bash scripts/verify-comparator.sh --independent
```

Dependency resolution requires access only to the pinned public repositories.
The compiler checks performed by Comparator use its Bubblewrap sandbox.
The container does not mount a Docker socket or credentials. Set resource
bounds appropriate to the host. The historical checks used this route with
network disabled after dependencies had been resolved.
