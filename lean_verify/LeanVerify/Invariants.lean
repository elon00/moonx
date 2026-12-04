import LeanVerify.Transitions
namespace LeanVerify
def moonxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= moonxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
