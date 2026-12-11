# Lean portfolio — proof inventory and review protocol

**Scope:** small, machine-checked algebraic models. This is not a formalization of a
full protocol, a contract, or a cryptographic system.

## Proof inventory

| File | Theorem | What it establishes |
|---|---|---|
| `Diamond/ReputationBounds.lean` | `hybridScore_nonneg` | the hybrid score is nonnegative on `[0,1]` inputs |
| `Diamond/ReputationBounds.lean` | `hybridScore_le_one` | the hybrid score is at most one on `[0,1]` inputs |
| `Diamond/ReputationBounds.lean` | `hybridScore_bounded` | the previous two bounds together |
| `Diamond/SlashConservation.lean` | `slash_conserves` | `afterSlash b s + s = b` for `s ≤ b` on `ℕ` |
| `Diamond/SlashConservation.lean` | `afterSlash_le` | the remainder never exceeds the original balance |
| `Diamond/CollusionPenalty.lean` | `penalizedReward_lt_reward` | the penalized reward is below the original above a threshold |
| `Diamond/CollusionPenalty.lean` | `penalizedReward_nonneg` | the penalty is nonnegative on the declared domain |

All seven are checked by `scripts/check.sh`. The script verifies `lake build`, rejects
`sorry`, and prints `#print axioms` for every theorem. Accepted dependencies are
`propext`, `Classical.choice`, and `Quot.sound`; `afterSlash_le` has none.

## How I evaluate generated Lean

I treat a proof as accepted only if all of the following hold:

1. `lake build` succeeds from the pinned toolchain and Mathlib revision.
2. `grep` finds no `sorry`/`admit` in the project sources.
3. `#print axioms` shows only the allowed classical axioms; no `sorryAx`,
   `Lean.ofReduceBool`, or `implemented_by`.
4. The statement is not vacuous: the hypotheses are satisfiable, and a witness or
   example demonstrates that.
5. The proof does not silently weaken the theorem (extra assumptions, a different
   domain, or an `ℕ` model where the target is `uint256`).

## Failure modes I check

- vacuous implication (contradictory hypotheses);
- theorem renamed or restated with a weaker conclusion;
- `simp`/`omega` closing a different goal than the stated one;
- hidden `axiom`, `unsafe`, or `native_decide`;
- a proof that compiles only because a local definition was changed;
- domain mismatch between the Lean model and the intended object.

## Reproduce

```bash
git clone https://github.com/ilichb/diamond-lean
cd diamond-lean
lake exe cache get
lake build
./scripts/check.sh
```

The README lists the exact Lean/Mathlib pins and the limits of the models.
