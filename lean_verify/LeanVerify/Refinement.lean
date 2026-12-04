import LeanVerify.Correctness
namespace LeanVerify
def traitxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (traitxMint traitxInit 2 (2 * traitxUnitCostWei)).isSome = true := by decide
example : traitxMint { traitxInit with locked := 2 } 1 traitxUnitCostWei = none := by decide
example : traitxAcceptOwner traitxInit 0 = none := by decide
end LeanVerify
