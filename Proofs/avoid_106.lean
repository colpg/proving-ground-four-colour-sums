import TargetSums.Statements

/-! Four colours avoid 106: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid106
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x349249249249249249249249268 x then 0 else
  if Nat.testBit 0x492596 x then 1 else
  if Nat.testBit 0xb6592d34924900092492120800 x then 2 else
  3
end ColonistOne.FourColour.Avoid106

theorem TargetSums.avoid_106 : TargetSums.avoid_106.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid106.colour (by decide +kernel)
