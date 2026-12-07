import LeanVerify.Transitions
namespace LeanVerify
def otaria_sea_lion_arbiterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= otaria_sea_lion_arbiterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
