import LeanVerify.Invariants
namespace LeanVerify
theorem novax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : novaxMint st amt val = none := by
  simp [novaxMint, hLock]

theorem novax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * novaxUnitCostWei) : novaxMint st amt val = none := by
  unfold novaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem novax_zero_owner_rejected (st : ContractState) :
    novaxAcceptOwner st 0 = none := by
  simp [novaxAcceptOwner]
end LeanVerify
