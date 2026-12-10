# Random surface growth and Karlin–McGregor polynomials

A Lean formalisation of [*Random Surface Growth and Karlin–McGregor
Polynomials*, arXiv:1709.10444v2](https://arxiv.org/abs/1709.10444v2).

The main results give the two semigroup intertwinings between noncolliding
birth–death chains and their Siegmund duals, the fully packed determinantal
correlation kernel for alternating push-block dynamics with a wall, and
general Gibbs evolution on increasing and alternating arrays. The scaling
limit includes spectral atoms and yields a unique limiting occupation law.
A factorization criterion proves extremality, with its application to the
Karlin–McGregor coherent measures conditional on Laurent positivity.

## Main declarations

- `KM.MainIntertwinings.theorem11` proves Theorem 1.1 on both source lattices.
- `KM.CompactMixedCorrelations.theorem13` proves the compact-support mixed-level correlations and existence and uniqueness of the packed law.
- `KM.CoherentFactorKernel.theorem104` gives coherent-factor correlations throughout the weak parameter range.
- `KM.GeneralGibbs.proposition36` and `KM.GeneralGibbs.proposition38` give the two Gibbs evolution results.
- `KM.ScalingLimit.theorem14_corrected` gives Theorems 1.4 and 10.5 with half the spectral mass at a threshold atom.
- `KM.ScalingLimit.scaledOccupationLaw_tendsto` gives weak convergence of the whole occupation-law sequence.
- `KM.FactorizationExtremality.proposition112_eventuallyUnit` proves Proposition 11.2.
- `KM.Remark114.remark114` and `KM.Remark114.remark114_factor` prove the conditional original-row applications.

[CORRESPONDENCE.md](CORRESPONDENCE.md) records hypotheses, supporting results
and omissions. [CORRECTIONS.md](CORRECTIONS.md) states printed issues,
alternative proofs and scope qualifications.

## Build

Install [Lean using elan](https://github.com/leanprover/elan).
Lean 4.35.0 is selected by `lean-toolchain` and public dependencies are
pinned by the Lake manifest. The required companion source is included
under `vendor/DetStructures` and resolved by a local Lake path.
[DEPENDENCIES.md](DEPENDENCIES.md) describes that arrangement.

```sh
lake exe cache get
lake build
```

## Verify

On Linux with Python 3.11 or later and Bubblewrap supporting user namespaces:

```sh
bash scripts/verify.sh
bash scripts/verify-comparator.sh --independent
```

The comparator has two suites covering thirteen statements and consequences.
Intentional placeholders occur only in the challenge files, with complete
proofs in the matching solutions. These challenges are outside the default
mathematical library build.
[VERIFICATION.md](VERIFICATION.md) describes commands and requirements.
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) records historical evidence
and the checks performed for this source snapshot.

## Licence

This project is licensed under the [Apache License 2.0](LICENSE).
Included source retains applicable notices and attributions.
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)
· [Citation](CITATION.cff) · [Mathematical references](REFERENCES.md)
