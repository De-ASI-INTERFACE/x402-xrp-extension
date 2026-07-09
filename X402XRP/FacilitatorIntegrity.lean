-- ============================================================
-- x402-XRP: Facilitator State Integrity
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- ============================================================
import Mathlib.Data.Finset.Basic
import X402XRP.PaymentVerification

namespace X402XRP.Facilitator

theorem nonces_monotone (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    s.used_sequences ⊆ (settle a s).used_sequences := by simp [settle]; exact Finset.subset_union_left

theorem fresh_not_in_pre_state (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.account_seq ∉ s.used_sequences := replay_prevented a s h

structure TimeStep where
  s_before : FacilitatorState; s_after : FacilitatorState
  mono : s_before.current_ledger ≤ s_after.current_ledger

theorem expiry_is_monotone (a : PaymentAuth) (ts : TimeStep) (h_valid : not_expired a ts.s_before) :
    ts.s_before.current_ledger ≤ a.last_ledger := h_valid

end X402XRP.Facilitator
