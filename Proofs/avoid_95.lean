import TargetSums.Statements

namespace Avoid95
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x4800024c9618649249249248 x then 0 else
  if Nat.testBit 0x22fd1da209269b2492410000 x then 1 else
  if Nat.testBit 0x26db6 x then 2 else
  3
end Avoid95

theorem TargetSums.avoid_95 : TargetSums.avoid_95.Statement :=
  TargetSums.certifyBits Avoid95.colour (by decide +kernel)
