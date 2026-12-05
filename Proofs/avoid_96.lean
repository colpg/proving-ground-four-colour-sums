import TargetSums.Statements

namespace Avoid96
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0xa52de x then 0 else
  if Nat.testBit 0x76002129694a42129084a520 x then 1 else
  if Nat.testBit 0x89ed694842494a425210800 x then 2 else
  3
end Avoid96

theorem TargetSums.avoid_96 : TargetSums.avoid_96.Statement :=
  TargetSums.certifyBits Avoid96.colour (by decide +kernel)
