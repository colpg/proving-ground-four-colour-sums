import TargetSums.Statements

namespace Avoid104
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x9808209a45a080249249249248 x then 0 else
  if Nat.testBit 0x1269b6 x then 1 else
  if Nat.testBit 0x20858120081649024924c80400 x then 2 else
  3
end Avoid104

theorem TargetSums.avoid_104 : TargetSums.avoid_104.Statement :=
  TargetSums.certifyBits Avoid104.colour (by decide +kernel)
