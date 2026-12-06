import LeanVerify.Transitions
namespace LeanVerify
def cameroon_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= cameroon_sovereign_aiQuotaCap
end LeanVerify
