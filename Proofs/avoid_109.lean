import TargetSums.Statements

/-! Four colours avoid 109: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid109
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0xa352f2f6a8eaaaaa2a800004000 x then 0 else
  if Nat.testBit 0x148ad080813144444802aa880000 x then 1 else
  if Nat.testBit 0x22aaba x then 2 else
  3
end ColonistOne.FourColour.Avoid109

theorem TargetSums.avoid_109 : TargetSums.avoid_109.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid109.colour (by decide +kernel)
