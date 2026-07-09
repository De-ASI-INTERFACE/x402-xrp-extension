-- x402-XRP Basic | Author: Richard Patterson (@De-ASI-INTERFACE)
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Basic

namespace X402XRP

structure XRPLPayment where
  account_seq  : Nat
  last_ledger  : Nat
  amount_drops : Nat
  deriving Repr, DecidableEq

structure LedgerState where
  current_ledger : Nat
  used_sequences : Finset Nat
  deriving Repr

def verify (p : XRPLPayment) (s : LedgerState) : Prop :=
  p.account_seq ∉ s.used_sequences ∧ s.current_ledger ≤ p.last_ledger

theorem xrpl_replay_prevented (p : XRPLPayment) (s : LedgerState) (h : verify p s)
    : p.account_seq ∉ s.used_sequences := h.1

theorem xrpl_not_expired (p : XRPLPayment) (s : LedgerState) (h : verify p s)
    : s.current_ledger ≤ p.last_ledger := h.2

end X402XRP
