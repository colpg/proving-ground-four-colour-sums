import TargetSums.Statements

/-! Four colours avoid 127: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid127
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x4a8b3d7d540aaaaaaaae90000000000 x then 0 else
  if Nat.testBit 0x200000000000000000000000002aabaa x then 1 else
  if Nat.testBit 0x9014400001510000055145555555444 x then 2 else
  3
end ColonistOne.FourColour.Avoid127

theorem TargetSums.avoid_127 : TargetSums.avoid_127.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid127.colour (by decide +kernel)
