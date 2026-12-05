import LeanVerify.Correctness
namespace LeanVerify
def galen_of_pergamon_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (galen_of_pergamon_aiDisburse galen_of_pergamon_aiInitReserve 7 200).isSome = true := by decide
example : galen_of_pergamon_aiDisburse galen_of_pergamon_aiInitReserve 9 200 = none := by decide
example : galen_of_pergamon_aiDisburse galen_of_pergamon_aiInitReserve 7 600 = none := by decide
end LeanVerify
