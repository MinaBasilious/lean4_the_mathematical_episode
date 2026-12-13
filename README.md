# Lean 4 and Machine-Checked Mathematics

Slides and demo code for an introduction to Lean 4 and formal verification,
recorded for [الحلقة الرياضية](https://www.youtube.com/@fawzyhegab) in Arabic and followed by a live discussion (soon).

## What is inside

- `slides/lean4_intro_slides.tex`: the Beamer slides (standard look). A built PDF is next to it.
- `demo/Demo.lean`: the four demo beats, in order. Lean core only, no Mathlib.
- `lean-toolchain`: the Lean version the demo was tested with (4.35.0).

## Topics

1. What verification is, with the Liquid Tensor Experiment as the motivating example
2. Proof assistants: the kernel idea and the three standard axioms
3. Live demo: compute, prove and refuse, the axiom ledger, the Fermat trap
4. What "checked" does and does not mean (Buzzard's four questions)
5. Where to start

## Build the slides

You need XeLaTeX and the DejaVu Sans Mono font.

```
make
```

## Run the demo

In the browser, with nothing to install: paste the beats one at a time into
<https://live.lean-lang.org>.

Locally, with [elan](https://github.com/leanprover/elan) installed:

```
lean demo/Demo.lean
```

## Where to start with Lean

- Lean and the community: <https://lean-lang.org>, chat at <https://leanprover.zulipchat.com>
- Learn proofs from zero: the Natural Number Game, <https://adam.math.hhu.de>
- Free books: *The Mechanics of Proof*, *Theorem Proving in Lean 4*, *Mathematics in Lean*
- The Liquid Tensor Experiment: <https://leanprover-community.github.io/blog/posts/lte-final>

## Credits

The Fermat trap example is from Kevin Buzzard's blog post of November 12, 2026,
"...and the proof is checked in Lean".

## Author

Mina Basilious. Website: <https://minabasilious.github.io>. Email: basiliousmina2@gmail.com.
