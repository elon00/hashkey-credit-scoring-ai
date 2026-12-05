-- Grounded in hashkey-credit-scoring-ai (contracts/HKCREDITProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_credit_scoring_aiUnitCostWei : Nat := 100000
def hashkey_credit_scoring_aiMaxCap : Nat := 10000
def hashkey_credit_scoring_aiDecimals : Nat := 9
inductive HashkeyCreditScoringAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
