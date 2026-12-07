import LeanVerify.Invariants
namespace LeanVerify
theorem otaria_sea_lion_arbiter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : otaria_sea_lion_arbiterMint st amt val = none := by
  simp [otaria_sea_lion_arbiterMint, hLock]

theorem otaria_sea_lion_arbiter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * otaria_sea_lion_arbiterUnitCostWei) : otaria_sea_lion_arbiterMint st amt val = none := by
  unfold otaria_sea_lion_arbiterMint
  simp [Nat.not_le_of_lt hUnder]

theorem otaria_sea_lion_arbiter_zero_owner_rejected (st : ContractState) :
    otaria_sea_lion_arbiterAcceptOwner st 0 = none := by
  simp [otaria_sea_lion_arbiterAcceptOwner]
end LeanVerify
