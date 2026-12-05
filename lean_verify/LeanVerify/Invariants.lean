import LeanVerify.Transitions
namespace LeanVerify
def traitxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= traitxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
