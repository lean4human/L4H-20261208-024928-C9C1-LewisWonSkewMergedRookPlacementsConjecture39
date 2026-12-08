import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Prod
import Mathlib.Order.Fin.Basic

abbrev LewisWonConjecture39.Cell (n : ℕ) := Fin n × Fin n

/-- The white cells of the permutation grid with black cells `(i, w i)`. -/
def LewisWonConjecture39.whiteCells {n : ℕ} (w : Equiv.Perm (Fin n)) :
    Finset (LewisWonConjecture39.Cell n) :=
  Finset.univ.filter (fun c => w c.1 ≠ c.2)

/-- The cells share a maximal horizontal run of white cells. -/
def LewisWonConjecture39.sameAcross {n : ℕ}
    (W : Finset (LewisWonConjecture39.Cell n)) (c d : LewisWonConjecture39.Cell n) : Prop :=
  c.1 = d.1 ∧ ∀ j : Fin n, min c.2 d.2 ≤ j → j ≤ max c.2 d.2 → (c.1, j) ∈ W

/-- The cells share a maximal vertical run of white cells. -/
def LewisWonConjecture39.sameDown {n : ℕ}
    (W : Finset (LewisWonConjecture39.Cell n)) (c d : LewisWonConjecture39.Cell n) : Prop :=
  c.2 = d.2 ∧ ∀ i : Fin n, min c.1 d.1 ≤ i → i ≤ max c.1 d.1 → (i, c.2) ∈ W

/-- A complete placement meets each across word and each down word exactly once. -/
def LewisWonConjecture39.isPlacement {n : ℕ}
    (W R : Finset (LewisWonConjecture39.Cell n)) : Prop :=
  R ⊆ W ∧
    (∀ c ∈ R, ∀ d ∈ R, c ≠ d →
      ¬ LewisWonConjecture39.sameAcross W c d ∧ ¬ LewisWonConjecture39.sameDown W c d) ∧
    ∀ c ∈ W, (∃ d ∈ R, LewisWonConjecture39.sameAcross W c d) ∧
      (∃ d ∈ R, LewisWonConjecture39.sameDown W c d)

open Classical in
noncomputable def LewisWonConjecture39.rookCount {n : ℕ}
    (W : Finset (LewisWonConjecture39.Cell n)) : ℕ :=
  (W.powerset.filter (fun R => LewisWonConjecture39.isPlacement W R)).card

/-- The two forbidden relative orders are `2143` and `3412`. -/
def LewisWonConjecture39.avoidsPatterns {n : ℕ} (w : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j k l : Fin n, i < j → j < k → k < l →
    ¬ ((w j < w i ∧ w i < w l ∧ w l < w k) ∨
      (w k < w l ∧ w l < w i ∧ w i < w j))

/-- Lewis and Won, arXiv:2609.03081v1, §3.3, Conjecture 3.9. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ w : Equiv.Perm (Fin n),
    LewisWonConjecture39.avoidsPatterns w ↔
      (LewisWonConjecture39.rookCount (LewisWonConjecture39.whiteCells w) = 1 ∨
        LewisWonConjecture39.rookCount (LewisWonConjecture39.whiteCells w) = 2)
