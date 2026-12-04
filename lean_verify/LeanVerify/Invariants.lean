import LeanVerify.Transitions
namespace LeanVerify
def divinxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= divinxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
