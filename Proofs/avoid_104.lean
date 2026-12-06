import TargetSums.Statements

/-! Four colours avoid 104: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid104
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x4a280608292443249249249248 x then 0 else
  if Nat.testBit 0x359241b2408208104924892000 x then 1 else
  if Nat.testBit 0x124db6 x then 2 else
  3
end ColonistOne.FourColour.Avoid104

theorem TargetSums.avoid_104 : TargetSums.avoid_104.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid104.colour (by decide +kernel)
