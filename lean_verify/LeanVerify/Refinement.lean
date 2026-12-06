import LeanVerify.Correctness
namespace LeanVerify
def svante_paabo_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (svante_paabo_aiDisburse svante_paabo_aiInitReserve 7 200).isSome = true := by decide
example : svante_paabo_aiDisburse svante_paabo_aiInitReserve 9 200 = none := by decide
example : svante_paabo_aiDisburse svante_paabo_aiInitReserve 7 600 = none := by decide
end LeanVerify
