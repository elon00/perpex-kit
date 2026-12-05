import LeanVerify.Invariants
namespace LeanVerify
theorem perpex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perpex_kitMint st amt val = none := by
  simp [perpex_kitMint, hLock]

theorem perpex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perpex_kitUnitCostWei) : perpex_kitMint st amt val = none := by
  unfold perpex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem perpex_kit_zero_owner_rejected (st : ContractState) :
    perpex_kitAcceptOwner st 0 = none := by
  simp [perpex_kitAcceptOwner]
end LeanVerify
