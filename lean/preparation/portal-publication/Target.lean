import Mathlib

private abbrev hardinA235289Grid (n k : ℕ) := Fin (n + 1) → Fin (k + 1) → Fin 4

private def hardinA235289Legal {n k : ℕ} (a : hardinA235289Grid n k) : Prop :=
  ∀ (i : Fin n) (j : Fin k),
    Int.natAbs (((a i.castSucc j.castSucc).val : ℤ) + ((a i.succ j.succ).val : ℤ) -
      (((a i.castSucc j.succ).val : ℤ) + ((a i.succ j.castSucc).val : ℤ))) = 4

private noncomputable def hardinA235289Count (n k : ℕ) : ℤ :=
  Nat.card {a : hardinA235289Grid n k // hardinA235289Legal a}

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 0 < n → 0 < k →
    (hardinA235289Count (n + 6) k =
      3 * hardinA235289Count (n + 5) k + 3 * hardinA235289Count (n + 4) k -
        15 * hardinA235289Count (n + 3) k + 4 * hardinA235289Count (n + 2) k +
        18 * hardinA235289Count (n + 1) k - 12 * hardinA235289Count n k) ∧
    (hardinA235289Count n (k + 6) =
      3 * hardinA235289Count n (k + 5) + 3 * hardinA235289Count n (k + 4) -
        15 * hardinA235289Count n (k + 3) + 4 * hardinA235289Count n (k + 2) +
        18 * hardinA235289Count n (k + 1) - 12 * hardinA235289Count n k)
