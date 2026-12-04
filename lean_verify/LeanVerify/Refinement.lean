import LeanVerify.Correctness
namespace LeanVerify
def divinxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (divinxMint divinxInit 2 (2 * divinxUnitCostWei)).isSome = true := by decide
example : divinxMint { divinxInit with locked := 2 } 1 divinxUnitCostWei = none := by decide
example : divinxAcceptOwner divinxInit 0 = none := by decide
end LeanVerify
