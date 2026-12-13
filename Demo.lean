/-
  Demo file for the talk "Lean 4 and Machine-Checked Mathematics".
  Everything here uses Lean core only: no Mathlib needed.
  Run it with:  lean demo/Demo.lean     (from the repository root)
  Or paste it, one beat at a time, into https://live.lean-lang.org
-/

/- Beat 1: compute -/
#eval 1 + 1                      -- 2

/- Beat 2: prove, then refuse -/
example : 1 + 1 = 2 := rfl       -- accepted

-- Uncomment the next line to see the red error.
-- example : 1 + 1 = 3 := rfl

/- Beat 3: the axiom ledger -/
theorem two_plus_two : 2 + 2 = 4 := sorry
#print axioms two_plus_two       -- [sorryAx]

axiom cheat : ∀ P : Prop, P
theorem anything (P : Prop) : P := cheat P
#print axioms anything           -- [cheat]

-- Optional: the three standard axioms
theorem lem (P : Prop) : P ∨ ¬ P := Classical.em P
#print axioms lem                -- [propext, Classical.choice, Quot.sound]

/- Beat 4: the Fermat trap (Kevin Buzzard's example, Xena blog, Nov 12, 2026) -/
def FermatsLastTheorem : Prop :=
    ∀ a b c n : Nat, n ≥ 3 → a ^ n + b ^ n ≠ c ^ n

example : ¬ FermatsLastTheorem := by
  intro h
  have := h 0 0 0 3
  nomatch this

-- Same proof, written differently (use it if the version above misbehaves):
example : ¬ FermatsLastTheorem := by
  intro h
  exact h 0 0 0 3 (by decide) (by decide)

-- Optional: a type is a label, not a claim
#eval (3 : Nat) - 5              -- 0
#eval (3 : Int) - 5              -- -2
