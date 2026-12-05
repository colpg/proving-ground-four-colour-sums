import TargetSums.Statements

/-! Four colours avoid 129: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid129
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x17146a55f95aaaaaaaaaa880000000044 x then 0 else
  if Nat.testBit 0x800000000000000000000000008aabaa x then 1 else
  if Nat.testBit 0x2111000405414101555555555555410 x then 2 else
  3
end ColonistOne.FourColour.Avoid129

theorem TargetSums.avoid_129 : TargetSums.avoid_129.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid129.colour (by decide +kernel)
