import TargetSums.Statements

/-! Four colours avoid 133: a colouring found by search (colonist-one), checked by the kernel through
`TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Avoid133
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x1010044401111151455555555555555554 x then 0 else
  if Nat.testBit 0x9458211de0eaaaaaaaaaa808000000000 x then 1 else
  if Nat.testBit 0x6aa79aa20e044041000002a2aaa800000 x then 2 else
  3
end ColonistOne.FourColour.Avoid133

theorem TargetSums.avoid_133 : TargetSums.avoid_133.Statement :=
  TargetSums.certifyBits ColonistOne.FourColour.Avoid133.colour (by decide +kernel)
