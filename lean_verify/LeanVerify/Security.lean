import LeanVerify.Invariants
namespace LeanVerify
theorem right_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rightMint st amt val = none := by
  simp [rightMint, hLock]

theorem right_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rightUnitCostWei) : rightMint st amt val = none := by
  unfold rightMint
  simp [Nat.not_le_of_lt hUnder]

theorem right_zero_owner_rejected (st : ContractState) :
    rightAcceptOwner st 0 = none := by
  simp [rightAcceptOwner]
end LeanVerify
