# Quantum Bounds for the Facet Classes of the `(2, 5, 3, 2)` Bell Scenario and a Five-Setting Quantum Behaviour

Self-contained exact-arithmetic data, strategies, sum-of-squares certificates, four-setting local decompositions, and standalone Python verification scripts for the nine nontrivial facet classes of the `(2, 5, 3, 2)` Bell scenario classified in Table 2 (Section 8.6) of E. Zambrini Cruzeiro and N. Gisin, [`arXiv:2611.37893v1`](https://arxiv.org/abs/2611.37893v1) (2026).

In the convention of Table 2 of `arXiv:2611.37893v1`, each facet inequality is written as $F \ge 0$ on the local polytope (local minimum $0$, quantum violation $F < 0$).

---

## Evidence Classes

Four evidence classes are kept strictly separate throughout this repository:

1. **Proved in exact arithmetic:** Checked from the committed data by exact-arithmetic scripts without floating-point steps, over $\mathbb{Q}$ or over $\mathbb{Q}(\sqrt{2})$. Statements about a quantum minimum are of two distinct kinds:
   - *Proved exactly over a number field:* an exact strategy and an exact sum-of-squares certificate over $\mathbb{Q}(\sqrt{2})$ match to the same algebraic number, determining the minimum.
   - *Certified rational interval:* a rational strategy value (upper bound) and a rational sum-of-squares certificate bound (lower bound) enclose the minimum, which is not determined.
2. **Numerical evidence only:** Floating-point or high-precision solver output (`data/oqp1_exact/numerics/`), used solely to locate candidates and never as proof.
3. **Published by others:** Prior results from the literature (Tsirelson's bound for class 2; the Pironio / Brunner et al. / Navascués–Vértesi dimension-witness inequality for class 5; the completeness of the `(2, 5, 3, 2)` facet classification of `arXiv:2611.37893v1`).
4. **Written proof, not machine-checked:** The general $K$-versus-$(K-1)$ theorem below is established by a complete written proof (a note with the proof is in preparation) and is not machine-checked; only its class-10 instance is checked in exact arithmetic.

Every certified lower bound in this repository uses only projector relations and Alice–Bob commutation, so it holds for **every commuting-operator behaviour**, while every achievable strategy is finite-dimensional.

---

## Quick Verification

Requirements: Python 3.10+ (standard library only for full exact verification; `pytest` optional for the unit test suite).

```bash
./verify.sh
```

This runs without floating-point arithmetic or external solvers and checks:
1. `scripts/oqp1_t0_verify_facets.py`: exact transcription of all 10 rows of Table 2 (`arXiv:2611.37893v1`), validity on all 288 deterministic strategies, affine rank $28 = D - 1$, indispensable Bob setting counts (`1, 1, 3, 3, 2` for $m = 1,\dots,5$), saturating counts for classes 9 and 10 (`50` and `64`), pairwise inequivalence, and Cope–Colbeck `(2, 3, 3, 2)` equivalences (classes 3, 4, 5 $\leftrightarrow$ $I^2, I^3, I^1$).
2. `scripts/oqp1_certify.py`: exact rational orthogonality/completeness/nonsignalling of all 9 strategies, exact rational normal-form identities and pivoted $LDL^\top$ positive semidefiniteness of all 9 Gram certificates, and exact verification of the class-10 five-setting / four-local construction (`data/oqp1_facets/t1_results.json`, `t2_results.json`).
3. `scripts/oqp1_exact_certify.py`: exact $\mathbb{Q}(\sqrt{2})$ strategies and pivoted $LDL^\top$ Gram certificates for classes 2, 4, 6, 8, and 10, exact verification on all 288 deterministic strategies of the post-processing maps $T$ and $T'$ equating classes 3 and 5 (`data/oqp1_exact/exact_results.json`, `postprocessing_3_5.json`).
4. `tests/test_oqp1_facets.py` and `tests/test_oqp1_exact.py` (when `pytest` is installed).

---

## Summary of Results

### 1. Five Quantum Minima Proved Exactly over $\mathbb{Q}(\sqrt{2})$ (Proved in Exact Arithmetic)

For classes 2, 4, 6, 8, and 10, a $2 \times 2$ two-qubit strategy over $\mathbb{Q}(\sqrt{2})$ and a sum-of-squares certificate over $\mathbb{Q}(\sqrt{2})$ yield the same algebraic number, proving the exact quantum minimum (for every commuting-operator behaviour):

| Class | $m$ | Quantum minimum of $F$ | Field | Strategy dims | Certificate level | Gram size | Gram rank |
|---:|---:|:---:|:---:|:---:|:---:|---:|---:|
| 2 | 2 | $(1 - \sqrt{2})/2$ | $\mathbb{Q}(\sqrt{2})$ | $2 \times 2$ | $1 + A + B$ | 7 | 2 |
| 4 | 3 | $1 - \sqrt{2}$ | $\mathbb{Q}(\sqrt{2})$ | $2 \times 2$ | $1 + A + B + AB$ | 20 | 16 |
| 6 | 4 | $1 - \sqrt{2}$ | $\mathbb{Q}(\sqrt{2})$ | $2 \times 2$ | $1 + A + B + AB$ | 25 | 21 |
| 8 | 4 | $1 - \sqrt{2}$ | $\mathbb{Q}(\sqrt{2})$ | $2 \times 2$ | $1 + A + B + AB$ | 25 | 21 |
| 10 | 5 | $1 - \sqrt{2}$ | $\mathbb{Q}(\sqrt{2})$ | $2 \times 2$ | $1 + A + B + AB$ | 30 | 26 |

*Class 2 baseline (published by others):* Class 2 is a lifted CHSH inequality (Section 8.5, Eqs. (103)–(104) of `arXiv:2611.37893v1`), and its quantum minimum $(1 - \sqrt{2})/2$ follows from Tsirelson's bound $2\sqrt{2}$ (B. S. Cirel'son, *Lett. Math. Phys.* **4**, 93–100 (1980)). It serves as the baseline here, not a new value.

### 2. Four Certified Rational Intervals (Proved in Exact Arithmetic; Minimum Not Determined)

For classes 3, 5, 7, and 9, **no exact value is claimed in this release**. Exact rational finite-dimensional strategies give upper bounds on $\min F$, and exact rational sum-of-squares certificates give lower bounds valid for every commuting-operator behaviour. Displayed endpoints are rounded **outward** to 12 decimal places (achievable $F$ rounded toward $+\infty$, certified $\lambda$ rounded toward $-\infty$) so each displayed interval contains the exact rational interval in `data/oqp1_facets/t1_results.json`:

| Class | $m$ | Achievable $F$ (UB) | Certified $\lambda$ (LB) | Gap | NPA basis | Gram size | Strategy dims |
|---:|---:|---:|---:|---:|:---|---:|:---:|
| 3 | 3 | `-0.253197264741` | `-0.253197361000` | `9.6e-8` | `1+A+B+AA+AB+BB+AAB+ABB` | 82 | $4 \times 4$ |
| 5 | 3 | `-0.253197264741` | `-0.253197362000` | `9.7e-8` | `1+A+B+AA+AB+BB+AAB+ABB` | 82 | $3 \times 3$ |
| 7 | 4 | `-0.306279983159` | `-0.306280084000` | `1.0e-7` | `1+A+B+AA+AB+BB+AAB+ABB` | 125 | $5 \times 5$ |
| 9 | 5 | `-0.414222860662` | `-0.414234074000` | `1.1e-5` | `1+A+B+AA+AB+BB+AAB` | 98 | $6 \times 6$ |

Consequences:
- **All nine nontrivial classes admit quantum violations** ($F < 0$ for classes 2–10). Conditional on the completeness of the classification in `arXiv:2611.37893v1` (published by others: Theorem 1 and Section 8.6), every facet of `(2, Y, 3, 2)` other than positivity is violated by quantum correlations for every $Y$.
- **Class 9 lies strictly below $1 - \sqrt{2}$:** the $6 \times 6$ rational strategy achieves a rational value strictly below $1 - \sqrt{2}$ (checked exactly by comparing squares).

### 3. Classes 3 and 5: Equal Quantum Minima and Relation to Published Work

- **Equal quantum minima (proved in exact arithmetic):** Two local post-processing maps $T$ and $T'$ (`data/oqp1_exact/postprocessing_3_5.json`) satisfy $F_5(T(p)) = F_3(p)$ and $F_3(T'(p)) = F_5(p)$ on all 288 deterministic strategies of `(2, 5, 3, 2)`, hence on the whole nonsignalling space. Since local post-processing preserves quantum behaviours, $\min F_3 = \min F_5$ (even though classes 3 and 5 are inequivalent under relabellings).
- **Published work on class 5 (published by others):** Class 5 is a known inequality. Up to relabelling and an outcome lifting, it is the facet inequality of **S. Pironio**, *J. Phys. A: Math. Theor.* **47**, 424020 (2014), [`arXiv:1402.6914v2`](https://arxiv.org/abs/1402.6914v2), Eq. (3), which **N. Brunner, S. Pironio, A. Acín, N. Gisin, A. A. Méthot, and V. Scarani**, *Phys. Rev. Lett.* **100**, 210503 (2008), [`arXiv:0802.0760v2`](https://arxiv.org/abs/0802.0760v2), Eq. (5), studied as a dimension witness (their Eq. (5) prints the constant term as $+1$, in the arXiv version and in the journal; the stated local bound $E \le 0$ holds with the constant $-1$, and with it $E = -F_5$ under the relabelling). They report the maximal quantum value `0.2532` (in the normalisation used here, minimum `-0.2532`), attained with two qutrits, and the two-qubit value $1/\sqrt{2} - 1/2$ (here $(1 - \sqrt{2})/2$). **M. Navascués and T. Vértesi**, *Phys. Rev. Lett.* **115**, 020501 (2015), [`arXiv:1412.0924`](https://arxiv.org/abs/1412.0924), recovered the two-qubit value independently and quote `0.2532` for the two-qutrit quantum maximum.
- **What is new here for classes 3 and 5:** the certified rational interval `[-0.253197361000, -0.253197264741]` (width `9.6e-8`, endpoints rounded outward, valid for every commuting-operator behaviour; every point rounds to `-0.2532` at four decimal places). That the two classes have equal quantum values is also visible in the numerical tables of J. Jesus and E. Zambrini Cruzeiro, `arXiv:2212.03212v3` (two rows named `I_[[2,3],[2,2,2]]`); it is proved here exactly.
- **Candidate value (`numerical evidence only`):** A 50-digit seesaw refinement from the $3 \times 3$ class-5 strategy (`data/oqp1_exact/numerics/highprec_class5.json`) followed by an integer-relation search gives the polynomial $-15x^2 + 12x + 4$, whose root $(6 - 4\sqrt{6})/15$ agrees with the refined value to 45 digits. **Numerical evidence only: a candidate, not a proved value.**

### 4. Five-Setting Nonlocal Quantum Behaviour with Local Four-Setting Restrictions (Proved in Exact Arithmetic)

Using the class-10 facet (all five Bob settings indispensable; 64 saturating deterministic strategies), let $p_0$ be the uniform mixture of the 64 saturating deterministic strategies, let $q$ be the first-stage rational $2 \times 2$ strategy for class 10 ($F(q) \le -0.414213562371$, rounded up to 12 decimal places), and set

$$p_t = (1 - t)\,p_0 + t\,q, \qquad t = \frac{115909}{1000000},$$

realised on $(\mathbb{C}^{64} \oplus \mathbb{C}^2) \otimes (\mathbb{C}^{64} \oplus \mathbb{C}^2)$ (`data/oqp1_facets/t2_construction.json`, `t2_results.json`):
- $p_t$ is nonsignalling and satisfies $F(p_t) = t F(q) \le -0.048011079800 < 0$ (rounded up to 12 decimal places; exact rational in the data), so $p_t$ is nonlocal.
- Each of the five four-setting restrictions of $p_t$ is given as an explicit convex combination of 144 deterministic strategies of `(2, 4, 3, 2)` with nonnegative rational weights summing to 1: smallest weight $\ge 0.001201$ for $\{1, 2, 3, 4\}$ and $\ge 0.000325$ for $\{1, 2, 3, 5\}$, $\{1, 2, 4, 5\}$, $\{1, 3, 4, 5\}$, and $\{2, 3, 4, 5\}$ (rounded down to 6 decimal places). Hence all five four-setting restrictions are local.

This answers positively, for the `(2, 5, 3, 2)` scenario ($K = 5$), the quantum question raised in Sections 2 and 11 of E. Zambrini Cruzeiro and N. Gisin, `arXiv:2611.37893v1`.

### 5. General Statement (Written Proof, Not Machine-Checked)

**Theorem.** *In any Bell scenario $(X, K, A, B)$ with $K \ge 2$, let $F \ge 0$ be a facet inequality of the local polytope $\mathcal{L}$ for which all $K$ Bob settings are indispensable, and let $q$ be a quantum behaviour with $F(q) < 0$. Then some quantum behaviour $p$ has $F(p) < 0$ (hence is nonlocal), while its restriction $\pi_S(p)$ lies in the local polytope $\mathcal{L}_S$ for every nonempty proper subset $S$ of Bob's settings, in particular for every subset of $K - 1$ settings.*

The proof of this general theorem is a complete written proof and is **not machine-checked** (only its class-10 instance is checked in exact arithmetic); a note with the proof is in preparation.

---

## Limits

- **Undetermined minima:** The quantum minima of classes 3, 5, 7, and 9 are not determined in this release; only the certified rational intervals above are proved, and no closed form is claimed for them. For classes 3 and 5, $(6 - 4\sqrt{6})/15$ is numerical evidence only. For class 7, a 50-digit refinement from the $5 \times 5$ strategy (`data/oqp1_exact/numerics/highprec_class7.json`) found no integer polynomial of degree $\le 8$ with coefficients of absolute value $\le 10^6$ (numerical evidence only). For class 9, the interval has width $1.1 \times 10^{-5}$; a 40-digit refinement of the $6 \times 6$ strategy (`data/oqp1_exact/numerics/highprec_class9.json`) reached a value below the strategy value in the table above without converging (numerical evidence only).
- **Scope of the five-setting results:** The explicit exact-arithmetic example is for `(2, 5, 3, 2)` ($K = 5$) only. The general theorem holds in every scenario but is conditional: whether the $K$-versus-$(K - 1)$ phenomenon occurs for given $(X, A, B)$ depends on whether some facet with $K$ indispensable settings is quantum-violated in that scenario, which is not addressed here. The proof of the general theorem is written out in full (a note with the proof is in preparation) and is not machine-checked; only its class-10 instance is checked in exact arithmetic.
- **Prior work on class 5:** Initial checks of `arXiv:2611.37893v1`, Cope and Colbeck (`arXiv:1812.10017v3`) and their supplementary files, and the Faacets data repository found no published quantum values for the three-setting classes 3, 4, and 5; the quantum-value baseline was therefore run on class 2 (lifted CHSH) against Tsirelson's bound. Class 5 is nevertheless, up to relabelling, an outcome lifting of Pironio's inequality (`arXiv:1402.6914v2`, Eq. (3)), whose quantum value (numerically, to four digits, `-0.2532`, attained with two qutrits) and two-qubit value were published in Brunner et al. (`arXiv:0802.0760v2`) and restated in Pironio (2014), and whose two-qubit value was recovered independently in Navascués and Vértesi (`arXiv:1412.0924`); for class 5, this release adds the certified interval, the equality with class 3, and the numerical candidate value (numerical evidence only).

---

## Repository Layout

```text
.
├── README.md
├── LICENSE                                    # MIT License
├── pyproject.toml
├── verify.sh                                  # One-command zero-dependency exact verifier
├── src/qc_lab/
│   ├── __init__.py
│   ├── oracles.py                             # Exact rational pivoted LDL^T PSD oracle
│   ├── oqp1_facets.py                         # Facet verification, NPA normal forms, Q certificates
│   ├── oqp1_exact.py                          # Exact Q(sqrt(2)) strategies, certificates, post-processing
│   └── qsqrt2.py                              # Exact Q(sqrt(2)) ordered field & pivoted LDL^T
├── scripts/
│   ├── oqp1_t0_verify_facets.py               # Table 2 facet & Cope-Colbeck equivalence checks
│   ├── oqp1_certify.py                        # Exact rational verifier (Phase 1 + class-10 T2)
│   ├── oqp1_exact_certify.py                  # Exact Q(sqrt(2)) & class 3/5 equivalence verifier
│   └── oqp1_t2_construct.py                   # Optional LP finder for the class-10 local decompositions
├── tests/
│   ├── test_oqp1_facets.py
│   └── test_oqp1_exact.py
└── data/
    ├── oqp1_facets/
    │   ├── table2_facets.json                 # Verbatim Table 2 rows with source hashes
    │   ├── cope_colbeck_2332.json             # Cope-Colbeck (2,3,3,2) representatives
    │   ├── prior_art_checks.json              # Dated source checks behind the paragraph on prior work for class 5
    │   ├── t0_facet_verification.json
    │   ├── t1_results.json                    # Table 1(b) & first-stage certified intervals
    │   ├── t2_construction.json               # Class-10 five-setting / four-local construction
    │   ├── t2_results.json
    │   ├── strategies/class{2..10}.json       # Exact rational projective strategies
    │   └── certificates/class{2..10}.json     # Exact rational SOS Gram certificates
    └── oqp1_exact/
        ├── exact_results.json                 # Table 1(a) & class 3/5 exact results
        ├── strategy_class{2,4,6,8,10}.json    # Exact Q(sqrt(2)) two-qubit strategies
        ├── certificate_class{2,4,6,8,10}.json # Exact Q(sqrt(2)) SOS Gram certificates
        ├── postprocessing_3_5.json            # Local post-processing maps T and T'
        ├── prior_art_checks_phase2.json       # Repeat of those checks before the exact-value stage
        └── numerics/                          # Numerical evidence only (not proofs)
            ├── class9_level3_dual.json
            ├── highprec_class5.json
            ├── highprec_class7.json
            └── highprec_class9.json
```

---

## References

- **E. Zambrini Cruzeiro and N. Gisin**, *How many settings can a tight Bell inequality require?*, [`arXiv:2611.37893v1`](https://arxiv.org/abs/2611.37893v1) (2026).
- **J. Jesus and E. Zambrini Cruzeiro**, *Tight Bell inequalities from polytope slices*, Phys. Rev. A **108**, 052220 (2023), [`arXiv:2212.03212v3`](https://arxiv.org/abs/2212.03212v3).
- **T. Cope and R. Colbeck**, *Bell inequalities from no-signaling distributions*, Phys. Rev. A **100**, 022114 (2019), [`arXiv:1812.10017v3`](https://arxiv.org/abs/1812.10017v3).
- **S. Pironio**, *All Clauser–Horne–Shimony–Holt polytopes*, J. Phys. A: Math. Theor. **47**, 424020 (2014), [`arXiv:1402.6914v2`](https://arxiv.org/abs/1402.6914v2).
- **N. Brunner, S. Pironio, A. Acín, N. Gisin, A. A. Méthot, and V. Scarani**, *Testing the Dimension of Hilbert Spaces*, Phys. Rev. Lett. **100**, 210503 (2008), [`arXiv:0802.0760v2`](https://arxiv.org/abs/0802.0760v2).
- **M. Navascués and T. Vértesi**, *Bounding the Set of Finite Dimensional Quantum Correlations*, Phys. Rev. Lett. **115**, 020501 (2015), [`arXiv:1412.0924`](https://arxiv.org/abs/1412.0924).
- **M. Navascués, S. Pironio, and A. Acín**, *Bounding the Set of Quantum Correlations*, Phys. Rev. Lett. **98**, 010401 (2007), [`arXiv:quant-ph/0607119`](https://arxiv.org/abs/quant-ph/0607119); and *A convergent hierarchy of semidefinite programs characterizing the set of quantum correlations*, New J. Phys. **10**, 073013 (2008), [`arXiv:0803.4290`](https://arxiv.org/abs/0803.4290).
- **B. S. Cirel'son**, *Quantum generalizations of Bell's inequality*, Lett. Math. Phys. **4**, 93–100 (1980).
- **S. Pironio**, *Lifting Bell inequalities*, J. Math. Phys. **46**, 062112 (2005), [`arXiv:quant-ph/0503179`](https://arxiv.org/abs/quant-ph/0503179).
- **R. Ramanathan**, *Violation of all two-party facet Bell inequalities by almost-quantum correlations*, Phys. Rev. Research **3**, 033100 (2021), [`arXiv:2004.07673`](https://arxiv.org/abs/2004.07673).
- **IQOQI Vienna**, *Open Quantum Problems*, [Problem 1](https://oqp.iqoqi.oeaw.ac.at/all-the-bell-inequalities) and [Problem 26](https://oqp.iqoqi.oeaw.ac.at/bell-inequalities-holding-for-all-quantum-states).
