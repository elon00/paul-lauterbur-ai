import LeanVerify.Transitions
namespace LeanVerify
def paul_lauterbur_aiCurvePrice (supply : Nat) : Nat :=
  paul_lauterbur_aiInitialPrice + paul_lauterbur_aiSlope * supply
end LeanVerify
