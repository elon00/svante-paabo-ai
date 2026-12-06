import LeanVerify.Transitions
namespace LeanVerify
def svante_paabo_aiCurvePrice (supply : Nat) : Nat :=
  svante_paabo_aiInitialPrice + svante_paabo_aiSlope * supply
end LeanVerify
