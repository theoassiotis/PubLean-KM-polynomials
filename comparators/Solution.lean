import CheckVocabulary
import KM

open KM MeasureTheory Filter Finset Set
open scoped ENNReal NNReal Topology BigOperators
open KM.GeneralGibbs KM.ScalingLimit KM.CoherentFactorLaw KM.CoherentFactorKernel
open KM.FactorizationExtremality KM.Remark114 KM.CoherentSpectralMass KM.HalfLineChambers
open DetStructures (CountingProbability)
namespace KMPaperCheck

/-- A destination-wise finite comparison transfers the positive-kernel
identity to a common real sum. -/
theorem proposition36 :
  ∀ (L : Lattice) (n : ℕ) (D : Increasing L n), D.Compatible →
    ∀ w : Chamber L (n+1) → ℝ, CountingProbability w →
      ∃ μ : Measure (ArrayPath L .increasing (n+1)),
        IsProbabilityMeasure μ ∧ ArrayPathFDD μ D.freeRates (D.legalGibbsMass w) ∧
        RowPathFDD μ (D.legalGibbsMass w) (fun a => ((increasingStateEquiv L n).symm a).row 0)
          (bottomKernel D.bottom) ∧
        (∀ i : Fin n, RowPathFDD μ (D.legalGibbsMass w)
          (fun a => ((increasingStateEquiv L n).symm a).row i.succ) (D.up i).upperKernel) ∧
        ∀ (T : ℝ), 0 < T → ∀ a : LegalState L .increasing (n+1),
          μ {f | PathSpace.eval T f = a} =
            ENNReal.ofReal (D.legalGibbsMass (evolveTop w D.topKernel T) a) :=
  KM.GeneralGibbs.proposition36

theorem proposition38 :
  ∀ (L : Lattice) (n : ℕ) (D : Alternating L n), D.Compatible →
    ∀ w : Chamber L (n+1) → ℝ, CountingProbability w →
      ∃ μ : Measure (ArrayPath L .alternating (2*n+1)),
        IsProbabilityMeasure μ ∧ ArrayPathFDD μ D.freeRates (D.legalGibbsMass w) ∧
        RowPathFDD μ (D.legalGibbsMass w) (fun a => ((alternatingStateEquiv L n).symm a).odd 0)
          (bottomKernel D.bottom) ∧
        (∀ i : Fin n, RowPathFDD μ (D.legalGibbsMass w)
          (fun a => ((alternatingStateEquiv L n).symm a).even i) (D.same i).upperKernel) ∧
        (∀ i : Fin n, RowPathFDD μ (D.legalGibbsMass w)
          (fun a => ((alternatingStateEquiv L n).symm a).odd i.succ) (D.up i).upperKernel) ∧
        ∀ (T : ℝ), 0 < T → ∀ a : LegalState L .alternating (2*n+1),
          μ {f | PathSpace.eval T f = a} =
            ENNReal.ofReal (D.legalGibbsMass (evolveTop w D.topKernel T) a) :=
  KM.GeneralGibbs.proposition38

theorem theorem104 {R : Rates} (hL : R.lattice = .halfLine) (hA : AdmissibleRates R)
    {w : Measure ℝ} (hw : SpectralMeasureSpec R w) (hc : IsCompact w.support)
    (t : ℝ) (ht : 0 ≤ t) {m : ℕ} (α : Fin m → ℝ) (hα : SourceRange R α) :
    let P := ofSourceRange hA.1 hL hw hc t ht α hα
    let p := factorPolynomial (List.ofFn α)
    ∃! μ : Measure InfiniteState, LawSpec hL (w := w) P μ ∧
      Correlations μ (paperFiniteKernel R w t p) ∧
      ∀ r : ℝ, SeparatedRadius w t p r → Correlations μ (contourKernel R w t p r) :=
  KM.CoherentFactorKernel.theorem104 hL hA hw hc t ht α hα

theorem remark114 {R : Rates} (hL : R.lattice = .halfLine)
    (hA : AdmissibleRates R) {w : Measure ℝ} (hw : SpectralMeasureSpec R w)
    {Iplus : ℝ} (hI : 0 < Iplus) (hS : w.support ⊆ Icc 0 Iplus)
    (hP : LaurentPositive R hL Iplus) (t : ℝ) (ht : 0 ≤ t)
    (p : Polynomial ℝ) (h₀ : p.eval 0 = 1)
    (hn : ∀ n y, 0 ≤ mass R hL false w (fun x => Real.exp (-t*x)*p.eval x) n y) :
    (fun n ν => mass R hL false w (fun x => Real.exp (-t*x)*p.eval x) n
      (sourceOrdered R hL ν)) ∈ (originalCoherentClass hA.1 hL).extremePoints ℝ :=
  KM.Remark114.remark114 hL hA hw hI hS hP t ht p h₀ hn

theorem remark114_factor {R : Rates} (hL : R.lattice = .halfLine)
    (hA : AdmissibleRates R) {w : Measure ℝ} (hw : SpectralMeasureSpec R w)
    {Iplus : ℝ} (hI : 0 < Iplus) (hS : w.support ⊆ Icc 0 Iplus)
    (hP : LaurentPositive R hL Iplus) (P : CoherentFactorLaw.Parameters R) :
    (fun n ν => mass R hL false w (CoherentFactorLaw.multiplier P) n
      (sourceOrdered R hL ν)) ∈ (originalCoherentClass hA.1 hL).extremePoints ℝ :=
  KM.Remark114.remark114_factor hL hA hw hI hS hP P

end KMPaperCheck
