import LeanVerify.Correctness
namespace LeanVerify
def moonxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (moonxMint moonxInit 2 (2 * moonxUnitCostWei)).isSome = true := by decide
example : moonxMint { moonxInit with locked := 2 } 1 moonxUnitCostWei = none := by decide
example : moonxAcceptOwner moonxInit 0 = none := by decide
end LeanVerify
