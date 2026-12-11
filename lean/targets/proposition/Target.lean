import Mathlib

def wishpool_target_prop : Prop :=
  let inBox (m : ℕ) (v : ℤ × ℤ) : Prop :=
    -(m : ℤ) ≤ v.1 ∧ v.1 ≤ (m : ℤ) ∧
    -(m : ℤ) ≤ v.2 ∧ v.2 ≤ (m : ℤ)
  let length (f : (ℤ × ℤ) →₀ ℕ) : ℕ :=
    f.sum fun _ n => n
  let total (f : (ℤ × ℤ) →₀ ℕ) : ℤ × ℤ :=
    f.sum fun v n => (n : ℤ) • v
  let isMinimalInBox (m : ℕ) (f : (ℤ × ℤ) →₀ ℕ) : Prop :=
    (∀ v ∈ f.support, inBox m v) ∧ f ≠ 0 ∧ total f = 0 ∧
      ∀ g : (ℤ × ℤ) →₀ ℕ, g ≤ f → g ≠ 0 → g ≠ f → total g ≠ 0
  let isExtremal (m : ℕ) (f : (ℤ × ℤ) →₀ ℕ) : Prop :=
    isMinimalInBox m f ∧
      ∀ g : (ℤ × ℤ) →₀ ℕ, isMinimalInBox m g → length g ≤ length f
  let squareSymmetry (flipFirst flipSecond exchange : Bool) (v : ℤ × ℤ) : ℤ × ℤ :=
    let x := if flipFirst then -v.1 else v.1
    let y := if flipSecond then -v.2 else v.2
    if exchange then (y, x) else (x, y)
  let candidate (m q : ℕ) (transform : ℤ × ℤ → ℤ × ℤ) : (ℤ × ℤ) →₀ ℕ :=
    let r : ℤ := (m : ℤ)
    let p : ℤ := (q : ℤ)
    Finsupp.single (transform (r, r)) (q * (m - 1) + m) +
      Finsupp.single (transform (-r, r - 1)) (2 * m ^ 2 - m * q) +
      Finsupp.single (transform (r - p, -r)) (2 * m ^ 2 - m)
  ∀ m : ℕ, 2 ≤ m →
    ∃ q : ℕ, IsLeast {p : ℕ | Nat.Prime p ∧ ¬ (p ∣ m)} q ∧
      isExtremal m (candidate m q id) ∧
      ∀ f : (ℤ × ℤ) →₀ ℕ, isExtremal m f →
        ∃ flipFirst flipSecond exchange : Bool,
          f = candidate m q (squareSymmetry flipFirst flipSecond exchange)
