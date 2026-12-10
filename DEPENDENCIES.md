# Dependencies

Lean 4.35.0 is selected by `lean-toolchain`. Mathlib is pinned at
`56a005855ea17e0b0958f73ec801ae140b0a1679`. The Lake manifests record
the full revisions of every public transitive dependency.

## Included companion code

`vendor/DetStructures` contains the complete mathematical source of the
required DetStructures library, with its namespace and import paths
preserved. It supplies finite determinant identities, countable
Cauchy–Binet, Markov-functions projection, path constructions and finite
Eynard–Mehta formulas. The root library proves the birth–death, wall,
spectral and limiting inputs for their applications here. The companion
mathematics is associated with
[arXiv:1910.09500v3](https://arxiv.org/abs/1910.09500v3).

The companion has a local Lake path and its own manifest. Its only external
Lake requirement is the same Mathlib revision as the root package.
It has no further companion-package dependencies. Analytic constructions
already ported into the companion are included in its source tree.
All included Lean files are listed in `verification/lean-sources.json`.
Source content identifiers and pinned public dependency URLs appear in
`verification/source.json`.

Public dependencies require network access on first setup unless cached.
The build obtains no companion source from another repository.

## Trusted comparator definitions

Core uses the rate, spectral, compactness, fixed-time process and
torus-character vocabulary. Extended uses the Gibbs inputs and observations,
coherent-factor laws and kernels, and the actual basis and collapsed link.
These modules bring supporting proofs through their import closures.
Solutions separately import the root library to use the proved results.
[VERIFICATION.md](VERIFICATION.md) gives the exact arrangement and scope.
Retained source notices appear in
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
