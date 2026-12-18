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

## Appendix A: Formal Mathematical Mechanics

### A.1 Event-History Algebra and Fuel-Bounded Transitions
Let an admissible log $H$ be a finite append-only sequence of events built from four constructors: link (`Bind`), commit (`Pop`), reject (`Refuse`), and read (`Collapse`). Prefix order $H_1 \preceq H_2$ holds whenever $H_1$ is an initial segment of $H_2$, so valid play is monotone and never rewrites earlier records.

To decouple termination from general term confluence, every shot runs inside a bounded configuration $\langle s, B \rangle$ with integer budget $B \in \mathbb{N}$:
- For $B > 0$ and an admissible step $s \to s'$, append a commit event and transition to $\langle s', B - 1 \rangle$.
- For $B > 0$ and a blocked step with code $r$, append a rejection event carrying $r$ and halt the branch.
- For $B = 0$ before settling, append a budget-exhausted rejection event and halt.

Because duplicating rules can enlarge term size and break circle-count bounds, only settled scope modes claim confluence inside the core game; unsettled scope rules live in the sandbox mode. When scoped permissions apply, the effective permission at a nested site narrows by intersection across enclosing boundaries.

### A.2 Fixed-Point Arithmetic and Symplectic Updates
Let $S = 2^{16} = 65{,}536$. Each real quantity $x$ is stored as a saturated signed 32-bit integer $\hat{x} \in [-2^{31}, 2^{31} - 1]$ representing $\hat{x} / S$. Products widen to 64-bit integers before dividing back by $S$:

$$\hat{x} \odot \hat{y} = \operatorname{sat}_{32}\!\left(\left\lfloor \frac{\hat{x} \cdot \hat{y}}{S} \right\rfloor\right).$$

For rational slope alternatives, a reduced pair $(p, q) \in \mathbb{Z} \times \mathbb{Z}_{>0}$ replaces rounding with exact integer floor division $\lfloor k p / q \rfloor$.

Over one fixed tick $\Delta t$, ball position $q_t$ and momentum $p_t$ advance by a symmetric kick-drift-kick step using discrete force $F$:

$$p_{t + 1/2} = p_t + \tfrac{1}{2} \Delta t \, F(q_t), \quad q_{t + 1} = q_t + \Delta t \, p_{t + 1/2}, \quad p_{t + 1} = p_{t + 1/2} + \tfrac{1}{2} \Delta t \, F(q_{t + 1}).$$

Contact between two balls of radii $r_a, r_b$ is tested in wide integers with zero square roots:

$$(\Delta x)^2 + (\Delta y)^2 \le (r_a + r_b)^2.$$

### A.3 Operator Commutators for Dual-Cue Turns
Represent two simultaneous cue actions as linear operators $A$ and $B$ over the table state space. Their commutator measures order sensitivity:

$$[A, B] = A B - B A.$$

- If $[A, B] = 0$, applying $A$ then $B$ reaches the exact same state as $B$ then $A$, so both orderings share one admissible future.
- If $[A, B] \neq 0$, the two orderings diverge; the core layer records both candidate branches separately and requires an explicit commit to pick one.

### A.4 Cellular Sheaf Coboundary and Cycle Consistency
Model linked pockets or rooms as a finite graph $G = (V, E)$. Assign each room $v \in V$ a local state space $\mathcal{F}(v)$, each corridor $e = (u, v) \in E$ a shared comparison space $\mathcal{F}(e)$, and restriction maps $\rho_{u \to e} : \mathcal{F}(u) \to \mathcal{F}(e)$. Given a state assignment $x = (x_v)_{v \in V}$, the edge mismatch (coboundary) is:

$$(\delta x)_e = \rho_{v \to e}(x_v) - \rho_{u \to e}(x_u).$$

The quadratic mismatch energy is $E(x) = \sum_{e \in E} \|(\delta x)_e\|^2 = x^\top L_{\mathcal{F}} x$, where $L_{\mathcal{F}} = \delta^\top \delta$ is the sheaf Laplacian. A closed loop of pockets is admissible without friction exactly when edge mismatches vanish along the cycle; nonzero mismatch triggers a loop-conflict refusal.

### A.5 Rote Words, Sturmian Differences, and Polarity
For an irrational step $\alpha > 0$ (approximated in fixed point by $\hat{\alpha} = \lfloor \alpha S + \tfrac{1}{2} \rfloor$; for $\alpha = \sqrt{2}$, $\hat{\alpha} = 92{,}682$), define the parity sequence:

$$r_k = \lfloor k \alpha \rfloor \bmod 2 \qquad (k = 0, 1, 2, \dots).$$

Because adding $2$ to $k \alpha$ leaves $r_k$ unchanged, $r_k$ codes a rotation by angle $\pi \alpha$ on a circle of circumference $2$ split into two semicircles. Tracking only $k \alpha \bmod 1$ discards the integer parity bit and cannot recover $r_k$.

- **Factor complexity:** For irrational $\alpha$, $r$ is a complementary-symmetric Rote word having $2n$ distinct subwords of length $n$ (all four pairs `00`, `01`, `10`, `11` appear for $n = 2$, and six triples appear for $n = 3$).
- **Sturmian first difference:** Setting $d_k = (r_k - r_{k-1}) \bmod 2$ for $k \ge 1$ yields a Sturmian word with $n + 1$ distinct subwords of length $n$ (three pairs for $n = 2$, and four triples for $n = 3$).
- **Sine threshold polarity:** Let $s_k = \mathbf{1}[\sin(\pi k \alpha) > 0]$. At $k = 0$, $r_0 = s_0 = 0$. For every positive integer $k \ge 1$ with irrational $\alpha$, $k \alpha$ is never an integer, so $\sin(\pi k \alpha) > 0$ holds exactly when $\lfloor k \alpha \rfloor$ is even, giving $s_k = 1 - r_k$.
- **Worked prefix ($\hat{\alpha} = 92{,}682$, $S = 65{,}536$, $k = 0 \dots 11$):**
  - Raw parity $r_0 \dots r_{11}$: `010011011001` (length-2 blocks: `00`, `01`, `10`, `11`; length-3 blocks: `001`, `010`, `011`, `100`, `101`, `110`).
  - Adjacent difference $d_1 \dots d_{11}$: `11010110101` (length-2 blocks: `01`, `10`, `11`; length-3 blocks: `010`, `011`, `101`, `110`).
  - Positive sine $s_0 \dots s_{11}$: `001100100110` (matches $r_0 = 0$, complements $r_k$ for $k \ge 1$).
- **Curved schedule:** Replacing $k$ with $k^2$ gives $q_k = \lfloor k^2 \alpha \rfloor \bmod 2$. Using $\hat{\alpha} = 92{,}682$ for $k = 0 \dots 9$ yields `0110010100`, shifting spacing nonlinearly as $k$ grows.

### A.6 Verification Boundaries
- **Checked locally:** Fixed-point saturation, discrete Laplacian step caps, and persona-collapse bounds correspond to finite integer tests and standalone proof files.
- **Unverified or external:** General circle-calculus confluence outside settled modes, non-halting machine adequacy, cross-language log bisimulation, and floating-point neural error intervals remain open proof obligations rather than settled game guarantees.
