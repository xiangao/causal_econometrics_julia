# Causal Econometrics with Julia — CLAUDE.md

## Prose style

- Match the author's direct, conversational style. State the question, show the equation or example, and explain what the result means.
- Prefer "we," "I," "suppose," and "let's look" where they sound natural. Do not replace them with an impersonal textbook voice.
- Use sentence case and descriptive headings. Avoid canned headings such as "The Problem," "The Solution," "Key Takeaways," and "Why This Matters."
- Do not turn ordinary explanations into lists of bold labels. Use a list only when the items are genuinely parallel steps or alternatives.
- Avoid slogan-like contrasts, rhetorical fragments, and repeated em dashes. Write the qualification directly.
- Preserve technical qualifications. Tightening prose must not make a claim stronger or more general than the algebra, code, or evidence supports.

## Quick reference

- **Render full book**: `JULIA_PROJECT=. quarto render`
- **Render one chapter**: `JULIA_PROJECT=. quarto render nonparametric.qmd --to html`
- **Publish**: push the rendered `_book/` and source to `master`. The Pages workflow deploys that commit.
- **Force re-execute a chapter**: delete `_freeze/<chapter>/` then render
- **Run package tests**: `cd ~/projects/software/<Package>.jl && julia --project -e 'using Pkg; Pkg.test()'`

> **Navigation gotcha**: individual chapter renders update only that chapter's
> HTML. Run `quarto render` (full project) whenever chapters are added or
> removed so all sidebars stay in sync.

## Book structure (25 chapters, 9 parts; excluding `index.qmd`)

| Part | Chapter file | Notes |
|---|---|---|
| Identification | `identification.qmd` | Potential outcomes, DAGs |
| Identification | `causal-estimands.qmd` | ATE/ATT/LATE/CATE/QTE on one DGP |
| Identification | `graphs-identification-estimation.qmd` | ADMGs, ID algorithm |
| Identification | `smoking-cessation-graphs.qmd` | Applied NHEFS DAG workflow |
| Identification | `sensitivity-analysis.qmd` | NHEFS: Cinelli-Hazlett RV + benchmarks, E-values, Rosenbaum bounds, marginal sensitivity model (ZSB + Dorn-Guo sharp bounds via QuantileRegressions.jl) |
| Estimation | `estimation.qmd` | RA, IPW, AIPW, IPWRA |
| Estimation | `matching.qmd` | NN matching, IPW, balance diagnostics, entropy balancing (inline Newton on convex dual) |
| Estimation | `nonparametric.qmd` | TMLE, DoubleML, CausalEstimate.jl |
| Estimation | `heterogeneous-effects.qmd` | S/T/X/R/DR meta-learners with MLJ + DecisionTree; panel CATE via within-transform |
| Estimation | `continuous-treatments.qmd` | Hirano-Imbens GPS, DR dose-response (inline) |
| Estimation | `bayesian-causal.qmd` | Bayesian g-computation (inline conjugate Bayesian linreg) |
| Estimation | `distributional-effects.qmd` | QTE, Engression-based distributional DiD |
| Designs | `did.qmd` | ETWFE, staggered adoption |
| Designs | `did-continuous.qmd` | Dose-response DiD: CGBS two-period, Wooldridge (2026) heterogeneous slopes, Walmart Table 7.1 (Panelest feols) |
| Designs | `synthetic-control-did-tasc.qmd` | SC, SynthDiD, TASC |
| Designs | `randomization-inference-sc.qmd` | Placebo tests, MSPE ratio, TASC posterior |
| Designs | `shift-share-iv.qmd` | Bartik IV, Rotemberg weights, BHJ collapse (ShiftShareIV.jl) |
| Designs | `iv-rdd.qmd` | IV/LATE, RD with RDRobust.jl |
| Designs | `poisson-iv.qmd` | CF + GMM for Poisson with FE |
| Longitudinal | `g-methods.qmd` | G-formula + IPTW + MSM via GLM (LTMLE noted as R-only) |
| Survival | `survival-causal.qmd` | KM, IPW-adjusted KM, RMST (inline; Cox/DR-survival noted as R-only) |
| Mediation | `mediation.qmd` | CDE, NDE, NIE with Crumble.jl |
| Causal Discovery | `causal-discovery.qmd` | PC, RSL-D |
| Causal Discovery | `causal-discovery-latent.qmd` | FCI, L-MARVEL, PAGs |
| Causal Discovery | `graph-to-estimate.qmd` | CausalGraphs.jl: identify + estimate |
| Appendix | `package-ecosystem.qmd` | Package overview |

## Adding a new chapter

1. Create the `.qmd` file.
2. Add it to `_quarto.yml` in the right part.
3. Render it: `JULIA_PROJECT=. quarto render <chapter>.qmd --to html`
4. Run a full project render to update nav in all other chapters: `JULIA_PROJECT=. quarto render`
5. Commit: `git add <chapter>.qmd _quarto.yml _freeze/<chapter>/ _book/ && git commit -m "..."`
6. Push the commit to `master` and verify the Quarto Publish workflow.

## Custom packages (all at ~/projects/software/)

### In Project.toml (registered or developed)

| Package | Version | Julia General | Key API |
|---|---|---|---|
| `CausalGraphs.jl` | 0.1.2 | **Merged** ✓ | `make_graph`, `identify`, `estimate_causal` |
| `Crumble.jl` | 0.1.1 | **Merged** ✓ | causal mediation |
| `ETWFE` (DiD.jl) | 0.1.3 | Pending #155610 | `att_gt`, `emfx`, `dataset` |
| `Lavaan.jl` | 0.1.1 | Pending #155063 | `sem()` |
| `RDRobust.jl` | 0.1.1 | Pending #155061 | `rdrobust`, `rdbwselect` |
| `Panelest.jl` | 0.1.3 | Pending #155060 | `feols`, `feiv`, `etwfe`, `emfx` |
| `SynthDiD.jl` | 0.1.1 | Pending #155062 | `synthdid_estimate`, `sc_estimate`, `did_estimate`, `california_prop99` |
| `CausalEstimate.jl` | 0.1.0 | Pending CausalGraphs merge | `estimate(ATE/ATT(...), TMLE/AIPW(...), df)` |
| `TASC.jl` | 0.1.0 | Dev / Local | `fit_tasc`, `predict_counterfactual`, `tasc_plot` |
| `ShiftShareIV.jl` | 0.1.0 | Dev / Local | shift-share IV, Rotemberg weights |
| `MSC.jl` | 0.1.0 | Dev / Local | model selection control / synthetic controls |

### External (not our packages)

| Package | Source |
|---|---|
| `RecursiveCausalDiscovery` | Local clone at `~/projects/repo_cloned/`; used in discovery chapters |

### Intentionally local (not published)

| Package | Location | Reason |
|---|---|---|
| `TMLE.jl` | `~/projects/local_software/TMLE.jl` | Name taken by TARGENE/TMLE.jl in General registry; book uses CausalEstimate.jl for TMLE instead |
| `anankeR` | `~/projects/local_software/anankeR` | R port of ananke-causal Python package; no remote |
| `lavaan_r` | `~/projects/local_software/lavaan_r` | Rosseel's upstream lavaan source; reference copy for Lavaan.jl development |

## Registry status (as of 2026-05-15)

- **Merged**: CausalGraphs v0.1.2, Crumble v0.1.1
- **Pending review**: ETWFE v0.1.3 (#155610), Lavaan v0.1.1 (#155063), RDRobust v0.1.1 (#155061), Panelest v0.1.1 (#155060), SynthDiD v0.1.1 (#155062)
- **Closed/withdrawn**: DiD v0.1.0 and v0.1.1 (renamed to ETWFE), old v0.1.0 PRs superseded by v0.1.1s
- To re-trigger registration for a package: comment `@JuliaRegistrator register` on the latest tagged commit

## Chapter coding patterns

### Setup blocks
Each chapter has two import blocks:
```julia
# Block 1: hidden setup (include: false) — loads everything needed
#| include: false
using Foo, Bar, ...

# Block 2: visible display (eval: false) — shows imports to reader
#| eval: false
using Foo, Bar, ...
```
Edit **both** when adding new packages to a chapter.

### TASC.jl import pattern
```julia
#| include: false
using TASC
```
TASC EM convergence: use `n_em=200, tol=1e-3` for Prop 99 (38 states × 31 years).
`n_em=25` was too tight and now emits a `@warn`.

### ETWFE string-column requirement
ETWFE cohort×time interactions require **string** columns:
```julia
df.first_treat_str = string.(df.first_treat)
df.year_str        = string.(df.year)
```
`DiD.dataset("mpdta")` already includes these columns.

## CausalEstimate.jl API

```julia
result = estimate(ATE(outcome=:Y, treatment=:A, confounders=[:W1,:W2]), TMLE(crossfit=5), df)
result = estimate(ATT(outcome=:Y, treatment=:A, confounders=[:W1,:W2]), AIPW(crossfit=5), df)
estimate(result)   # point estimate
confint(result)    # (lb, ub)
pvalue(result)
```

For p-fixable / front-door / nested-fixable effects, use `CausalGraphs.estimate_causal(...)` directly (see `graph-to-estimate.qmd`).

## Cross-book parity with R companion

Results are validated to match `causal_econometrics_guide` within 1% (real data) or 5% (simulated).

### Shared datasets (generated in R, loaded by both books)
- `did-continuous.qmd` → `data/walmart_lw.csv` (generated in the R guide; copy here)
- `survival-causal.qmd` → `data/survival_sim.csv` (n=1500 Weibull; propensity intercept=-4 for ~30% treatment)
- `shift-share-iv.qmd` → `data/shift_share_sim.csv`, `shift_share_shares.csv`, `shift_share_shocks.csv`, `shift_share_bad_v.csv`, `shift_share_bad_noise.csv`
- `recentered-instruments.qmd` → `data/recenter_people.csv`, `recenter_policy_draws.csv` (generator `data/gen_recentering.R`), `adh_master.csv`, `adh_shares_triplets.csv`, `adh_shocks.csv` (GPSS bartik-weight files via `~/projects/claude/shiftshare_adh_showcase/data/`), `deworm_schools.csv`, `deworm_draws.csv` (generator `data/gen_deworming.R`, run in the R guide, CSVs copied)

### Notable chapter additions (May 2026)
- `did.qmd`: Added **Nonlinear ETWFE** section using `Panelest.etwfe(family="poisson")`. Uses cohort FE + year FE (not unit FE) to avoid contamination bias. `emfx()` returns log-scale ATTs (log IRR).

### Key gotchas

**ETWFE: cohort FE vs unit FE**
Wooldridge ETWFE uses cohort FE + year FE, NOT unit FE (`fe(id)`). Using unit FE creates contamination bias: the within-unit demeaning mixes pre- and post-treatment variation, compressing post-treatment ATTs and producing negative pre-trends even when CPT holds. Use `etwfe()` from Panelest (defaults to cohort FE) or manually specify `fe(first_treat_str) + fe(year)`.

**`feiv` coefficient ordering**
In `Panelest.feiv`, coefficients are ordered `[endo vars, exo vars]`:
- `coef(model)[1]` → endogenous variable coefficient (the IV estimate you want)
- `coef(model)[end]` → last exogenous coefficient (intercept if `@formula(Y ~ 1)`)
This is opposite to `feols` where `[end]` gives the last regressor.

**L&L pre-trend test reference period**
When adding pre-treatment dummies for the event study, drop `t = g-1` (the period just before treatment). Including all pre-treatment periods without a reference creates identification issues with cohort FE.

## Data

- `data/california_prop99.csv` — Prop 99 cigarette panel (39 states, 1970–2000)
- `data/mpdta.csv` — US teen employment (500 counties × 5 years)
- `data/survival_sim.csv` — Shared survival simulation (Weibull, n=1500)
- `data/shift_share_*.csv` — Shared shift-share simulation (n=500 regions, 20 industries)
- `data/pisa_usa2022.csv` — **real** PISA data (USA 2022, 3,890 students; nodes HISEI, HOMEPOS, IMMIG, GRADE, GENDER, MATH = mean of 10 PVs; survey weight `W`). Used by `causal-discovery.qmd`'s real-data section (weighted PC + RSL-D, tier orientation, bootstrap stability). Generated from `~/projects/pisa-covid-did`; **`PARED` is absent in PISA 2022 — do not add it.** Same file as the R book.
- Other datasets loaded inside chapters from CSV or generated synthetically

## Review pass (2026-06-07)
Math/code audit + fixes across 16 chapters (audit trail: ../_review/). Key corrections:
- matching: entropy-balancing Newton step had the WRONG SIGN (`λ .+= step` → `λ .-= step`); was giving ATT≈5.6, now 1.014 (true 1.0), control means now exactly match treated.
- g-methods: stated true effects corrected to 1.5/1.0 (mirror of R guide).
- heterogeneous-effects: dropped unobserved U from propensity (identified); R-learner now actually uses its weights (weighted bootstrap in rf_fit_predict); panel true-ATE corrected to mean(1 .+ tau_panel).
- estimation: IPW-ATT now carries the π/(1-π) odds factor. iv-rdd: `tau_us` relabeled conventional (not bias-corrected). identification: 0<π(X)<1.
- causal-discovery: α/significance bias-variance description was backwards. distributional-effects: IPW-CDF self-normalized; difference-of-quantiles relabeled (not a QTE).
- sensitivity-analysis: `using Distributions` was sitting after a docstring → "cannot document" error; moved above it.
- survival-causal: shares regenerated data/survival_sim.csv (generator: data/gen_survival.R).
Re-rendered (JULIA_PROJECT=.) + outputs verified.

## Review pass 2 (2026-06-12)
Inline derivation-focused review of ALL 27 chapters, one chapter at a time (audit trail: ../_review2/cjulia_inline.md; itemized in ../_review2/FIXLOG.md; every MAJOR-class item numerically verified before editing). Highest-severity corrections:
- causal-estimands: D0/D1 were INDEPENDENT draws → 2.95% defiers despite the monotonicity prose; both DGPs now use one shared uniform with ordered thresholds (Wald 2.004 = LATE 2.004 after fix). Same bug class as the R book's F-CE-1.
- poisson-iv: additive-moment IV Poisson is inconsistent under this chapter's inside-exp unobservables (Mullahy 1997) — own table showed 0.527 vs truth 0.8 while the note claimed "recovers closely". MC-verified (additive mean 0.610, multiplicative 0.788); ivpois_mult added; both moment forms now taught.
- heterogeneous-effects: panel DGP had no FE confounding + the dichotomized within-T-learner contrast was attenuated by the W_dm gap (printed 1.283 vs own truth 1.655); new DGP (W depends on unit_fe) + Wald-style rescale. Policy section: cost 0.5 was degenerate AND the τ̂-rule was selected and evaluated on the same DR scores (biased 0.887 vs honest 0.133 vs oracle 0.302 at cost 2) — now an explicit lesson about in-sample policy evaluation.
- mediation: IIE/IDE section rewritten for the RECANTING-TWINS estimand (Crumble effect="RT" sums to the ATE exactly — verified; do NOT import the R book's medoutcon wording here); NDE/NIE mediator model had no main A effect (M ~ A&W1+W1&W2) forcing NIE≈0 artifact → A*W1+W1*W2.
- identification (adjustment formula, not marginal equality), g-methods (SW denominator L̄_t; untrimmed-MSM comparison), matching (ebal Σw=1; honest control-exhaustion prose for the biased 1:1 match), nonparametric (partialling-out score display; sandwich), shift-share (Rotemberg weights = influence not endogeneity, LOO check added), did (Bacon weights; ETWFE incidental-parameters rationale), discovery chapters (F1 metric description matches implementation; Possible-D-SEP stage; PAG-mark table row; arrows = ancestors), iv-rdd (kappalate), sensitivity/survival/continuous (smaller mirrors).
- KNITR-style staleness does NOT apply here (jupyter engine = whole-notebook cache), but chunk RNG is stream-order dependent: standalone reproductions can differ from rendered numbers — always verify claims against the RENDERED output.

## Review pass (2026-07-30)
Review of the 2026-07-28 rewrite of `poisson-iv.qmd` (10 commits), the only chapter changed since the 2026-07-04 agy-review fix pass. Report: `../_review3/review_20260730.md`. Identical findings and fixes applied to both this book and its Julia book counterpart.

**The mathematics was all correct** and was left alone. Re-derived independently before touching anything: Terza's $h(\cdot)$ from the truncated-normal moments $E[e^{\rho v}\mid v \ge -z\pi] = e^{\rho^2/2}\Phi(z\pi+\rho)/\Phi(z\pi)$; the Taylor expansion ($\partial_\rho e^{\rho^2/2}|_0 = 0$, $\partial_\rho[\Phi(\rho+\eta)/\Phi(\eta)]|_0 = \lambda(\eta)$, $\partial_\rho\{[1-\Phi(\rho+\eta)]/[1-\Phi(\eta)]\}|_0 = -\lambda(-\eta)$), hence Approach B as the first-order-in-$\rho$ approximation with $O(\rho^2)$ error; and the logit collapse $y_2\lambda/\Lambda - (1-y_2)\lambda/(1-\Lambda) = y_2 - \Lambda$. Claimed plims confirmed at $n=10^6$ (A 0.8383, B 0.8212 against the stated 0.839/0.822) and the additive-moment figure is exactly 0.6279 against "≈0.63".

**Citation provenance (the main finding).** All six `@imbens-wooldridge-2009-jel` citations pointed at the wrong document. Equations (3.23)–(3.25), (3.32), (3.34)–(3.36), "sec. 3.3", the $h(\cdot)$ formula and the Terza block quote are all from **Imbens & Wooldridge (2007), NBER Summer Institute Lecture Notes 6, "Control Functions and Related Methods"** (downloaded and text-matched; page 20 carries the quote verbatim), not from the 2009 *JEL* program-evaluation paper. New bib key `@imbens-wooldridge-2007-cf` added to `references.bib`; all six re-pointed. The 2009 JEL entry is now unused but kept.
- The quote had been truncated immediately before **"and still adopt (3.25). In fact, we assume $(r_1,v_2)$ is jointly normal."** — which reverses its sense, since (3.25) (independence from $\mathbf z$) is *re-asserted about the latent $v_2$*, not discarded. Restored, with a gloss.
- The unverifiable "Estimate P(W=1|x,z) by probit (or logit)…" quote was replaced with the verbatim lecture-notes wording; the probit-or-logit point is now derived (a logit fitted probability is just another function of $\mathbf z$) rather than attributed.

**$\rho$ is a coefficient, not a correlation.** The chapter defined $\mathrm{Corr}(c_1,v_2)=\rho$, but $h(\cdot)$ requires $\rho$ from $E(\exp(c_1)\mid v_2)=\exp(\rho v_2)$ — that is what makes $e^{\rho^2/2}$ the lognormal correction and puts $\rho$ on the probit index's scale. The chapter's own DGP settles it: $c_1 = 0.2 e_2$ with $v_2 = e_2$, so the correlation is exactly **1** while $\rho = 0.2$.

**A-vs-B contradiction.** The Approach-C callout said "Approach A … is the practical choice when many fixed effects are present" while the rewritten takeaway said to use B and treat A as a fallback. Both A and B run unmodified in FE-Poisson (only the first stage differs), so the callout now says so and prefers B.

**Approach C: state it as a bias-variance tradeoff, not a ranking.** Mullahy's multiplicative moments are genuinely *consistent* for this DGP — the omitted `ad`/`female` effects are independent multiplicative heterogeneity, absorbed by the intercept ($\beta_0 \to \beta_0 + \log E[e^c]$) — verified at $n=10^6$: 0.8015, sd 0.0013. **But consistency is not accuracy at a given $n$.** At the chapter's own $n=5000$ over 10 seeds: A mean 0.8323 / sd 0.0236 / RMSE 0.0393; B 0.8185 / 0.0262 / 0.0310; C 0.7985 / 0.0679 / 0.0645. C is nearly unbiased and yet has the **worst RMSE**, being ~3× noisier without the fixed effects. My first draft of this fix said "prefer Approach C" and had to be corrected — the rendered output refuted it. Its own comparison table shows the Mullahy version at 0.7260 — *worse* than A (0.8128) and B (0.7636) — so the paragraph now explains explicitly why the table can look like it contradicts the consistency claim.

## Prose tightening pass (2026-08-12)

Voice and concision edit across 4 foundational chapters shared with the R companion: `identification.qmd`, `estimation.qmd`, `did.qmd`, `iv-rdd.qmd`. Compressed wordy openings and multi-sentence explanations into shorter paratactic prose, switched to "we" voice. 20 insertions, 24 deletions. Mirrored identically in `causal_econometrics_guide`. Source committed, rendered, pushed.

## Deep read (2026-07-30) — reusable gotchas

Full-depth pass over all 25 topics, paired against the R companion. Log:
`~/projects/books/_review3/deepread_causal_books.md`.

### Displaying results: never `println` a `CoefTable`

StatsBase defines **only** `show(io, ::MIME"text/plain", ::CoefTable)`. So
`println(coeftable(fit))` falls through to the generic struct show and prints
`CoefTable(Any[[0.997, 2.110, ...], ...])` into the page. Use `display(coeftable(fit))`,
or let the table be the cell's last expression.

The same applies to any wrapper holding a `CoefTable`. A bare
`mod = etwfe(...)` or `mod = feols(...)` as a cell's last expression renders
`ETWFEResult(Panelest Model: ... CoefTable(Any[[...]]))`. End such lines with `;`
and show the table explicitly (`show_regression_html(mod.model)`).

And end any line producing a long vector with `;` — `sw_trim = min.(sw, q)` once
dumped all 5000 weights into `g-methods.html`.

Sweep before committing:
```bash
grep -l 'CoefTable(Any\[' _book/*.html ; grep -l 'element Vector{' _book/*.html
```

### `crossfit`: use the package default of 5, never 2

`AIPW(crossfit = 2)` fits each nuisance on half the sample and inflates the point
estimate *and* the influence-function SE together. On NHEFS: 3.866 (SE 1.331) at
2 folds, 3.452 (0.748) at 5, 3.312 (0.737) at 10, against the R companion's
full-sample parametric 3.293 (0.498). `nonparametric.qmd` tells the reader the book
uses `crossfit=5`, so 2 also contradicts the book's own stated convention.

### Any score used to rank observations must be out of fold

`rf_fit_predict(X, y, X)` trains and predicts on the same rows. Ranking on such a
score and then averaging the same pseudo-outcome inside the resulting bins made the
GATES table report quintile ATTs of -1.204 and 5.271 for a DGP where
`tau(x) = 1 + 2X1` is confined to `[1, 3]`.

**Resolved (2026-07-30).** `heterogeneous-effects.qmd` now has
`rf_oof(Xtrain, ytrain, Xpredict, folds; weights, rows)`, which fits on the
complement of each fold and predicts only that fold; `rows` lets an arm-specific
model be fit on one arm while predicting for everybody. One shared 5-fold split
serves all five meta-learners. **Use `rf_oof`, not `rf_fit_predict`, for anything
whose value is later compared to truth or used to rank observations.** Correlations
went S .723→.884, T .727→.882, X .901→.928, R .467→.714, DR .433→.769, and the
ranking now matches the R companion. Note which learners in-sample evaluation hurt
most: those whose target is a high-variance pseudo-outcome (R and DR), because the
forest reproduces that noise.

Two deliberate exceptions, both commented in the chapter: the **panel** section still
fits in-sample, because out-of-fold there would have to split by *firm* rather than by
row; and the GATES intervals do not have exact nominal coverage, since their SEs treat
bin membership as fixed when the boundaries were estimated from the same data. The
GATES table prints a `Truth` column so both facts are visible in the output rather
than asserted in prose.

### Pull coefficients by name, not by position

`coef(lm(@formula(Y ~ D + X1 + X2), df))[end]` is **X2's** coefficient. That line
was reporting X2 as the adjusted treatment effect in `sensitivity-analysis.qmd`, and
went unnoticed for four review passes because the DGP's coefficients put the wrong
number in a plausible range. Use
`coef(m)[findfirst(==(name), coefnames(m))]`.

### Sanity-check against the estimand's possible range

Two of the largest errors this pass were caught by asking "can the estimand even
take this value?" — a negative GATES bin for a `tau` confined to `[1,3]`, and a
mediation SE of 0.76 for a contrast of probabilities. Do this before reading
standard errors.

### Package bugs found via this book (both fixed upstream)

- `CausalEstimate.jl` AIPW ATT normalised the augmentation term by `P(A=0)` instead
  of `P(A=1)`, inflating the SE by `P(A=1)/P(A=0)`.
- `Crumble.jl` reported the influence curve's standard *deviation* as the standard
  error (missing `/sqrt(n)`, ~31.6x at n=1000).

Two `Crumble.jl` issues remain open and are flagged in a `callout-warning` in
`mediation.qmd`: contrast SEs combine as `sqrt(se_a^2 + se_b^2)` (ignoring
covariance between estimators on the same sample), and `calc_estimates_rt` accepts
the randomized influence curves then never uses them, so `effect="RT"` does not
return a recanting-twins decomposition.

### Don't quote a number the document could regenerate

Twice in the 2026-07-30 pass I wrote prose quoting figures that a later change
invalidated: a fold-by-fold comparison placed in a chapter that does not re-seed
before estimating, and GATES true bin means computed under a 2-fold split that moving
to 5 folds changed. Both times the chapter's own rendered output then contradicted the
prose. If a claim is checkable from the data, make the chunk compute and print it (as
the GATES `Truth` column now does) instead of hardcoding it into the text.

## Stylus-markup parity pass (2026-08-24)

Ported the fixes made to `causal_econometrics_guide` from its handwritten markup
(see that book's CLAUDE.md for how the ink was extracted). This book was not
itself annotated; the pass exists because the two books are twins and the
recurring defect across audits is a correction landing in one and not the other.

### Found by porting, not by the markup

`nonparametric.qmd` still carried the pre-2026-06-13 claim that plug-in
estimators "are biased, or inefficient, because they are trying to estimate
$E[Y(0)]$ and $E[Y(1)]$, not the difference." The R book had that corrected in
the 2026-06-13 technical-audit pass and the Julia twin never received it. It now
has the corrected bullets *and* the new derivation.

### What ported

- Deleted: `causal-estimands` "All five estimands on two plots" and its struck
  sentence; the AIPW/IPWRA note in `identification`; struck sentences in
  `graphs-identification-estimation` (two) and `estimation`.
- `\raggedbottom` in `latex-compat.tex` — same `scrbook` `\flushbottom` cause,
  same mid-page gaps.
- Mermaid flowchart in `identification.qmd`: same overflow across two pages,
  same fix (`%%| fig-width: 6.5` **plus** `diagramPadding: 30`).
- `\boxed` removed from eq. 15.1 in `poisson-iv`; `CrIs` spelled out in
  `bayesian-causal`; `ACE` defined on first prose use in `graph-to-estimate`
  (the code cannot be renamed — `.ACE` is `CausalEstimate.jl`'s field).
- `shift-share-iv` opening rewritten to name the endogenous regressor.
- `smoking-cessation-graphs` adjustment-equivalence argument rewritten.
- `nonparametric`: new §"Why the Plug-In Is Off" (`{#sec-plug-in-bias}`).
- `continuous-treatments`: GPS theory and the Kennedy DR theory (why a bandwidth
  appears at all). **No LMTP section here**, so that part did not port.
- `heterogeneous-effects`: panel cost answered with this book's own numbers
  (naive 2.014 against a true 0.655, within-transform 0.689).
- `poisson-iv`: same prose trim, 752 → 669 lines, all 14 chunks byte-identical.
- `matching.qmd`: new §"Matching, weighting, and direct estimation".

### What did NOT port, and why

- **Manski bounds / partial identification** — no such section in this book.
- **sensemakr contour label overprinting** — this book's contour is a hand-rolled
  Makie plot with a single benchmark dot, so it has no overlap problem.
- **`causal.effect()` LaTeX-string output** and the "seven proportions" wording —
  R-package-specific, no counterpart here.
- **BLP vs variable importance** — ported but *rewritten*, not copied. This book's
  variable importance is a univariate $R^2$ of the DR pseudo-outcome, not `grf`'s
  split-count measure, so the contrast is joint-vs-marginal (correlated
  covariates) rather than linear-vs-tree. Both diagnostics here are linear fits
  and so share a blind spot for non-monotone modification, which the R version
  does not — stated explicitly.

### The matching section reads differently here, on purpose

The R book's five-route table on Lalonde spreads from \$1,214 to \$1,855. This
book's DGP has a **constant** effect of 1 and good overlap (ps in [0.060, 0.927]),
so four of five routes land in 1.009–1.014 and the section says *why* they agree,
pointing at the R companion for the case where they do not. The exception is
instructive and is the better illustration of the two: 1:1 matching without
replacement gives 1.287, ~29% high, and it is the only route that discards data
(364 of 1,182 controls get weight zero). Expressing it as a weighted mean with
0/1 weights reproduces the chapter's own 1.287 exactly.

Rendered clean to HTML and PDF (284 pages, was 282). Not committed.

## 2026-08-29 — Mirrored two theory additions from the R guide

The R guide's `poisson-iv.qmd` absorbed the theory from the blog book's
FE-Poisson chapter this session (see that book's CLAUDE.md). Two of the three
additions are language-independent and are mirrored here, in this chapter's
voice; the third (a `ppmlhdfe`/`fixest` software note) is Stata/R-specific and
was not carried over.

- **`#### Absorb or average in the first stage: the answer is the same`**, placed
  at the end of the continuous-y₂ section. Lin & Wooldridge (2019, app. A.1–A.2):
  FE residual and Mundlak residual give numerically identical α̂₁ and ρ̂₁, because
  they differ by a unit constant that the second stage's free unit effect absorbs.
  Verified numerically in R at 3e-15.

- **A pretest bullet in `## Practical guidance`**, following the existing "it
  remains fully valid as an exogeneity test" bullet, which invited exactly the
  misuse it now warns against. Guggenberger (2010): a Hausman pretest followed by
  OLS-or-2SLS has asymptotic size one. Flagged as an analogy — the result is for
  linear models.

New bib entry: `guggenberger-2010`.

Rendered clean to HTML and PDF (292 pages, was 290).


## 2026-09-25 — Codex review pass: Poisson IV, quantile DiD, synthetic-control inference

Source: `../BOOK_REVIEW_20260925.md`. Prose-only (one `fig-cap` aside).

`poisson-iv.qmd` mirrors the R book's corrections: "essentially full independence"
became the conditional exponential-moment restriction with independence as the
sufficient assumption; the tail asymmetry is treatment-state specific and the
reported Monte Carlo figures are now labelled as belonging to this DGP rather than
to the method; the summary bullet no longer reads the control-function coefficient
as Terza's `rho`, which contradicted the careful passage earlier in the chapter;
the pretest bullet narrowed to invalid nominal inference; "Always bootstrap"
scoped.

`distributional-effects.qmd`: rank invariance alone does not turn the
difference-in-quantiles curve into a QTE. Two layers are now stated — an
assumption identifying the untreated post-treatment *distribution* for treated
units, and a rank condition for the individual-effect reading. "Nothing new about
the level" softened to "nothing about the mean contrast".

`randomization-inference-sc.qmd`: donor placebo gaps are a reference distribution,
not an empirical null. Exactness needs an assignment or exchangeability argument,
which Proposition 99 does not supply, so the number is an in-space placebo
diagnostic. Added @abadie-2021-sc-review on that point and a new
`ferman-pinto-2017` entry on placebo-test size distortion. The table's claim that
TASC has low donor-pool sensitivity was unsupported and is gone.

Rendered clean to HTML and PDF.

## 2026-09-28 — `poisson-iv.qmd` re-ported from the R guide

The R chapter was rebuilt on agy's structure on 2026-08-28 (`27eaa7e`) and this one
never followed, so it kept the older two-simulation layout (14 chunks, 44% more prose).
Rule from xao: this book has the same content as the R guide, except the code. The
chapter is now the R prose verbatim; only the four sentences naming R/`fixest` differ,
and the demo is a `Panelest.jl` translation (same DGP; prints naive 1.249, CF 0.896,
SE 0.204 — the R prose "this single draw cannot separate the two estimators" still
holds). "Why Julia is faster" went with the bootstrap it described. Five bib keys added.
Old chapter: `archive/pre_port_20260928/poisson-iv.qmd`.

Still drifted: `mediation.qmd` (Julia prose ~half the R length), and its Crumble RT
output is from the never-implemented estimator (see Crumble.jl `4e9b9bb`). Both wait on
the Crumble.jl rebuild.

## 2026-09-28 — `mediation.qmd` re-ported; its packages were broken

Prose is now the R chapter's (it had drifted to half the length); numbers come from
the Julia run. Two packages behind it were broken and are fixed: Lavaan.jl returned
starting values for every observed-variable path model (the live chapter showed
chi-square 1e24), and Crumble.jl had no estimator (the RT output was noise). The
interventional section now uses Crumble RI with `alpha_cap = 100`; Crumble has no
TMLE, so the R chapter's TMLE comparison is referred to, not repeated. Old chapter in
`archive/pre_port_20260928/`.

## DiD with continuous treatment + Panelest SE fixes (2026-10-01)

New `did-continuous.qmd` (port of the R guide chapter; prose identical except the R-only `contdid` paragraph). Its numbers match the R chapter exactly only after the Panelest fixes on branch `fix-vcov-dof` (simple vcov now includes sigma^2; robust/clustered K follows fixest; one-FE threading race removed). Re-executed `did`, `iv-rdd`, `shift-share-iv`, `poisson-iv` with the fix: `did` SEs moved in the 4th digit; `iv-rdd` simple-vcov SEs changed (e.g. biased OLS 0.010 -> 0.014, manual 2SLS 0.016 -> 0.028, DWH se 0.0203 -> 0.0270); `shift-share-iv` OLS/IV SEs 0.079/0.120 -> 0.075/0.131; `poisson-iv` unchanged. No prose quotes the changed numbers. Known drift from the R guide (not fixed): `iv-rdd.qmd` still says "These two results are very different", corrected in R on 2026-08-15.

2026-10-02: the two-period simulation was cut from `did-continuous.qmd` (xao: it showed only what the identification equation and the decomposition already prove); its data and generator were removed. Added @eq-dc-diff showing B as a difference of potential outcomes per unit of dose, and a sentence that linearity makes the per-unit effect equal to the effect of one more unit at any dose.

## did + iv-rdd re-ported from the R guide (2026-10-03, branch `fix-did-ivrdd`)

Both chapters are now the R guide's prose verbatim except code-specific sentences and
Julia-draw numbers. `did.qmd` uses `Panelest.etwfe`/`emfx` (rewritten to match R etwfe 0.6
exactly: mpdta -0.0506 (0.0125), Wooldridge sim 3.672, identical to R). The old chunks
used `feols(... first_treat_str & year_str + fe(id) + fe(year))` + legacy `emfx`, which gave
-0.0055 and 0.907 (truth 3.677) — never use that pattern. Poisson uses R's DGP (N=400,
groups of 100, seed 42) with `cgroup = "never"`; count-scale ATT 3.62 (0.34) vs true
3.698. SC/SDiD/Prop 99 stay in `synthetic-control-did-tasc.qmd`; did.qmd points there.
`iv-rdd.qmd`: 2SLS via `feiv` (proper SEs), seeded GPA sim, `rd_summary()` helper prints
coef/SE/CI/h/N_h, FRDD covariates = nonwhite + bpl (qob dummies make the local jump
unidentified; see the R guide CLAUDE.md), plus the local first-stage chunk.
The chapters were generated by scripts (scratchpad build_did.py / build_ivrdd.py) that
map each R chunk label to a Julia chunk and assert every prose substitution; to re-port
after R edits, diff prose with code chunks stripped.


## Chapter added 2026-10-06
- `recentered-instruments.qmd` — Recentered formula instruments (Borusyak & Hull 2023 Econometrica; 2026 "Optimal Formula Instruments" WP): expected instrument, optimal = recentered best predictor, shift-share as one formula instrument (comparison table, two differences: recentering + formula), Medicaid-style design-based MC (1,000 policy redraws), ADH recentering under two shock designs (−0.596 → −0.267 → −0.144), simulated Miguel–Kremer deworming spillovers (no control −0.024, recentered 0.030 with SD 0.038 and 43% robust coverage, total-pupils control 0.030 SD 0.020)
## Panelest weights (2026-10-06)

Panelest's `feols`/`feiv` ignored `weights` in estimation until the 2026-10-06 fix
(branch `fix-weights` in `~/projects/software/Panelest.jl`). Any chapter calling them
with `weights =` needed a re-render: `shift-share-iv.qmd`'s BHJ shock-level IV moved
from 0.537 to 0.531, now equal to the location-level IV as BHJ's equivalence says.

## Codex expert review fixes (2026-10-16)

Verified against `~/projects/books/report/EXPERT_REVIEW_20261016.qmd`; log in
`~/projects/books/_review6/VERIFY_20261016.md`. **Code bugs:** sensitivity-analysis
contour matrix was indexed (R2_Y, R2_D) but plotted with R2_D on x — transposed, and the
bias formula is asymmetric; the benchmark verdict `min(R2) > RV` replaced by the
Cinelli-Hazlett bias formula (X1: bias 0.409 < 1.4975, still NO). synthetic-control-did-tasc
SDiD path used the unweighted pre gap; now lambda-weighted, and the printed check shows
mean post gap = estimate = -15.604. **Prose:** Bayesian CATE vs ITE, prior named as
1/sigma^2; QTE needs no rank condition (four-quantile restriction displayed) and
Endid.jl's QTEs are of the Lee-Wooldridge transformed outcome; TASC band = latent signal
with EM plug-in parameters (no observation noise), counting outside years is not a
predictive check; placebo uses 37 vs 38 donors (ADH convention); IF variance = Var(phi)/n
and ATT EIF centering; Markov boundary is not the neighbourhood, diamond-free caveat;
PISA weighting is exploratory; discovery output is an equivalence class, not an ADMG;
matching weights not only 0/1, unused controls do not bias ATT; IPW-KM assumes independent
censoring (true by construction here); plus the R-guide passages ported verbatim (did,
did-continuous, iv-rdd, mediation) or by hand (continuous-treatments, heterogeneity,
E-value, g-methods, shift-share, estimation covariate sets, PT vs unconfoundedness).
Full render clean. **Note:** re-executing causal-discovery.qmd (prose-only change) moved
the single-draw RSL-D result (skeleton F1 1.000 -> 0.941, CI tests 43 -> 38; PC 203 -> 202);
the 100-rep MC barely moved (0.937 -> 0.935). The chapter does not quote these numbers,
but the run is not reproducible across renders — worth chasing if the numbers get quoted.

## Google Research review fixes, shared items (2026-10-16, branch `google-review-fixes`)

Ported from the R guide's fixes (log `~/projects/books/_review6/VERIFY_GOOGLE_CG_20261016.md`).
poisson-iv: Windmeijer moment, tail bound, correlated-random-effects simulation with a
`Threads.@threads` cluster bootstrap and its own results paragraph. Panelest `feprobit`
with `fe()` throws a MethodError (`Vector{FixedEffect{...}}` vs `Vector{FixedEffect}`), so the
first stage uses a categorical period regressor `tcat` instead; the package bug is not
fixed. iv-rdd ITT/LATE wording and a pointer to the R guide's discrete-running-variable
section; identification "weaker assumptions"; front-door positivity; g-methods A0
coefficient and SNMM pointer; X-learner note; did pointer to att_gt/sunab; discovery
setup chunk labelled; nonparametric, continuous-treatments, latent and did citation hunks;
9 bib entries.

## Codex continued review (2026-10-17, branch `continued-review-fixes`)

Log `~/projects/books/_review6/VERIFY_CONTINUED_20261017.md`. J1: eq-causal-discovery-4 was a
separating-set condition; now Theorem 39 of Mokhtarian et al. (2025): dependence of every pair in
Mb(X) given (Mb(X) + X) minus the pair, matching the package's is_removable. Sink example
A->B, A->X, B->X added. Latent chapter: Theorem 32 cited, Z ranges over Ne(X) minus Y, and
Condition 1 is no longer called the RSL-D criterion. J2: a missing edge no longer "rules out" a
causal relationship (X->M->Y). New bib key mokhtarian-2025-rcd. R1 clipping note ported to
causal-estimands.

## 2026-10-28: sensitivity-analysis re-ported from the R guide

- Whole chapter re-ported (it had drifted to a simulated example); old copy in
  `archive/pre_port_20261028/`. Prose identical to R except the sensemakr sentence and the
  three bootstrap numbers (Julia RNG). All deterministic numbers match R exactly.
- New section: marginal sensitivity model for IPW (Tan 2006; Zhao-Small-Bhattacharya 2019;
  Dorn-Guo 2023). Sharp bounds by Dorn-Guo Lemma 1 = weighted linear quantile regression,
  done as unweighted `QuantileRegressions.qreg_coef(w.*y, w.*G, τ, IP())` (check function is
  positively homogeneous). New dep: QuantileRegressions. Chapter front matter sets
  `julia: exeflags: ["--threads=6"]` for the bootstrap (Xoshiro(1000+b) per draw).
- Point bounds agree with R to 5e-7. Validation scripts: `~/projects/books/_review6/msm_validation/`.
