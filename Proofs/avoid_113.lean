import TargetSums.Statements

/-! Four colours avoid 113: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid113
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x80000000000000000000000aaaaa x then 0 else
  if Nat.testBit 0x116a0880845454000222aaa00000 x then 1 else
  if Nat.testBit 0x6401050040010155555555155544 x then 2 else
  3
end ColonistOne.FourColour.Avoid113

theorem TargetSums.avoid_113 : TargetSums.avoid_113.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid113.colour (by decide +kernel)
