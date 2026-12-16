import Mathlib.Analysis.Real.Sqrt
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.Tape
import Mathlib.Data.Set.Basic

/-
The definitions cookStep and cookHasPolynomialTimeDecider are copied verbatim
from the registered Lean4Human P versus NP target, DACD, revision
8f3302f093ea876f4b70b9218a816e3d0231733b.
https://github.com/lean4human/L4H-20261212-163838-DACD-PolynomialTimeDecisionEqualsVerification/blob/8f3302f093ea876f4b70b9218a816e3d0231733b/lean/targets/proposition/Target.lean
-/

/-- One deterministic tape step. Accepting and rejecting configurations stay fixed. -/
def cookStep {symbolCount stateCount : ℕ} (accept reject : Fin stateCount)
    (transition : Fin stateCount → Option (Fin symbolCount) →
      Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
    (config : Fin stateCount × Turing.Tape (Option (Fin symbolCount))) :
    Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
  if config.1 = accept ∨ config.1 = reject then
    config
  else
    let (nextState, symbol, direction) := transition config.1 config.2.head
    (nextState, Turing.Tape.move direction (Turing.Tape.write symbol config.2))

/-- Cook's deterministic polynomial-time deciders with a single two-way tape. -/
def cookHasPolynomialTimeDecider {α : Type} (L : Set (List α)) : Prop :=
  ∃ (symbolCount stateCount : ℕ) (encode : α → Fin symbolCount)
    (start accept reject : Fin stateCount),
    Function.Injective encode ∧ start ≠ accept ∧ start ≠ reject ∧ accept ≠ reject ∧
      ∃ (transition : Fin stateCount → Option (Fin symbolCount) →
          Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
        (k : ℕ),
        ∀ input : List α,
          let initial : Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
            (start, Turing.Tape.mk₁ (input.map fun symbol => some (encode symbol)))
          let final :=
            Nat.rec
              (motive := fun _ => Fin stateCount × Turing.Tape (Option (Fin symbolCount)))
              initial (fun _ config => cookStep accept reject transition config)
              (input.length ^ k + k)
          (final.1 = accept ∨ final.1 = reject) ∧ (final.1 = accept ↔ input ∈ L)

/-- A self-delimiting block for a binary natural number. Each data bit follows a
true bit, and a single false bit delimits the block. -/
def squareRootSumNatBlock (n : ℕ) : List Bool :=
  ((Computability.encodeNat n).flatMap fun bit => [true, bit]) ++ [false]

/-- The positive and negative parts of the integer threshold occupy the first
two blocks. The remaining blocks are the positive integer radicands in order. -/
def squareRootSumSingleInput (radicands : List ℕ) (threshold : ℤ) : List Bool :=
  squareRootSumNatBlock threshold.toNat ++
    squareRootSumNatBlock ((-threshold).toNat) ++
    radicands.flatMap squareRootSumNatBlock

/-- Encodings whose sum of principal square roots is at most the threshold. -/
def squareRootSumSingleLanguage : Set (List Bool) :=
  {word | ∃ (radicands : List ℕ) (threshold : ℤ),
    radicands ≠ [] ∧ (∀ a ∈ radicands, 0 < a) ∧
    word = squareRootSumSingleInput radicands threshold ∧
    (radicands.map fun a => Real.sqrt (a : ℝ)).sum ≤ (threshold : ℝ)}

/-- Polynomial-time decidability of the single-sum integer-threshold comparison. -/
def wishpool_target_prop : Prop :=
  cookHasPolynomialTimeDecider squareRootSumSingleLanguage
