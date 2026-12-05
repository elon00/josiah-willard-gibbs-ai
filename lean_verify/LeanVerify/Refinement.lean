import LeanVerify.Correctness
namespace LeanVerify
def josiah_willard_gibbs_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (josiah_willard_gibbs_aiDisburse josiah_willard_gibbs_aiInitReserve 7 200).isSome = true := by decide
example : josiah_willard_gibbs_aiDisburse josiah_willard_gibbs_aiInitReserve 9 200 = none := by decide
example : josiah_willard_gibbs_aiDisburse josiah_willard_gibbs_aiInitReserve 7 600 = none := by decide
end LeanVerify
