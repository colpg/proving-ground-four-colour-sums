import TargetSums.Statements

namespace Avoid100
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0xda49249249249249249249348 x then 0 else
  if Nat.testBit 0x4924b6 x then 1 else
  if Nat.testBit 0x25925b4924920002492024800 x then 2 else
  3
end Avoid100

theorem TargetSums.avoid_100 : TargetSums.avoid_100.Statement :=
  TargetSums.certifyBits Avoid100.colour (by decide +kernel)
