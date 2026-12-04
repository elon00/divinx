import LeanVerify.Invariants
namespace LeanVerify
theorem divinx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : divinxMint st amt val = none := by
  simp [divinxMint, hLock]

theorem divinx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * divinxUnitCostWei) : divinxMint st amt val = none := by
  unfold divinxMint
  simp [Nat.not_le_of_lt hUnder]

theorem divinx_zero_owner_rejected (st : ContractState) :
    divinxAcceptOwner st 0 = none := by
  simp [divinxAcceptOwner]
end LeanVerify
