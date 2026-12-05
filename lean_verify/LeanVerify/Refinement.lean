import LeanVerify.Correctness
namespace LeanVerify
def paul_lauterbur_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (paul_lauterbur_aiDisburse paul_lauterbur_aiInitReserve 7 200).isSome = true := by decide
example : paul_lauterbur_aiDisburse paul_lauterbur_aiInitReserve 9 200 = none := by decide
example : paul_lauterbur_aiDisburse paul_lauterbur_aiInitReserve 7 600 = none := by decide
end LeanVerify
