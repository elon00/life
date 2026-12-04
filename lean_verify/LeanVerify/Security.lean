import LeanVerify.Invariants
namespace LeanVerify
theorem life_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lifeMint st amt val = none := by
  simp [lifeMint, hLock]

theorem life_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lifeUnitCostWei) : lifeMint st amt val = none := by
  unfold lifeMint
  simp [Nat.not_le_of_lt hUnder]

theorem life_zero_owner_rejected (st : ContractState) :
    lifeAcceptOwner st 0 = none := by
  simp [lifeAcceptOwner]
end LeanVerify
