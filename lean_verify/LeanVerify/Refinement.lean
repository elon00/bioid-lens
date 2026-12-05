import LeanVerify.Correctness
namespace LeanVerify
def bioid_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bioid_lensMint bioid_lensInit 2 (2 * bioid_lensUnitCostWei)).isSome = true := by decide
example : bioid_lensMint { bioid_lensInit with locked := 2 } 1 bioid_lensUnitCostWei = none := by decide
example : bioid_lensAcceptOwner bioid_lensInit 0 = none := by decide
end LeanVerify
