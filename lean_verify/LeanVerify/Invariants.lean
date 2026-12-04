import LeanVerify.Transitions
namespace LeanVerify
def safexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= safexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
