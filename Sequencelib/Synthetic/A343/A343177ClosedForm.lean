import Mathlib
import Sequencelib.Meta

/-!
# Closed form for OEIS A343177

The initial value is 4. At positive indices the formula depends on parity.
See [OEIS A343177](https://oeis.org/A343177).
-/

namespace Sequence

/-- A343177, with separate branches for zero, positive even indices, and odd indices. -/
@[OEIS := A343177, offset := 0, maxIndex := 100, derive := true]
def A343177ClosedForm (n : ℕ) : ℕ :=
  if n = 0 then 4
  else if n % 2 = 0 then 2 ^ (n / 2 + 1) + 3
  else 3 * (2 ^ ((n - 1) / 2) + 1)

/-- The even formula applies at positive even indices. -/
theorem A343177ClosedForm_of_pos_even (n : ℕ) (hn : 0 < n) (he : Even n) :
    A343177ClosedForm n = 2 ^ (n / 2 + 1) + 3 := by
  obtain ⟨k, hk⟩ := he
  have hm : n % 2 = 0 := by omega
  simp only [A343177ClosedForm, if_neg (Nat.ne_of_gt hn), if_pos hm]

/-- Every odd natural number satisfies the odd formula. -/
theorem A343177ClosedForm_of_odd (n : ℕ) (ho : Odd n) :
    A343177ClosedForm n = 3 * (2 ^ ((n - 1) / 2) + 1) := by
  obtain ⟨k, hk⟩ := ho
  have hn : n ≠ 0 := by omega
  have hm : n % 2 ≠ 0 := by omega
  simp only [A343177ClosedForm, if_neg hn, if_neg hm]

end Sequence
