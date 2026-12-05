import LeanVerify.Transitions
namespace LeanVerify
def galen_of_pergamon_aiCurvePrice (supply : Nat) : Nat :=
  galen_of_pergamon_aiInitialPrice + galen_of_pergamon_aiSlope * supply
end LeanVerify
