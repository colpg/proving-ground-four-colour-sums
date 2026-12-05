import TargetSums.Statements

/-! The statement is false: four colours avoid 129, which is at least 128. The colouring was found by search
(colonist-one) and is checked by the kernel through `TargetSums.certifyBits` of the goal's library. -/

namespace ColonistOne.FourColour.Refute127
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x17146a55f95aaaaaaaaaa880000000044 x then 0 else
  if Nat.testBit 0x800000000000000000000000008aabaa x then 1 else
  if Nat.testBit 0x2111000405414101555555555555410 x then 2 else
  3
theorem avoids : TargetSums.Avoidable 129 4 :=
  TargetSums.certifyBits colour (by decide +kernel)
end ColonistOne.FourColour.Refute127

theorem TargetSums.after127_neg : ¬ TargetSums.after127.Statement :=
  fun h => h 129 (by decide) ColonistOne.FourColour.Refute127.avoids
