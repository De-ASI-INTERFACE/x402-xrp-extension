-- ============================================================
-- x402-XRP: Payment Verification Formal Proofs
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- Chain: XRP Ledger / IOU / Payment Channels
-- ============================================================
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Logic.Basic

namespace X402XRP

structure PaymentAuth where
  account_seq  : Nat    -- XRPL account sequence
  amount       : Nat    -- drops (XRP) or IOU units
  last_ledger  : Nat    -- LastLedgerSequence expiry
  currency     : Nat    -- currency code
  deriving Repr, DecidableEq

structure FacilitatorState where
  current_ledger : Nat
  used_sequences : Finset Nat
  deriving Repr

def not_expired (a : PaymentAuth) (s : FacilitatorState) : Prop := s.current_ledger ≤ a.last_ledger
def nonce_fresh (a : PaymentAuth) (s : FacilitatorState) : Prop := a.account_seq ∉ s.used_sequences
def amount_positive (a : PaymentAuth) : Prop := 0 < a.amount
def verify (a : PaymentAuth) (s : FacilitatorState) : Prop :=
  not_expired a s ∧ nonce_fresh a s ∧ amount_positive a

theorem replay_prevented (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) : a.account_seq ∉ s.used_sequences := h.2.1
theorem within_expiry (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) : s.current_ledger ≤ a.last_ledger := h.1
theorem positive_amount (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) : 0 < a.amount := h.2.2

def settle (a : PaymentAuth) (s : FacilitatorState) : FacilitatorState :=
  { s with used_sequences := s.used_sequences ∪ {a.account_seq} }

theorem settled_nonce_used (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.account_seq ∈ (settle a s).used_sequences := by
  simp [settle, Finset.mem_union, Finset.mem_singleton]

theorem post_settlement_replay_blocked (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.account_seq ∈ (settle a s).used_sequences ∧ ¬a.account_seq ∉ (settle a s).used_sequences := by
  constructor
  · exact settled_nonce_used a s h
  · simp [settle, Finset.mem_union, Finset.mem_singleton]

end X402XRP
