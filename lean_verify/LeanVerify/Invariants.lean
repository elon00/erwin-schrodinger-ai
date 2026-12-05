import LeanVerify.Transitions
namespace LeanVerify
def erwin_schrodinger_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= erwin_schrodinger_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
