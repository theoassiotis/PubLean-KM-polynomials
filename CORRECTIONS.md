# Corrections and mathematical qualifications

This document concerns *Random Surface Growth and Karlin–McGregor
Polynomials*, arXiv:1709.10444v2, dated 14 February 2019. Numbering refers
to that version. Each item identifies a printed issue, a different proof
route, or a limitation of formalised scope.
[Paper](https://arxiv.org/pdf/1709.10444v2)
· [Full correspondence](CORRESPONDENCE.md)

| ID | Paper location | Kind |
| --- | --- | --- |
| C1 | §6 dual recurrence | Previous-degree polynomial |
| C2 | §6 dual spectral support | Support qualification |
| C3 | Proposition 6.3(4) | Original polynomial on the right |
| C4 | §7 (71)–(72), §1.4 | Row-length normalization |
| C5 | §8 (81)–(82), §10 (92)–(93) | Reciprocal factor and indices |
| C6 | Lemma 8.3 and Lemma 9.1 | Signed summability and confluent evaluation |
| C7 | Lemmas 9.8, 9.10, Corollary 9.11 | Nonnegative factor parameters |
| C8 | Remark 9.9, Theorem 10.4 (94)–(99) | Spectral-edge contour |
| C9 | Theorems 1.4 and 10.5 | Half of a threshold atom |
| C10 | §1.4 following Theorem 1.4, Remark 10.6 | Particle and hole tails |
| C11 | §3.2–§3.3, Propositions 3.6 and 3.8 | Generator and both compatibilities |
| C12 | Proposition 2.11 proof; Lemma 10.1 proof | Local display errors |
| P1 | Lemma 2.1, Remark 2.17, Proposition 11.2 | Alternative proof routes |
| L1 | Proposition 2.3 and §2.2 | Deterministic well-definedness and time scope |
| L2 | Remark 11.4 | Probability and Laurent-positivity premises |

## C1. Previous-degree term in the dual recurrence

The lower-degree term of the printed dual recurrence repeats
$\widehat Q_n$. It must use $\widehat Q_{n-1}$, as required by the
nearest-neighbour eigenpolynomial equation with
$\widehat\lambda(n)=\mu(n+1)$ and $\widehat\mu(n)=\lambda(n)$.
The positive killing rate at zero remains in the dual diagonal.
This fixes the polynomial family in the spectral results.
[Recurrence](KM/Spectral.lean) · [Polynomial identities](KM/PolynomialLemmas.lean)

## C2. Common enclosure of the spectral supports

The identity $d\widehat w(x)=x\,dw(x)/\lambda(0)$ can remove an isolated
atom at zero, so it does not imply equality of the two topological
supports. The formalisation uses the support inclusion
$\operatorname{supp}\widehat w\subseteq\operatorname{supp}w$ and a common
enclosing circle. This suffices for every parity of the kernel.
[Dual measure and inclusion](KM/DualSpectralMeasure.lean)
· [Circle and kernel](KM/Spectral.lean)

## C3. Original polynomial in Proposition 6.3(4)

The corrected identity is
$$
\sum_{k=n}^{\infty}
\langle\widehat\pi_k\widehat Q_k,f\rangle_{\widehat w}
=\langle Q_n,f\rangle_w,
$$
under the stated convergence and decay conditions. The printed statement
has $\widehat Q_n$ on the right while its proof concludes with $Q_n$.
For $f=1,n=1$ the dual tail is zero, but the printed right side is one
because $\widehat Q_1=1+\pi_1Q_1$. The corrected right side is zero.
The corrected tail identity enters the later convolution formulas.
[General tails](KM/SpectralTails.lean)
· [Exponential-polynomial instance](KM/NaturalSpectralExpansion.lean)

## C4. Harmonic normalization by actual row length

For a row of length $k$, the scalar multiplying the
determinant/Vandermonde quotient is
$$c_k=(-\lambda(0))^{\binom{k}{2}}.$$
Both sign and power exponents in (71) and (72) are thus
$\binom{n+1}{2}$ and $\binom n2$, respectively, replacing the printed
$\binom n2$ and $\binom{n-1}{2}$.

For the packed row $(0,1)$, $Q_1(x)=1-x/\lambda(0)$ gives quotient
$-1/\lambda(0)$. Its recursive positive harmonic is one, requiring
scalar $-\lambda(0)$. The printed scalar gives a negative value.
The correction identifies the positive harmonic functions and makes
the normalized links stochastic.
[Identification](KM/HarmonicPolynomialIdentification.lean)
· [Normalized links](KM/NormalizedLinks.lean)

## C5. Reciprocal coherent-mass factors and cylinder indices

The outer coherent-mass factor for actual row length $k$ is $c_k^{-1}$.
Equation (81) therefore uses
$(-1)^{\binom{n+1}{2}}/\lambda(0)^{\binom{n+1}{2}}$ and (82) uses
$(-1)^{\binom n2}/\lambda(0)^{\binom n2}$.
Replacing descending powers of $-x$ by powers of $x$ extracts
$(-1)^{\binom{k}{2}}$, leaving positive factor
$\lambda(0)^{-\binom{k}{2}}$.

At the original packed row $(0,1)$ with multiplier one the determinant
is $-\lambda(0)$, so the corrected factor gives mass one.
The identity $c_{n+1}^{-1}(-\lambda(0))^n=c_n^{-1}$ supplies upward
coherence. The correction propagates into (92)–(93) after harmonic
factors telescope. The PDF uses multiplicative old powers of
$\lambda(0)$; its HTML rendering uses reciprocals with the old
exponents. Destination entries in those determinants also use column
index $j$, replacing the repeated $i$.

These changes preserve the normalized-link cylinder law, the packed
identification and the coherent evolution formulas.
[Mass](KM/CoherentSpectralMass.lean)
· [Packed heat](KM/NaturalCoherentHeatMass.lean)
· [Cylinders](KM/CoherentFactorLawArray.lean)

## C6. Ordered convergence and the confluent origin

Pointwise convergence in Lemma 8.3 yields the determinant identity as
a natural-box limit at distinct spectral points. An unordered signed
chamber sum requires absolute summability. Coincident spectral values,
including the all-zero mass evaluation, require additional control.

The formalisation separates the box limit, a real HasSum theorem
under summability, and a mass theorem under confluent Taylor-pairing
conditions. Lemma 9.1 has the analogous sufficient criterion. For
polynomial times heat the actual total mass $\psi(0)^k$ is proved
directly.

The distinction is necessary even for reflected unit rates. Coefficients
$a_k=(-1)^k/(k+1)$ define an $L^2$ function whose relevant expansions
converge at the distinct points $0$ and $2$. The two-particle coherent
masses along $(0,k)$ have alternating sign and magnitude asymptotic
to $5k/4$. Both positive and negative tails diverge, preventing an
unordered finite signed measure from following from the pointwise
hypotheses alone. The heat-polynomial conclusions retain their scope.
[Ordered and unordered formulas](KM/CoherentGeneratingFunction.lean)
· [Confluent conditions](KM/SpectralTaylorPairings.lean)
· [Heat-polynomial mass](KM/SpectralEvolutionExpPolynomial.lean)

## C7. Nonnegative linear-factor parameters

Require $0\le a\le(2C)^{-1}$ in Lemma 9.8,
$0\le b\le(2\widehat C)^{-1}$ in Lemma 9.10, and both lower bounds
in Corollary 9.11. The weak upper endpoints remain included.

At rank one the original transition from zero to one for multiplier
$1-ax$ is $a\lambda(0)$ before multiplication by the positive harmonic
ratio. It is negative for negative $a$, which the printed upper bound
alone permits. The dual case uses its active birth rate.
This repairs positivity and supplies finite-factor probability laws.
[Linear factors](KM/SpectralLinearFactor.lean)
· [Source parameters](KM/CoherentFactorLawSource.lean)

## C8. Strict contour separation at the spectral edge

The weak factor bounds imply $I^+\le1/a$ for positive $a$, which permits
a root on the support endpoint. For reflected unit rates,
$C=\widehat C=2$, the support is $[0,4]$ and the permitted factor
$1-x/4$ has its root at the endpoint.

The finite kernel (99) uses reciprocal Taylor coefficients locally
at zero and applies throughout the weak factor range. Formula (97)
uses a positive-radius counterclockwise circle enclosing zero and the
support while excluding every positive factor root. A zero parameter
has no root. Theorem 10.4 includes the weak-endpoint probability law
and its finite kernel, and the contour formula at every separated
radius.
[Definitions](KM/CoherentFactorKernel.lean)
· [Contour comparison](KM/CoherentFactorContourIdentification.lean)
· [Theorem](KM/CoherentFactorCorrelations.lean)

## C9. Half of a threshold atom in the scaling limit

For $\alpha=\eta/\tau$ and $\tau,\eta>0$, the subtraction multiplier is
$$s_\alpha(x)=\mathbf1_{x>\alpha}+\tfrac12\mathbf1_{x=\alpha}.$$
The printed $\mathbf1_{x\ge\alpha}$ subtracts the whole threshold atom.
The exact heat-contour limit at an atom gives half the residue, and
compact spectral support allows atoms.

The corrected kernel retains the signed rank difference and uses the
active row measure for the atom. The printed formula is recovered when
that measure has no mass at the threshold.
[Definition](KM/ScalingStatements.lean)
· [Convergence and atom-free comparison](KM/ScalingTheorem.lean)

## C10. Lower tail for particles and upper tail for holes

At equal levels the corrected occupation multiplier is
$\mathbf1_{x<\alpha}+\frac12\mathbf1_{x=\alpha}$. The upper tail
in Remark 10.6 describes holes. The orthonormal basis is
$P_i^*=(-1)^i\sqrt{\varpi_i}\,q_i$, with positive leading coefficient.

Diagonal conjugation preserves the spectral multiplier and all
occupation determinants. For reflected unit rates at $\alpha=2$,
site-zero occupation tends to $1/2+1/\pi$ while the upper-tail value
is $1/2-1/\pi$. Thus conjugation cannot identify those particle laws.
The formalisation proves both particle and hole correlations, sharing
any threshold atom equally.
[Orthonormal kernels](KM/ScalingSingleLevel.lean)
· [Particle and hole formulas](KM/ScalingParticleHole.lean)

## C11. Generator and adjacent Gibbs compatibilities

The same-size rightward push uses the same upper index on both sides.
The diagonal is minus the sum of rates of clocks that change the legal
array or prefix. Blocked attempts contribute zero.

Proposition 3.6 uses (43) at the bottom and (42) at every interior
interface, with (41) defining the lift. Proposition 3.8 uses both (49)
and (50), including the rank-one bottom instance of (49). Equation
(50) alone can match an even row while its adjacent odd row has two
different time scales, so the row cannot have both proposed semigroups.
Both compatibility families are needed for the Gibbs induction.

The formal statements use the standing natural-boundary conditions
of §2.1, positive semigroup eigenfunctions and finite equal-size lifts.
They cover increasing and alternating layouts on both lattices.
[Inputs](KM/GeneralGibbsInputs.lean)
· [Generator](KM/GeneralGibbsGenerator.lean)
· [Statements](KM/GeneralGibbsStatements.lean)

## C12. Local proof-display errors

The alternate proof of Proposition 2.11 sums
$x'_j=y'_{j-1}+1,\ldots,y'_j$ but repeats $y'_j$ as both cumulative
endpoints. The subtracted endpoint is $y'_{j-1}$, by subtraction of
nested cumulative events; the first absent predecessor contributes
zero. The marginal theorem follows from the actual joint probability
representation.
[Marginals](KM/Graphical/BlockFlowLiteralProjection.lean)

The first expression for $\widehat\phi(i,j)$ in the proof of Lemma
10.1 must be $-\widehat\pi_i\mathbf1_{i<j}$. The printed expression
drops the hat while the definition preceding (75) and the next term
use the dual weight. The formal transfer uses that weight and divides
by $\lambda(0)$ at every upward step.
[Transfer dictionary](KM/PolynomialTransferDictionary.lean)
· [Contour comparison](KM/CoherentFactorContourIdentification.lean)

These are local calculation errors in the proofs of the stated marginal
and transfer identities.

## P1. Alternative proof routes

Theorem 1.1 is proved by one-particle Siegmund duality, killed
determinants, reversibility and convergent Cauchy–Binet sums, following
Remark 2.17. The block-kernel identities for the other route are also
proved.

Proposition 11.2 identifies the factorized integer-sequence law as
an independent product and applies the strong law to exchangeable
dominated summands. This proves the required extremality without a
general de Finetti decomposition theorem. The conclusions and stated
mathematical inputs are retained.
[Intertwinings](KM/MainIntertwinings.lean)
· [Exchangeable products](KM/ExchangeableProduct.lean)
· [Eventually-unit torus](KM/EventuallyUnitTorus.lean)

## L1. Deterministic schedules and the time domain

Per-site local finiteness of arrow schedules before Proposition 2.3
does not ensure paths at every later time. Up arrows at site $j\ge0$
at time $1-2^{-j-1}$ can make a path jump infinitely often before one.

The deterministic inverse claim requires well-defined paths and the
relevant attained cuts. The actual admissible Poisson field satisfies
its good-field conditions almost surely on all nonnegative intervals
simultaneously. The included coalescing field has nonnegative start
times. The all-real-start formulation is broader.
[Actual field](KM/Graphical/AdmissibleCoalescingLaw.lean)
· [Inverse cuts](KM/Graphical/NaturalInverseCut.lean)

## L2. Probability and Laurent positivity in Remark 11.4

The application requires nonnegative normalized coherent masses and
Laurent positivity of the actual normalized basis. These are the
probability premises in §8 after (82), §11.2 (108) and Proposition
11.2. A normalized polynomial alone need not give positive masses:
at $t=0$, $p(x)=1+ax$ with $a>0$ has $p(0)=1$ but rank-one mass
$-a\lambda(0)$ at site one, by
$x=\lambda(0)(1-Q_1(x))$ and orthogonality.

The arbitrary-polynomial theorem assumes nonnegative masses at all
ranks and proves mass one and coherence. The finite-factor theorem
derives mass nonnegativity. Both retain Laurent positivity of the
basis. General Laurent positivity and a classification of all extreme
points are outside the result.
[Extremality](KM/Remark114Extremality.lean)
· [Basis condition](KM/Remark114Basis.lean)
