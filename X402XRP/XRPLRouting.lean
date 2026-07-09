-- ============================================================
-- x402-XRP: XRPL DEX / Payment Channel Routing Invariants
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- ============================================================
import Mathlib.Data.Nat.Basic
import X402XRP.PaymentVerification

namespace X402XRP.XRPLDex

structure OfferRoute where
  taker_pays : Nat; taker_gets : Nat
  min_fills  : Nat
  deriving Repr

structure GatedOffer where
  auth : PaymentAuth; route : OfferRoute
  deriving Repr

def route_authorized (g : GatedOffer) (s : FacilitatorState) : Prop := verify g.auth s
def route_sane (g : GatedOffer) : Prop := 0 < g.route.min_fills ∧ g.auth.amount = g.route.taker_pays
def gated_offer_valid (g : GatedOffer) (s : FacilitatorState) : Prop := route_authorized g s ∧ route_sane g

theorem gated_offer_requires_payment (g : GatedOffer) (s : FacilitatorState) (h : gated_offer_valid g s) :
    g.auth.account_seq ∉ s.used_sequences := replay_prevented g.auth s h.1

end X402XRP.XRPLDex
