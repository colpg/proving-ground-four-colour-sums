import TargetSums.Statements

/-! Four colours avoid 98: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid98
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x688924080489000924892600 x then 0 else
  if Nat.testBit 0x1249be x then 1 else
  if Nat.testBit 0x30604da41b242649249249040 x then 2 else
  3
end ColonistOne.FourColour.Avoid98

theorem TargetSums.avoid_98 : TargetSums.avoid_98.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid98.colour (by decide +kernel)
