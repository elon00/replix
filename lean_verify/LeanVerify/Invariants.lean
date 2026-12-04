import LeanVerify.Transitions
namespace LeanVerify
def replixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
