import LeanVerify.Invariants
namespace LeanVerify
theorem gasmaster_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasmaster_lensMint st amt val = none := by
  simp [gasmaster_lensMint, hLock]

theorem gasmaster_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasmaster_lensUnitCostWei) : gasmaster_lensMint st amt val = none := by
  unfold gasmaster_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasmaster_lens_zero_owner_rejected (st : ContractState) :
    gasmaster_lensAcceptOwner st 0 = none := by
  simp [gasmaster_lensAcceptOwner]
end LeanVerify
