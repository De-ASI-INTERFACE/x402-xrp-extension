-- x402-XRP Payment Verification | Author: Richard Patterson
import Mathlib.Data.Finset.Basic
namespace X402XRP
structure XRPLPayment where
  account_seq : Nat; last_ledger : Nat; amount_drops : Nat
  deriving Repr
structure LedgerState where
  current_ledger : Nat; used_sequences : Finset Nat
  deriving Repr
def not_expired (p : XRPLPayment) (s : LedgerState) : Prop := s.current_ledger ≤ p.last_ledger
def seq_unused (p : XRPLPayment) (s : LedgerState) : Prop := p.account_seq ∉ s.used_sequences
def verify (p : XRPLPayment) (s : LedgerState) : Prop := not_expired p s ∧ seq_unused p s
theorem xrpl_replay_prevented (p : XRPLPayment) (s : LedgerState)
    (h : verify p s) : p.account_seq ∉ s.used_sequences := h.2
end X402XRP
