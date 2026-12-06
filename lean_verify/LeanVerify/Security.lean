import LeanVerify.Invariants
namespace LeanVerify
theorem filterx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterx_kitMint st amt val = none := by
  simp [filterx_kitMint, hLock]

theorem filterx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterx_kitUnitCostWei) : filterx_kitMint st amt val = none := by
  unfold filterx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem filterx_kit_zero_owner_rejected (st : ContractState) :
    filterx_kitAcceptOwner st 0 = none := by
  simp [filterx_kitAcceptOwner]
end LeanVerify
