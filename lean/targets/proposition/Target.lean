import Mathlib

/-- Membership in the positive interval with the given color. -/
def GaiserZavhorodkoArityThree.InColour
    (n : ℕ) (colour : ℕ → Bool) (b : Bool) (x : ℕ) : Prop :=
  0 < x ∧ x ≤ n ∧ colour x = b

/-- An additive solution with exactly k red input entries and a red output. -/
def GaiserZavhorodkoArityThree.HasRed (k n : ℕ) (colour : ℕ → Bool) : Prop :=
  ∃ (u : List ℕ) (v : ℕ), u.length = k ∧ u.sum = v ∧
    (∀ x ∈ u, GaiserZavhorodkoArityThree.InColour n colour true x) ∧
    GaiserZavhorodkoArityThree.InColour n colour true v

/-- A unit-fraction solution with exactly three blue input entries and a blue output. -/
def GaiserZavhorodkoArityThree.HasBlue (n : ℕ) (colour : ℕ → Bool) : Prop :=
  ∃ (u : List ℕ) (v : ℕ), u.length = 3 ∧
    (u.map fun x : ℕ => (1 : ℚ) / x).sum = (1 : ℚ) / v ∧
    (∀ x ∈ u, GaiserZavhorodkoArityThree.InColour n colour false x) ∧
    GaiserZavhorodkoArityThree.InColour n colour false v

/-- Every coloring of the interval forces one of the two prescribed solutions. -/
def GaiserZavhorodkoArityThree.Forces (k n : ℕ) : Prop :=
  ∀ colour : ℕ → Bool,
    GaiserZavhorodkoArityThree.HasRed k n colour ∨
    GaiserZavhorodkoArityThree.HasBlue n colour

/-- The least forcing endpoint for k additive and three reciprocal summands is 9k. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 4 ≤ k →
    GaiserZavhorodkoArityThree.Forces k (9 * k) ∧
      ∀ n < 9 * k, ¬ GaiserZavhorodkoArityThree.Forces k n
