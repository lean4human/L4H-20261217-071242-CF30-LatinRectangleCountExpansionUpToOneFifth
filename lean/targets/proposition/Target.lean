import Mathlib

noncomputable def GodsilMcKay.latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card { A : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (A i)) ∧ (∀ j, Function.Injective (fun i => A i j)) }

noncomputable def GodsilMcKay.rectangleCountExponentTerms (k n : ℕ) : ℝ :=
  let x := (k : ℝ)
  let y := (n : ℝ)
  1 / (4 * y) +
    (x - 1) / (6 * y ^ 2) +
    (x ^ 2 - x - 1) / (8 * y ^ 3) +
    (12 * x ^ 3 - 13 * x ^ 2 - 13 * x - 6) / (120 * y ^ 4) +
    (15 * x ^ 4 - 18 * x ^ 3 - 18 * x ^ 2 - 28 * x + 47) / (180 * y ^ 5)

/-- Godsil and McKay, Conjecture A (Theorem 6.5 clause). -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → N ≤ n → 5 * k ≤ n →
      ∃ error : ℝ,
        |error| ≤ C * (k : ℝ) ^ 5 / (n : ℝ) ^ 6 ∧
        (GodsilMcKay.latinRectangleCount k n : ℝ) =
          (n.factorial : ℝ) ^ k * ((n.descFactorial k : ℝ) / (n : ℝ) ^ k) ^ n *
            Real.exp ((k : ℝ) * ((k : ℝ) - 1) *
              (GodsilMcKay.rectangleCountExponentTerms k n + error))
