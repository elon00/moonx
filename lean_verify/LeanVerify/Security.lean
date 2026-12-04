import LeanVerify.Invariants
namespace LeanVerify
theorem moonx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : moonxMint st amt val = none := by
  simp [moonxMint, hLock]

theorem moonx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * moonxUnitCostWei) : moonxMint st amt val = none := by
  unfold moonxMint
  simp [Nat.not_le_of_lt hUnder]

theorem moonx_zero_owner_rejected (st : ContractState) :
    moonxAcceptOwner st 0 = none := by
  simp [moonxAcceptOwner]
end LeanVerify
