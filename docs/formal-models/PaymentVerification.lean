-- x402-XRP Payment Verification | Author: Richard Patterson
import X402XRP.Basic

namespace X402XRP.Verification

def settle (p : XRPLPayment) (s : LedgerState) (h : verify p s) : LedgerState :=
  { s with used_sequences := s.used_sequences ∪ {p.account_seq} }

theorem settled_seq_recorded (p : XRPLPayment) (s : LedgerState) (h : verify p s)
    : p.account_seq ∈ (settle p s h).used_sequences := by
  simp [settle, Finset.mem_union, Finset.mem_singleton]

end X402XRP.Verification
