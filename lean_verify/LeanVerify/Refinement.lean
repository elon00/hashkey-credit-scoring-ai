import LeanVerify.Correctness
namespace LeanVerify
def hashkey_credit_scoring_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_credit_scoring_aiMint hashkey_credit_scoring_aiInit 2 (2 * hashkey_credit_scoring_aiUnitCostWei)).isSome = true := by decide
example : hashkey_credit_scoring_aiMint { hashkey_credit_scoring_aiInit with locked := 2 } 1 hashkey_credit_scoring_aiUnitCostWei = none := by decide
example : hashkey_credit_scoring_aiAcceptOwner hashkey_credit_scoring_aiInit 0 = none := by decide
end LeanVerify
