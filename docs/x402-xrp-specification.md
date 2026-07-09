# x402-XRP: HTTP 402 Payment-Gated Routing Specification
**Author:** Richard Patterson | **Ref:** RP-DEASI-XRP-2026-0709-001

## 1. Native XRP Schema
```json
{ "scheme": "xrpl-xrp", "network": "mainnet", "account": "r<base58>",
  "destination": "r<facilitator>", "destinationTag": "<uint32>",
  "amount": "<drops>", "sequence": "<uint32>",
  "lastLedgerSequence": "<uint32>", "txBlob": "<hex-signed-tx>" }
```

## 2. IOU Schema
```json
{ "scheme": "xrpl-iou", "currency": "USD", "issuer": "r<issuer>",
  "amount": "<decimal>", "account": "r<sender>",
  "destination": "r<facilitator>", "lastLedgerSequence": "<uint32>",
  "txBlob": "<hex-signed-tx>" }
```

## 3. XRPL-Specific Invariants
1. **Sequence Replay:** `account_sequence == tx.Sequence`; increments atomically
2. **LastLedgerSequence Expiry:** Invalid if `current_ledger > LastLedgerSequence`
3. **Payment Channel Claim:** `channel_id + amount + sig` verified before routing
4. **DestinationTag Routing:** Sub-account payment multiplexing
5. **3-5s Finality:** Single ledger close confirmation before delivery
