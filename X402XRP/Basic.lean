-- ============================================================
-- x402-XRP: Basic Re-export Shim
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- Chain: XRP Ledger / IOU / Payment Channels
--
-- Re-exports X402XRP.PaymentVerification as the single
-- authoritative source of all shared types and definitions.
-- Chain-prefixed theorem aliases are provided for ergonomic use.
-- ============================================================
import X402XRP.PaymentVerification

namespace X402XRP

/-- Alias: replay prevention under the XRP chain prefix.
    XRPL uses a Finset of consumed account sequences.
    result type: a.account_seq ∉ s.used_sequences. -/
theorem xrp_replay_prevented
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.account_seq ∉ s.used_sequences :=
  replay_prevented a s h

/-- Alias: LastLedgerSequence expiry enforcement under the XRP chain prefix.
    Delegates to within_expiry: s.current_ledger ≤ a.last_ledger. -/
theorem xrp_not_expired
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    s.current_ledger ≤ a.last_ledger :=
  within_expiry a s h

end X402XRP
