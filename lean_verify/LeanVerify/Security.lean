import LeanVerify.Invariants
namespace LeanVerify
theorem cameroon_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : cameroon_sovereign_aiExecute st n c sig = none := by
  simp [cameroon_sovereign_aiExecute, hP]

theorem cameroon_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    cameroon_sovereign_aiExecute st n c false = none := by
  simp [cameroon_sovereign_aiExecute]

theorem cameroon_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : cameroon_sovereign_aiExecute st n c sig = none := by
  unfold cameroon_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
