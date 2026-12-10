import Core.Vocabulary
import KM

open KM MeasureTheory Filter Finset Set
open scoped ENNReal NNReal Topology BigOperators
open KM.ScalingLimit
namespace KMPaperCheck
open KM.PrefixProbability KM.TorusCharacteristic

private theorem finite_real_composition {α β : Type*} (f : α → ℝ) (g : β → ℝ)
    (hf : ∀ a, 0 ≤ f a) (hg : ∀ b, 0 ≤ g b)
    (h : (∑' a, ENNReal.ofReal (f a)) = ∑' b, ENNReal.ofReal (g b))
    (hfin : (∑' a, ENNReal.ofReal (f a)) ≠ ∞) :
    ∃ c : ℝ, HasSum f c ∧ HasSum g c := by
  let s := ∑' a, ENNReal.ofReal (f a)
  have hs : ENNReal.ofReal s.toReal = s := ENNReal.ofReal_toReal hfin
  refine ⟨s.toReal, ?_, ?_⟩
  · exact RecursiveHarmonic.hasSum_of_ofReal_tsum f s.toReal hf ENNReal.toReal_nonneg hs.symm
  · exact RecursiveHarmonic.hasSum_of_ofReal_tsum g s.toReal hg ENNReal.toReal_nonneg
      (h.symm.trans hs.symm)

open KM.Graphical.BlockDoobProjectionKM (kmDet_nonneg)
open KM.Graphical.BlockFlowProbability (kmDet_mass_row_le_one)

theorem theorem11_up_real (R : Rates) (hA : AdmissibleRates R) (n : ℕ)
    (t : ℝ) (ht : 0 ≤ t) (x : Chamber R.lattice (n+1)) (y : Chamber R.lattice n) :
    ∃ c : ℝ, HasSum (fun z => kmDet R false t x z * linkUp R z y) c ∧
      HasSum (fun z => linkUp R x z * kmDet R true t z y) c := by
  have hK := kmDet_nonneg R hA false t ht (n := n + 1)
  have hP := kmDet_nonneg R hA true t ht (n := n)
  have hL := UpIntertwining.linkUp_nonneg R hA.1 (n := n)
  have h := (MainIntertwinings.theorem11 R hA).1 n t ht x y
  simp only [compose, ← ENNReal.ofReal_mul (hK x _), ← ENNReal.ofReal_mul (hL x _)] at h
  apply finite_real_composition _ _ (fun z => mul_nonneg (hK x z) (hL z y))
    (fun z => mul_nonneg (hL x z) (hP z y)) h
  let w : ℝ≥0∞ := ENNReal.ofReal (∏ i, dualWeight R (y.val i).val)
  have hbound (z : Chamber R.lattice (n+1)) : ENNReal.ofReal (linkUp R z y) ≤ w := by
    classical
    unfold linkUp w
    split <;> simp
  have hle : (∑' z, ENNReal.ofReal (kmDet R false t x z * linkUp R z y)) ≤ w := by
    simp only [ENNReal.ofReal_mul (hK x _)]
    calc
      _ ≤ ∑' z, ENNReal.ofReal (kmDet R false t x z) * w :=
        ENNReal.tsum_le_tsum fun z => by
          gcongr
          exact hbound z
      _ = (∑' z, ENNReal.ofReal (kmDet R false t x z)) * w := ENNReal.tsum_mul_right
      _ ≤ 1 * w := by
        gcongr
        exact kmDet_mass_row_le_one R hA false ⟨t, ht⟩ x
      _ = w := one_mul w
  exact ne_top_of_le_ne_top ENNReal.ofReal_ne_top hle

theorem theorem11_same_real (R : Rates) (hA : AdmissibleRates R) (n : ℕ)
    (t : ℝ) (ht : 0 ≤ t) (x y : Chamber R.lattice n) :
    ∃ c : ℝ, HasSum (fun z => kmDet R true t x z * linkSame R z y) c ∧
      HasSum (fun z => linkSame R x z * kmDet R false t z y) c := by
  have hK := kmDet_nonneg R hA true t ht (n := n)
  have hP := kmDet_nonneg R hA false t ht (n := n)
  have hL := LinkIntertwining.linkSame_nonneg R hA.1 (n := n)
  have h := (MainIntertwinings.theorem11 R hA).2 n t ht x y
  simp only [compose, ← ENNReal.ofReal_mul (hK x _), ← ENNReal.ofReal_mul (hL x _)] at h
  apply finite_real_composition _ _ (fun z => mul_nonneg (hK x z) (hL z y))
    (fun z => mul_nonneg (hL x z) (hP z y)) h
  let w : ℝ≥0∞ := ENNReal.ofReal (∏ i, weight R (y.val i).val)
  have hbound (z : Chamber R.lattice n) : ENNReal.ofReal (linkSame R z y) ≤ w := by
    classical
    unfold linkSame w
    split <;> simp
  have hle : (∑' z, ENNReal.ofReal (kmDet R true t x z * linkSame R z y)) ≤ w := by
    simp only [ENNReal.ofReal_mul (hK x _)]
    calc
      _ ≤ ∑' z, ENNReal.ofReal (kmDet R true t x z) * w :=
        ENNReal.tsum_le_tsum fun z => by
          gcongr
          exact hbound z
      _ = (∑' z, ENNReal.ofReal (kmDet R true t x z)) * w := ENNReal.tsum_mul_right
      _ ≤ 1 * w := by
        gcongr
        exact kmDet_mass_row_le_one R hA true ⟨t, ht⟩ x
      _ = w := one_mul w
  exact ne_top_of_le_ne_top ENNReal.ofReal_ne_top hle

theorem theorem13_compact (R : Rates) (hL : R.lattice = .halfLine) (hR : PositiveRates R)
    (w : Measure ℝ) (hw : SpectralMeasureSpec R w) (hc : IsCompact w.support) :
    (∀ t : ℝ, 0 ≤ t → ∃! μ : Measure InfiniteState, PackedLaw R t μ) ∧
      ∀ t : ℝ, 0 ≤ t → ∀ r : ℝ, GoodRadius w r →
        ∀ μ : Measure InfiniteState, PackedLaw R t μ → Correlations μ (kernel R w t r) :=
  CompactMixedCorrelations.theorem13 R hL (CompactPaths.admissibleRates hR hL hw hc)
    (CompactPaths.dualDeterminate hR hL hw hc) w hw hc

theorem lemma21 (R : Rates) (hA : AdmissibleRates R) (t : ℝ) (ht : 0 ≤ t)
    (x y : Site R.lattice) :
    (∑' z : Site R.lattice, if z ≤ y then transitionMass R false t x z else 0) =
    (∑' z : Site R.lattice, if x ≤ z then transitionMass R true t y z else 0) := by
  have hL : R.lattice = .halfLine ∨ R.lattice = .bilateral := by cases R.lattice <;> simp
  rcases hL with hL | hL
  ·
    exact Graphical.NaturalSiegmundDuality.siegmund_duality R hA.1 hL
      (by simpa only [hL] using hA.2) t ht x y
  ·
    exact Graphical.BilateralSiegmundDuality.siegmund_duality R hA.1 hL
      (by simpa only [hL] using hA.2) t ht x y

theorem theorem14_and_105 :
  ∀ (R : Rates), R.lattice = .halfLine → PositiveRates R →
    ∀ (w : Measure ℝ), SpectralMeasureSpec R w → IsCompact w.support →
    ∀ (r : ℝ), GoodRadius w r →
    ∀ (τ η : ℝ), 0 < τ → 0 < η → ∀ z z' : Point,
      Tendsto (fun N : ℕ => KM.kernel R w ((N : ℝ) * τ) r
          (shiftPoint (displacement η N) z) (shiftPoint (displacement η N) z'))
        atTop (𝓝 (correctedKernel R w (η/τ) z z')) :=
  KM.ScalingLimit.theorem14_corrected

theorem proposition112 {Index : ℕ → Type*}
    (B : PositiveTorusBasis Index) {F : EventuallyUnit → ℂ}
    (hF : F ∈ torusMixtureClass B) (p : PMF (Index 0))
    (hfactor : ∀ n z, F (insertPrefix n z) = ∏ i, mixture B 0 p (fun _ => z i)) :
    F ∈ (torusMixtureClass B).extremePoints ℝ := by
  let B' : KM.FactorizationExtremality.PositiveTorusBasis Index :=
    ⟨B.value, B.coefficients, B.expansion, B.symmetric⟩
  exact KM.FactorizationExtremality.proposition112_eventuallyUnit B' hF p hfactor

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
  let E := CompactPaths.environment hR hL hw hc
  let μ := compactOccupationLaw hR hL hw hc τ η
  have hμ := compactOccupationLaw_correlations hR hL hw hc hτ hη
  refine ⟨μ, ⟨hμ, ?_, ?_⟩, ?_⟩
  · exact scaledOccupationLaw_tendsto E (bounded_goodRadius E) hτ hη
  · exact ae_interlacingConfiguration_compactOccupationLaw hR hL hw hc hτ hη
  · intro ν hν
    apply Subtype.ext
    exact @occupationCorrelations_unique (ν : Measure (Point → Bool))
      (μ : Measure (Point → Bool)) ν.2 μ.2 _ hν.1 hμ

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
      (Matrix.of fun i j => (singleLevelHoleKernel R w α l (z i) (z j) : ℂ)).det) :=
  ⟨singleLevelParticleCorrelations hR hμ l z hz, singleLevelHoleCorrelations hR hL hw hμ l z hz⟩

end KMPaperCheck
