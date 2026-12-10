import KM.Statements
import KM.ScalingStatements
import KM.CompactPaths
import KM.InfiniteAlternating
import Mathlib.MeasureTheory.Measure.Portmanteau
import KM.PrefixProbability
import KM.TorusCharacteristic
import Mathlib.Analysis.Convex.Extreme

noncomputable section
attribute [local instance] Classical.propDecidable
open KM MeasureTheory Finset Set Polynomial
open scoped BigOperators Topology
namespace KMPaperCheck
open KM.PrefixProbability KM.TorusCharacteristic

/-- A normalized symmetric torus basis with a nonnegative Laurent
expansion. The coefficient PMF expresses exactly nonnegativity and total
mass one. Finite Laurent polynomials are included in this formulation. -/
structure PositiveTorusBasis (Index : ℕ → Type*) where
  value : (n : ℕ) → Index n → Prefix Circle n → ℂ
  coefficients : (n : ℕ) → Index n → PMF (Prefix ℤ n)
  expansion : ∀ n x, value n x = transform (coefficients n x).toMeasure
  symmetric : ∀ n x (σ : Equiv.Perm (Finset.Iic n)) z,
    value n x (fun i => z (σ i)) = value n x z

/-- The mixture in (114). -/
def mixture {Index : ℕ → Type*} (B : PositiveTorusBasis Index) (n : ℕ)
    (p : PMF (Index n)) (z : Prefix Circle n) : ℂ :=
  ∑' x, (p x).toReal • B.value n x z

/-- Infinite torus tuples with finitely many coordinates different from one. -/
def EventuallyUnit := {z : ℕ → Circle // {i | z i ≠ 1}.Finite}

def prefixIndex (n : ℕ) : (Finset.Iic n) ↪ ℕ := ⟨Subtype.val, Subtype.val_injective⟩

/-- A finite torus tuple followed by units, as in (115). -/
def insertPrefix (n : ℕ) (z : Prefix Circle n) : EventuallyUnit :=
  ⟨pad (prefixIndex n) z, (finite_range (prefixIndex n)).subset fun i hi => by
    by_contra h
    exact hi (pad_apply_of_not_mem _ _ h)⟩

/-- The probability mixture class (114)–(115) on eventually-unit tuples. -/
def torusMixtureClass {Index : ℕ → Type*} (B : PositiveTorusBasis Index) :
    Set (EventuallyUnit → ℂ) :=
  {F | ∀ n, ∃ p : PMF (Index n), (fun z => F (insertPrefix n z)) = mixture B n p}

/-- The source levels form a countable index for the Boolean product. -/
instance : Countable Level :=
  (show Function.Injective Level.height from by
    rintro (a | a) (b | b) h <;> simp [Level.height] at h ⊢ <;> omega).countable

/-- The usual weak topology on occupation probabilities. Elaborating the
instance here fixes its countability witness for both Comparator inputs. -/
def occupationWeakTopology : TopologicalSpace (ProbabilityMeasure (Point → Bool)) :=
  inferInstance

/-- The fixed-time packed array read at the displaced source levels. -/
def scaledPackedOccupation (E : KM.BoundedPaths.Environment) (τ η : ℝ) (N : ℕ) :
    ProbabilityMeasure (Point → Bool) :=
  ⟨(InfiniteAlternating.fixedTimeLaw E ((N : ℝ) * τ)).map
    (fun a z => decide (Occupied a (ScalingLimit.shiftPoint (ScalingLimit.displacement η N) z))),
    inferInstance⟩

def particleWeight (α x : ℝ) : ℝ :=
  if x < α then 1 else if x = α then 1/2 else 0

def orthonormalGauge (R : Rates) (l : Level) (i : ℕ) : ℝ :=
  (-1 : ℝ)^i * Real.sqrt (weight (activeRates R l.isDual) i)

def orthonormalPolynomial (R : Rates) (l : Level) (i : ℕ) : Polynomial ℝ :=
  C (orthonormalGauge R l i) * Q R l.isDual i

/-- The occupied-site kernel in the positive-leading orthonormal basis. -/
def singleLevelParticleKernel (R : Rates) (w : Measure ℝ) (α : ℝ) (l : Level)
    (i j : ℕ) : ℝ :=
  ∫ x, (orthonormalPolynomial R l i).eval x * (orthonormalPolynomial R l j).eval x *
    particleWeight α x ∂rowMeasure R w l

/-- The upper-tail kernel for holes, with half of any threshold atom. -/
def singleLevelHoleKernel (R : Rates) (w : Measure ℝ) (α : ℝ) (l : Level)
    (i j : ℕ) : ℝ :=
  ∫ x, (orthonormalPolynomial R l i).eval x * (orthonormalPolynomial R l j).eval x *
    ScalingLimit.saddleWeight α x ∂rowMeasure R w l

/-- Number of occupied sites in `[0,b)` on the selected level. -/
def occupationCount (ω : (Point → Bool)) (l : Level) (b : ℕ) : ℕ :=
  ((Finset.range b).filter fun x => ω (l, x) = true).card

/-- At most one particle of the first row can precede a matching particle of
the second. The use of `b` versus `b+1` in the second inequality encodes
`second_i < first_(i+1)`, including coincident sites on adjacent levels. -/
def interlacesAt (ω : (Point → Bool)) (first second : Level) (b : ℕ) : Prop :=
  occupationCount ω second (b + 1) ≤ occupationCount ω first (b + 1) ∧
  occupationCount ω first (b + 1) ≤ occupationCount ω second b + 1

/-- Both types of adjacent rows, with the weak inequality in the source
orientation and the strict inequality toward the next particle. -/
def InterlacingConfiguration (ω : (Point → Bool)) : Prop :=
  ∀ n b, interlacesAt ω (.original n) (.dual n) b ∧
    interlacesAt ω (.original (n+1)) (.dual n) b


end KMPaperCheck
