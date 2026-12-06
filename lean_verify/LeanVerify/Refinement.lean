import LeanVerify.Correctness
namespace LeanVerify
def santiago_ramon_y_cajal_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (santiago_ramon_y_cajal_aiDisburse santiago_ramon_y_cajal_aiInitReserve 7 200).isSome = true := by decide
example : santiago_ramon_y_cajal_aiDisburse santiago_ramon_y_cajal_aiInitReserve 9 200 = none := by decide
example : santiago_ramon_y_cajal_aiDisburse santiago_ramon_y_cajal_aiInitReserve 7 600 = none := by decide
end LeanVerify
