import LeanVerify.Correctness
namespace LeanVerify
def scrape_filesInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (scrape_filesMint scrape_filesInit 2 (2 * scrape_filesUnitCostWei)).isSome = true := by decide
example : scrape_filesMint { scrape_filesInit with locked := 2 } 1 scrape_filesUnitCostWei = none := by decide
example : scrape_filesAcceptOwner scrape_filesInit 0 = none := by decide
end LeanVerify
