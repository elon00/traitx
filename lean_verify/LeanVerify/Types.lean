-- Grounded in traitx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def traitxUnitCostWei : Nat := 1
def traitxMaxCap : Nat := 10000
def traitxDecimals : Nat := 9
inductive TraitxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
