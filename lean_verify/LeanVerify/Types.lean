-- Grounded in perpex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def perpex_kitUnitCostWei : Nat := 100000
def perpex_kitMaxCap : Nat := 10000
def perpex_kitDecimals : Nat := 18
inductive PerpexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
