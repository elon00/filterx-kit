import LeanVerify.Transitions
namespace LeanVerify
def filterx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
