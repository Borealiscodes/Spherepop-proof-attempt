# Admissible Billiards: A Pedagogical Specification

## 1. Core Goal
This note connects event-history rewriting, integer motion, and symbolic rail coding into a small learning game. Instead of predicting floating-point bounces, a learner asks which future paths stay legal under a step cap.

## 2. Two-Layer Split
- **Core state layer:** Holds integer physics, rule checks, and hash receipts so every replay matches across machines.
- **View layer:** Draws paths, plays gentle audio cues, outputs Braille bars, and adds optional commentary without altering game rules.

## 3. How the Math Pieces Connect

### 3.1 Event Growth and Halting
Each move appends one of four event kinds: linking inputs without merging them, committing a branch, rejecting a move with a reason code, or reading the log under a named rule. Because rule duplication breaks circle-count size bounds, every shot runs with a positive step cap and stops with a budget refusal when the cap reaches zero. Confluence holds only inside settled scope modes, so open scope experiments belong in a separate sandbox.

### 3.2 Integer Coordinates and Motion
All coordinates use signed 32-bit fixed-point integers scaled by 65,536 per unit, avoiding rounding drift. Motion steps forward with a kick-drift-kick update and checks hits using wide-integer squared distances so no square root is needed. Two simultaneous cues are tested by subtracting their two orderings (AB minus BA); zero means order does not affect the outcome.

### 3.3 Loops and Sheaf Consistency
Linked rooms or pockets store local states across edges. Walking a closed loop compares edge agreements; a zero mismatch means the loop closes cleanly, while a nonzero mismatch flags a conflict and rejects that future.

### 3.4 Symbolic Rail Words
Sampling a steady slope at integer ticks tracks the even-or-odd parity of the integer part, which corresponds to a half-speed turn around a circle partitioned into two halves. That parity word is a Rote word with 2n distinct blocks of length n (all four pairs appear for length 2). Taking mod-2 differences between adjacent bits yields a Sturmian word with n + 1 distinct blocks of length n. A positive-sine threshold flips at the same integer crossings but outputs the opposite bit for every positive tick while matching zero at tick zero. Squaring the tick index bends the spacing and creates interference-like patterns under the same step cap.

### 3.5 Model Checks vs. Open Obligations
Structural log checks verify that recorded dependencies match a declared graph, which is distinct from numerical accuracy or learned quality. Current proof-attempt files remain unrun integer sketches rather than full library mechanizations, so the game labels proved checks separately from open conjectures.

## 4. Playable Modes
- **Parity Strip:** Compare raw rail parity bits beside adjacent mod-2 switch bits as new blocks appear.
- **Curved Step:** Switch from linear ticks to squared ticks and compare how block counts change before the step cap runs out.
- **Loop Pockets:** Route shots across coupled rooms to find closed cycles with zero edge mismatch.
- **Dual Cue:** Fire two moves at once and test whether swapping their order preserves the surviving branches.

## 5. Read-Only Displays and Variants
- **Twin Symbol Tape:** Show raw parity bits above switch bits and mark each newly seen pattern.
- **Branch Tree:** Place surviving commits next to rejected moves labeled with their refusal codes.
- **Circle Phase View:** Pair the unfolded grid with a modulo-2 circle so learners see why modulo-1 wrap drops parity.
- **Low-Stimulation & Non-Visual Bridge:** Cap audio frequency at 850 Hz, avoid flashing or shake, and emit directional signs, polite status text, and 5-cell Braille bars.
- **Post-Turn Explainer Variant:** Let a language model summarize sealed receipts after a turn ends without touching legality.
