---
name: feynman-sketch
description: >-
  Feynman-diagram sketches in replies
  (vertices, legs, ladders, Bethe-Salpeter equations, self-energy).
  Use whenever drawing a diagram in an answer, as ASCII art.
---

# Feynman sketch

## Conventions

- Symbols: F full vertex, Γ irreducible vertex, γ three-leg vertex, Σ self-energy,
  G full Green's function, G₀ bare one, U bare interaction,
  BSE Bethe-Salpeter equation.
- Each line is a full G;
  where G₀ appears too, G₀ is the single line and G the double line.
  Lines that interact through the bare U meet at a single dot (`●`), with no wavy U line.
- Number the legs of a two-particle vertex by
  $G_{1234} = \langle \mathcal{T} c_1 c^\dag_2 c_3 c^\dag_4 \rangle$:
  legs 2, 4 (creators) enter and legs 1, 3 (annihilators) leave.
- Draw leg 1 bottom left, 2 top left, 3 top right, 4 bottom right.
- A channel pairs the legs: particle-hole (ph) pairs (1, 2) and (3, 4),
  transverse particle-hole ($\overline{\mathrm{ph}}$) pairs (1, 4) and (2, 3),
  and particle-particle (pp) pairs (1, 3) and (2, 4).
- A pp-reducible diagram or pp chain swaps legs 1 and 4,
  so that the incoming pair (2, 4) sits left and the outgoing pair (3, 1) right,
  and labels every leg with its number.

## ASCII

Use ASCII when the lines run straight between boxes and carry no momentum labels.

- When lines cross, bend, or carry momentum labels, ASCII cannot show them:
  draw the diagram as a figure in the document the user is working on,
  following that document's conventions, or ask the user where it should go.
- Draw a vertex as a 3-row box (`┌───┐`, `│ F │`, `└───┘`) with its label in the middle row.
- Attach the legs horizontally at the corners, `2 ─▶─┌` and `┘─◀─ 4`,
  never as diagonal arrows (`↘`), which float one character off the corner.
- Draw G as `─▶─`, the full G as `═▶═` when G₀ appears too,
  a bosonic line as `∿∿∿`, a cut as `┄` (horizontal) or `┊` (vertical),
  and the bare U as `●` on the line.
- Close loops with rounded corners `╭─◀─╮` and `╰─┬─╯`.
- In one-line propagator equations, write an insertion inline as `(Σ)`.
- Put each diagram in a code block.
- Start from the closest example below and keep its column positions;
  check that each box's corners and `│` sit in the same columns in all its rows.
- Before using a glyph not in the examples below,
  ask the user for a screenshot of the reply and check that it renders at one column width.

## Examples

Every glyph below renders at one column width in the user's terminal.

Vertex:

```
 2 ──▶──┌───┐──▶── 3
        │ F │
 1 ──◀──└───┘──◀── 4
```

ph Bethe-Salpeter equation, `F = Γ + Γ G G F`:

```
 2 ─▶─┌───┐─▶─ 3     2 ─▶─┌───┐─▶─ 3     2 ─▶─┌───┐──▶──┌───┐─▶─ 3
      │ F │       =       │ Γ │       +       │ Γ │     │ F │
 1 ─◀─└───┘─◀─ 4     1 ─◀─└───┘─◀─ 4     1 ─◀─└───┘──◀──└───┘─◀─ 4
```

ph-bar-reducible diagram, boxes stacked, cut horizontal:

```
 2 ─▶─┌───┐─▶─ 3
      │ B │
      └┬─┬┘
       ▼ ▲
 ┄┄┄┄┄┄┼┄┼┄┄┄┄┄ cut
      ┌┴─┴┐
      │ A │
 1 ─◀─└───┘─◀─ 4
```

pp-reducible diagram, legs 1 and 4 swapped, cut vertical:

```
 2 ─▶─┌───┐──▶──┊──▶──┌───┐─▶─ 3
      │ A │     ┊     │ B │
 4 ─▶─└───┘──▶──┊──▶──└───┘─▶─ 1
```

Dyson equation, `G = G₀ + G₀ Σ G`:

```
 ══▶══  =  ──▶──  +  ──▶──(Σ)══▶══
```

Hartree self-energy:

```
     ╭──◀──╮
     ╰──┬──╯
        │
 ──▶────●────▶──
```

Three-leg vertex with a bosonic leg:

```
 2 ─▶─┌───┐
      │ γ ├∿∿∿∿ ω
 1 ─◀─└───┘
```
