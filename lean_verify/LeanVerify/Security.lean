import LeanVerify.Invariants
namespace LeanVerify
theorem scrape_files_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scrape_filesMint st amt val = none := by
  simp [scrape_filesMint, hLock]

theorem scrape_files_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scrape_filesUnitCostWei) : scrape_filesMint st amt val = none := by
  unfold scrape_filesMint
  simp [Nat.not_le_of_lt hUnder]

theorem scrape_files_zero_owner_rejected (st : ContractState) :
    scrape_filesAcceptOwner st 0 = none := by
  simp [scrape_filesAcceptOwner]
end LeanVerify
