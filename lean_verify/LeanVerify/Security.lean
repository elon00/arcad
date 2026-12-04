import LeanVerify.Invariants
namespace LeanVerify
theorem arcad_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arcadMint st amt val = none := by
  simp [arcadMint, hLock]

theorem arcad_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arcadUnitCostWei) : arcadMint st amt val = none := by
  unfold arcadMint
  simp [Nat.not_le_of_lt hUnder]

theorem arcad_zero_owner_rejected (st : ContractState) :
    arcadAcceptOwner st 0 = none := by
  simp [arcadAcceptOwner]
end LeanVerify
