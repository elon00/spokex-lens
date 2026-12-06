import LeanVerify.Invariants
namespace LeanVerify
theorem spokex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spokex_lensMint st amt val = none := by
  simp [spokex_lensMint, hLock]

theorem spokex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spokex_lensUnitCostWei) : spokex_lensMint st amt val = none := by
  unfold spokex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem spokex_lens_zero_owner_rejected (st : ContractState) :
    spokex_lensAcceptOwner st 0 = none := by
  simp [spokex_lensAcceptOwner]
end LeanVerify
