import LeanVerify.Correctness
namespace LeanVerify
def kary_mullis_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (kary_mullis_aiDisburse kary_mullis_aiInitReserve 7 200).isSome = true := by decide
example : kary_mullis_aiDisburse kary_mullis_aiInitReserve 9 200 = none := by decide
example : kary_mullis_aiDisburse kary_mullis_aiInitReserve 7 600 = none := by decide
end LeanVerify
