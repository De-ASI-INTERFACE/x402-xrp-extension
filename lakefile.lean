import Lake
open Lake DSL
package «x402-xrp» where
  name := "x402-xrp"
require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.14.0"
lean_lib «X402XRP» where
  roots := #[`X402XRP]
