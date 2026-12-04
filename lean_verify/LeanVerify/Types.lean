-- Grounded in scrape-files (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def scrape_filesUnitCostWei : Nat := 100000
def scrape_filesMaxCap : Nat := 10000
def scrape_filesDecimals : Nat := 18
inductive ScrapeFilesErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
