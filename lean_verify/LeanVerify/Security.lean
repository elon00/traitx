import LeanVerify.Invariants
namespace LeanVerify
theorem traitx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : traitxMint st amt val = none := by
  simp [traitxMint, hLock]

theorem traitx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * traitxUnitCostWei) : traitxMint st amt val = none := by
  unfold traitxMint
  simp [Nat.not_le_of_lt hUnder]

theorem traitx_zero_owner_rejected (st : ContractState) :
    traitxAcceptOwner st 0 = none := by
  simp [traitxAcceptOwner]
end LeanVerify
