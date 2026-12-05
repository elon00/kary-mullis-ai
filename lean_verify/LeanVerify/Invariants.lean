import LeanVerify.Transitions
namespace LeanVerify
def kary_mullis_aiCurvePrice (supply : Nat) : Nat :=
  kary_mullis_aiInitialPrice + kary_mullis_aiSlope * supply
end LeanVerify
