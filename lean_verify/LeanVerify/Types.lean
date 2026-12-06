-- Grounded in otaria-sea-lion-arbiter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def otaria_sea_lion_arbiterUnitCostWei : Nat := 100000
def otaria_sea_lion_arbiterMaxCap : Nat := 10000
def otaria_sea_lion_arbiterDecimals : Nat := 18
inductive OtariaSeaLionArbiterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
