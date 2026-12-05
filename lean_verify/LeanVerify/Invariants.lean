import LeanVerify.Transitions
namespace LeanVerify
def scrape_filesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= scrape_filesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
