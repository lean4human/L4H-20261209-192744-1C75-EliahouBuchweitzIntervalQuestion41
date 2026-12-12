-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Arith.NumericalSemigroups.Buchweitz.Realization
import Mathlib.Data.Nat.Cast.Basic

open scoped Pointwise

/-- Realize the support {2, 4} and preserve it under the inclusion into the integers. -/
private theorem buchweitzInterval_counterexample :
    ∃ (S : AddSubmonoid ℕ) (G : Finset ℕ),
      (G : Set ℕ) = (S : Set ℕ)ᶜ ∧
      ¬ Set.OrdConnected (buchweitzIntervalSet G) ∧
      ¬ Set.OrdConnected (buchweitzIntervalSet (G.image (Nat.castAddMonoidHom ℤ))) := by
  let T : Set ℕ := {2, 4}
  have hFinite : T.Finite := (Set.finite_singleton (4 : ℕ)).insert 2
  have hSubset : T ⊆ Set.Ici 2 := by
    intro n hn
    have hCases : n = 2 ∨ n = 4 := by simpa [T] using hn
    rcases hCases with rfl | rfl <;> decide
  obtain ⟨S, G, _, _, hG, _, _, _, _, hSupport⟩ :=
    D5.S3.Arith.NumericalSemigroups.Buchweitz.Realization.exists_gapset_with_buchweitz_set T hFinite hSubset 0
  change buchweitzIntervalSet G = T at hSupport
  have hNotInterval : ¬ Set.OrdConnected T := by
    intro hInterval
    have hTwo : (2 : ℕ) ∈ T := by simp [T]
    have hFour : (4 : ℕ) ∈ T := by simp [T]
    have hBetween : (3 : ℕ) ∈ Set.Icc 2 4 := ⟨by decide, by decide⟩
    have hThree := hInterval.out hTwo hFour hBetween
    norm_num [T] at hThree
  let cast : ℕ →+ ℤ := Nat.castAddMonoidHom ℤ
  have hInjective : Function.Injective cast := by
    intro a b hab
    change Int.ofNat a = Int.ofNat b at hab
    exact Int.ofNat.inj hab
  have hCard (A : Finset ℕ) : (A.image cast).card = A.card :=
    Finset.card_image_of_injective A hInjective
  have hCast : buchweitzIntervalSet (G.image cast) = buchweitzIntervalSet G := by
    ext n
    change (2 ≤ n ∧ 0 < buchweitzIntervalBeta (G.image cast) n) ↔
      (2 ≤ n ∧ 0 < buchweitzIntervalBeta G n)
    simp only [buchweitzIntervalBeta, ← Finset.image_nsmul cast G n, hCard]
  refine ⟨S, G, hG, ?_, ?_⟩
  · rwa [hSupport]
  · rwa [hCast, hSupport]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨_, G, _, _, hInteger⟩ := buchweitzInterval_counterexample
  exact hInteger (h.1 (G.image (Nat.castAddMonoidHom ℤ)))
