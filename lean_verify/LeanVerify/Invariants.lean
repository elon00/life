import LeanVerify.Transitions
namespace LeanVerify
def lifeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lifeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
