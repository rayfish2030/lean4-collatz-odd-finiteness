/-
Copyright (c) 2026 Xinping X. Wang. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Xinping X. Wang
-/
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Order.Monotone.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Order.Interval.Finset.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring.RingNF
import Mathlib.Tactic.IntervalCases

/-!
# Finiteness of Odd Trajectories in (3k+1)/2 Iteration

**Author**: Xinping X. Wang (Independent Researcher, ORCID: 0009-0009-0731-5922)

## Main Result

For any odd natural number `k`, the sequence defined by iterating the map
`k ↦ (3k+1)/2` cannot produce odd numbers indefinitely. In other words,
there always exists some iterate that is even.

## Proof Strategy

1. Assume for contradiction that every iterate `collatzStep^[n] k` is odd.
2. Show that at each step, `collatzStep^[n] k ≡ 3 (mod 4)` must hold
   (since `≡ 1 (mod 4)` would immediately yield an even next iterate).
3. Under the `≡ 3 (mod 4)` condition, the 2-adic valuation
   `padicValNat 2 (collatzStep^[n] k + 1)` strictly decreases.
4. A strictly decreasing sequence of natural numbers bounded below cannot
   exist — contradiction.
-/

set_option maxHeartbeats 800000

/-- The Collatz-type map `k ↦ (3k+1)/2`. -/
def collatzStep (k : ℕ) : ℕ := (3 * k + 1) / 2

/-- If `k ≡ 1 (mod 4)`, then `(3k+1)/2` is even. -/
lemma collatzStep_even_of_mod4_eq_1 (k : ℕ) (h : k % 4 = 1) :
    collatzStep k % 2 = 0 := by
  unfold collatzStep
  omega

/-- If `k ≡ 3 (mod 4)`, then `(3k+1)/2` is odd. -/
lemma collatzStep_odd_of_mod4_eq_3 (k : ℕ) (h : k % 4 = 3) :
    collatzStep k % 2 = 1 := by
  unfold collatzStep
  omega

/-- If `k ≡ 3 (mod 4)`, then `padicValNat 2 (collatzStep k + 1) + 1 = padicValNat 2 (k + 1)`. -/
lemma collatzStep_padic_val_decrease (k : ℕ) (h : k % 4 = 3) :
    padicValNat 2 (collatzStep k + 1) + 1 = padicValNat 2 (k + 1) := by
  obtain ⟨q, rfl⟩ : ∃ q, k = 4 * q + 3 :=
    ⟨k / 4, by rw [← h, Nat.div_add_mod]⟩
  have h_simp : collatzStep (4 * q + 3) + 1 = 2 * (3 * (q + 1)) := by
    unfold collatzStep; omega
  rw [h_simp, mul_comm 4, padicValNat.mul] <;> norm_num
  rw [padicValNat.mul] <;> norm_num
  ring_nf
  rw [show 4 + q * 4 = 2 ^ 2 * (1 + q) by ring, padicValNat.mul] <;> norm_num
  native_decide

/--
**Main Theorem.** For any odd natural number `k`, the sequence of iterates
`collatzStep^[n] k` eventually produces an even number.

That is, the map `k ↦ (3k+1)/2` cannot produce an infinite run of odd numbers.
-/
theorem odd_seq_eventually_even (k : ℕ) (_hk : k % 2 = 1) :
    ∃ n, collatzStep^[n] k % 2 = 0 := by
  by_contra h
  have h_odd : ∀ n, collatzStep^[n] k % 2 = 1 := by
    intro n
    by_contra hn
    exact h ⟨n, by omega⟩
  have h_decreasing : ∀ n,
      padicValNat 2 (collatzStep^[n] k + 1) >
      padicValNat 2 (collatzStep^[n + 1] k + 1) := by
    intro n
    have h_mod4 : collatzStep^[n] k % 4 = 3 := by
      by_cases h4 : collatzStep^[n] k % 4 = 1
      · exact False.elim (h ⟨n + 1, by
            erw [Function.iterate_succ_apply']
            exact collatzStep_even_of_mod4_eq_1 _ h4⟩)
      · have hodd := h_odd n
        rw [← Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 4)] at hodd
        have hlt := Nat.mod_lt (collatzStep^[n] k) (by norm_num : 0 < 4)
        interval_cases (collatzStep^[n] k % 4) <;> simp_all
    simp only [Function.iterate_succ_apply']
    have := collatzStep_padic_val_decrease (collatzStep^[n] k) h_mod4
    omega
  have h_anti : StrictAnti (fun n => padicValNat 2 (collatzStep^[n] k + 1)) :=
    strictAnti_nat_of_succ_lt h_decreasing
  exact (Set.infinite_range_of_injective h_anti.injective).not_finite
    (Set.finite_iff_bddAbove.mpr
      ⟨padicValNat 2 (k + 1),
       Set.forall_mem_range.mpr fun n =>
         Nat.recOn n (le_refl _) fun n ih => le_trans (le_of_lt (h_decreasing n)) ih⟩)
