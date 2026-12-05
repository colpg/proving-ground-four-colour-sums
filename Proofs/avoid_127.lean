import TargetSums.Statements

namespace Avoid127
/-- Bit x of the k-th number is set when x has colour k; every other number has colour 3. -/
def colour (x : Nat) : Fin 4 :=
  if Nat.testBit 0x15051445040001041555555555551554 x then 0 else
  if Nat.testBit 0x3883bad2dcaaaaaaaa808000004000 x then 1 else
  if Nat.testBit 0x200000000000000000000000020aaaaa x then 2 else
  3
end Avoid127

theorem TargetSums.avoid_127 : TargetSums.avoid_127.Statement :=
  TargetSums.certifyBits Avoid127.colour (by decide +kernel)
