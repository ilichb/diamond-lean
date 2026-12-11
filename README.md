# Diamond Lean — model proofs

Public, standalone Lean 4/Mathlib skeleton for **algebraic models** extracted from the
Diamond paper. It is not a formalization of the full protocol, the RMT detector, the
circuit, or the contracts, and it makes no audit claim.

## What is here

| File | Model | Honest scope |
|---|---|---|
| `Diamond/ReputationBounds.lean` | convex PoS/PoR hybrid score | bounded in `[0,1]` when inputs are in `[0,1]` |
| `Diamond/SlashConservation.lean` | pool accounting | slash + remainder reconstructs the balance; no negative `Nat` |
| `Diamond/CollusionPenalty.lean` | toy penalty | effective reward decreases above a threshold; **not** the spectral test |

## Proof inventory and review protocol

See [`PORTFOLIO.md`](PORTFOLIO.md) for the seven theorems, the axiom policy, and the
protocol used to review generated Lean code.

## Build

```bash
# From a fresh machine:
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
lake update
lake exe cache get
lake build
./scripts/check.sh
```

**Verified 2026-12-10:** Lean `4.37.0-rc2`, Mathlib `4ff82958b7858075a295783dd7afde928a214438`,
`lake build` completed successfully (18,415 jobs), and `./scripts/check.sh` reported
`OK: lake build clean; no sorry; axioms restricted to propext/Classical.choice/Quot.sound`.

The skeleton does not include a `sorry`. If `lean-toolchain` and Mathlib disagree, let
`lake update` choose the toolchain required by the Mathlib revision; do not add `sorry`.

## What this does not prove

- The full Diamond protocol.
- The spectral collusion test or its threshold.
- Smart-contract, circuit or cryptographic soundness.
- That the paper's parameters are optimal.

A reviewer should read this as a small, machine-checked algebraic portfolio — not as
"the protocol is verified".
