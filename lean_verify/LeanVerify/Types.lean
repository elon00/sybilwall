-- Grounded in sybilwall (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sybilwallUnitCostWei : Nat := 100000
def sybilwallMaxCap : Nat := 10000
def sybilwallDecimals : Nat := 18
inductive SybilwallErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
