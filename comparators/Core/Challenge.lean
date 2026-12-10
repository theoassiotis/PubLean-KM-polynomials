import Core.Vocabulary

open KM MeasureTheory Filter Finset Set
open scoped ENNReal NNReal Topology BigOperators
open KM.ScalingLimit
namespace KMPaperCheck
open KM.PrefixProbability KM.TorusCharacteristic

theorem theorem11_up_real (R : Rates) (hA : AdmissibleRates R) (n : ℕ)
    (t : ℝ) (ht : 0 ≤ t) (x : Chamber R.lattice (n+1)) (y : Chamber R.lattice n) :
    ∃ c : ℝ, HasSum (fun z => kmDet R false t x z * linkUp R z y) c ∧
      HasSum (fun z => linkUp R x z * kmDet R true t z y) c := by
  sorry

theorem theorem11_same_real (R : Rates) (hA : AdmissibleRates R) (n : ℕ)
    (t : ℝ) (ht : 0 ≤ t) (x y : Chamber R.lattice n) :
    ∃ c : ℝ, HasSum (fun z => kmDet R true t x z * linkSame R z y) c ∧
      HasSum (fun z => linkSame R x z * kmDet R false t z y) c := by
  sorry

theorem theorem13_compact (R : Rates) (hL : R.lattice = .halfLine) (hR : PositiveRates R)
    (w : Measure ℝ) (hw : SpectralMeasureSpec R w) (hc : IsCompact w.support) :
    (∀ t : ℝ, 0 ≤ t → ∃! μ : Measure InfiniteState, PackedLaw R t μ) ∧
      ∀ t : ℝ, 0 ≤ t → ∀ r : ℝ, GoodRadius w r →
        ∀ μ : Measure InfiniteState, PackedLaw R t μ → Correlations μ (kernel R w t r) := by
  sorry

theorem lemma21 (R : Rates) (hA : AdmissibleRates R) (t : ℝ) (ht : 0 ≤ t)
    (x y : Site R.lattice) :
    (∑' z : Site R.lattice, if z ≤ y then transitionMass R false t x z else 0) =
    (∑' z : Site R.lattice, if x ≤ z then transitionMass R true t y z else 0) := by
  sorry

theorem theorem14_and_105 :
  ∀ (R : Rates), R.lattice = .halfLine → PositiveRates R →
    ∀ (w : Measure ℝ), SpectralMeasureSpec R w → IsCompact w.support →
    ∀ (r : ℝ), GoodRadius w r →
    ∀ (τ η : ℝ), 0 < τ → 0 < η → ∀ z z' : Point,
      Tendsto (fun N : ℕ => KM.kernel R w ((N : ℝ) * τ) r
          (shiftPoint (displacement η N) z) (shiftPoint (displacement η N) z'))
        atTop (𝓝 (correctedKernel R w (η/τ) z z')) := by
  sorry

theorem proposition112 {Index : ℕ → Type*}
    (B : PositiveTorusBasis Index) {F : EventuallyUnit → ℂ}
    (hF : F ∈ torusMixtureClass B) (p : PMF (Index 0))
    (hfactor : ∀ n z, F (insertPrefix n z) = ∏ i, mixture B 0 p (fun _ => z i)) :
    F ∈ (torusMixtureClass B).extremePoints ℝ := by
  sorry

theorem scaling_weak {R : Rates} {w : Measure ℝ} (hR : PositiveRates R)
    (hL : R.lattice = .halfLine) (hw : SpectralMeasureSpec R w)
    (hc : IsCompact w.support) {τ η : ℝ} (hτ : 0 < τ) (hη : 0 < η) :
    ∃! μ : ProbabilityMeasure (Point → Bool),
      (∀ (k : ℕ) (z : Fin k → Point), Function.Injective z →
        ((μ : Measure (Point → Bool)).real {ω | ∀ i, ω (z i) = true} : ℂ) =
          (Matrix.of fun i j => correctedKernel R w (η / τ) (z i) (z j)).det) ∧
      Tendsto (scaledPackedOccupation (CompactPaths.environment hR hL hw hc) τ η)
        atTop (@nhds _ occupationWeakTopology μ) ∧
      (∀ᵐ ω ∂(μ : Measure (Point → Bool)), InterlacingConfiguration ω) := by
  sorry

theorem remark106 {R : Rates} {w : Measure ℝ} (hR : PositiveRates R)
    (hL : R.lattice = .halfLine) (hw : SpectralMeasureSpec R w)
    {α : ℝ} {μ : Measure (Point → Bool)} [IsProbabilityMeasure μ]
    (hμ : ∀ (k : ℕ) (z : Fin k → Point), Function.Injective z →
      (μ.real {ω | ∀ i, ω (z i) = true} : ℂ) =
        (Matrix.of fun i j => correctedKernel R w α (z i) (z j)).det)
    (l : Level) {k : ℕ} (z : Fin k → ℕ) (hz : Function.Injective z) :
    ((μ.real {ω | ∀ i, ω (l, z i) = true} : ℂ) =
      (Matrix.of fun i j => (singleLevelParticleKernel R w α l (z i) (z j) : ℂ)).det) ∧
    ((μ.real {ω | ∀ i, ω (l, z i) = false} : ℂ) =
      (Matrix.of fun i j => (singleLevelHoleKernel R w α l (z i) (z j) : ℂ)).det) := by
  sorry

end KMPaperCheck
