-- Grounded in filterx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filterx_kitUnitCostWei : Nat := 100000
def filterx_kitMaxCap : Nat := 10000
def filterx_kitDecimals : Nat := 18
inductive FilterxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
