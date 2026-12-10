import KM.Statements
import KM.GeneralGibbsStatements
import KM.ScalingStatements
import KM.CoherentFactorKernel
import KM.CoherentFactorLawSource
import KM.Remark114Branching
import Mathlib.Analysis.Convex.Extreme

/-! Shared source vocabulary for the offline Comparator challenge and solution.
The few local definitions reproduce audited vocabulary from proof modules
so the challenge need not import the exports it checks. -/
noncomputable section
open KM MeasureTheory Filter Finset Set
open scoped ENNReal NNReal Topology BigOperators
namespace KMPaperCheck

open KM.PrefixProbability KM.TorusCharacteristic KM.FactorizationExtremality
open KM.Remark114 KM.CoherentSpectralMass KM.HalfLineChambers
open DetStructures.KM.CountableCauchyBinet (Ordered)
/-- The coherent probability masses using the actual collapsed link. -/
def originalCoherentClass {R : Rates} (hR : PositiveRates R) (hL : R.lattice = .halfLine) :
    Set ((n : ℕ) → Ordered (n+1) → ℝ) :=
  (fun (p : (n : ℕ) → PMF (Ordered (n+1))) n ν => (p n ν).toReal) ''
    {p | ∀ n, (p (n+1)).bind (collapsedLink hR hL) = p n}

end KMPaperCheck
