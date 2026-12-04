import LeanVerify.Transitions
namespace LeanVerify
def kognitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kognitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
