import LeanVerify.Transitions
namespace LeanVerify
def sybilwallSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sybilwallMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
