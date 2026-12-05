import TargetSums.Statements

/-! Four colours avoid 131: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid131
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x7a3000450155141115555555545555100 x then 0 else
  if Nat.testBit 0x45b12dc22aaaaaaaaaa20010000440 x then 1 else
  if Nat.testBit 0x5cba4a8228841444000008aaaa800000 x then 2 else
  3
end ColonistOne.FourColour.Avoid131

theorem TargetSums.avoid_131 : TargetSums.avoid_131.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid131.colour (by decide +kernel)
