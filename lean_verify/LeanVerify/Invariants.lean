import LeanVerify.Transitions
namespace LeanVerify
def perpex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perpex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
