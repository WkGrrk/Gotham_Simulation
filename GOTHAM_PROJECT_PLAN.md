<a id="start"></a>

# Gotham project plan · Street recovery and staffing shortfalls after a recruitment shock

On day 0, some ordinary residents of the fictional city of Gotham enter the population active in street crime. Over the next 180 days, patrol deployment, injury assessments and the arrival of trained recruits respond at different rates. The project measures the consequences in days of low street control, cumulative model deaths and vacant post-days. The models, numerical solutions and checks can all be run in [Gotham.nb](./Gotham.nb). The [README](./README.md) gives instructions.

<a id="questions"></a>

## Research questions and comparisons

**RQ1. How does modelling time on injury leave change the 180-day effect attributed to the crisis rule on low-control days and deaths?** Starting from the same state with injury leave, we compare routine and crisis outcomes within each representation of leave (instantaneous and dynamic), then compare the two policy effects. The zero-growth scenario illustrates the mechanism. We examine how population growth, the initial shock, the evaluation threshold and parameter sampling limit the conclusions.

**RQ2. When street recovery is confirmed, how many posts remain vacant, and how do hiring policy and training time affect 180-day vacancy-days?** We use the shocked run’s confirmation day as the common date for measuring vacancies in the runs with and without the additional shock. Integrating to day 180 separates background vacancies from the extra vacant post-days attributable to the shock. We compare three hiring rules under the same staffing assumptions. With the staffing target held fixed, we examine how early graduations and the six-month staffing shortfall depend on mean training time, on waiting-time distributions with the same mean, and on two starting conditions with one vacancy: an empty queue or one trainee already in the second stage.

New York City’s workforce statistics record authorised posts, serving personnel and working hours lost to occupational injury separately. The model uses these distinctions to track posts, serving officers and officers available for deployment on a given day. Recruitment, crisis switching, injury leave and training parameters are set for the experiments. [Authorised posts and serving personnel][nycstaff] · [How absence is measured][nycabsence]

<a id="audit-map"></a>

## Where to find the evidence in the notebook

Evaluate `reportEvidence` in the notebook to inspect the eight groups of results below. NB § denotes a notebook section. For each paired comparison, first align the initial conditions, operating rules and units, then read the unrounded results from the listed objects.

| Index key | What the comparison tests | Notebook sections and objects |
|---|---|---|
| `scope` | The one-off additional transfer is distinct from the continuous flows. Population accounting uses the same units before and after equilibrium. | NB §1–2: `figure1`, `ledger`, `residentRates`, `applyShock` and the two pre-shock equilibria `minimalStart` and `injuryStart`. |
| `baseline` | Small perturbations near equilibrium decay. The patrol peak lags behind the shock. | NB §2–3: `figure2`, `baselineSummary` and `dispatchCertificate`. See also `phaseRecovery` in §5. |
| `leave` | The two representations give the same steady state at fixed workload. As dynamic injury leave builds up and subsides, the difference in patrol strength between the two models changes between the early and later periods. | `leaveScale` in NB §3 gives the response timescale at fixed workload, and `pairedLeave` in §5 gives matched snapshots after the common shock. |
| `workforce` | RQ2. Attribute vacancies on a common day and over a common observation window, and test the effects of the staffing target, training duration and initial queue. | NB §4: `figure3Recovery`, `staffingRecoveryTable`, `staffingPolicyTable`, `staffTiming` and `trainingSelector`. For waiting times with equal means, see `trainingShapeTable`, `trainingShapePairedDeltas` and `trainingShapeChecks`. For the confirmation day and initial queue, see `matchedDayVacancy`, `pipelineTable` and `pipelineEffects`. |
| `policy` | RQ1. Pair the routine and combined rules within each injury-leave representation, then hold the trajectories fixed to test the effect of changing the evaluation criterion after the run. | NB §4: `mainTable`, `figure4Policy`, `policyLineTable`, `policyGrowthTable` and `policyEffectScale`. |
| `sensitivity` | Changes in the initial shock, parameters and observation window limit the range over which the conclusions apply. | NB §5: `shockCases`, `sensitivityTable`, `sampleA`, `sampleB` and `windowTable`. |
| `numerics` | Use analytical solutions, step-size and precision refinement, conservation checks and failure handling to determine the precision at which results can be reported. | NB §3 and §5–6: `rkChecks`, `precisionTable`, `zeroInjuryError`, `runRegister` and `reviewChecks`. For the staffing comparisons, see `staffingAccuracy`, `staffingAccuracyEffects` and `pipelineChecks`. |
| `sources` | Identify the mechanisms, measurements and algorithms supported by each source, and the parameters set by the researchers. | Table 1 and source notes in NB §1, stability criteria and event notes in §3, the basis for the ensemble and RKF calculations in §5, and `sourceRegister` in §6. See the [original sources](#sources). |

<details>
<summary>Show the key numerical results checked automatically by the notebook, in the units and to the precision shown in the table</summary>

<!-- GOTHAM-RESULTS-BEGIN -->
| Measure and unit | Recomputed value |
|---|---:|
| Minimal equilibrium: active / in custody (people) | 62.76 / 109.23 |
| Minimal equilibrium: duty fraction | 0.52352 |
| Reduced spectrum (per day, increasing) | -0.32474 / -0.08513 / -0.02035 |
| Crime peak / patrol peak (day) | 0.00 / 6.98 |
| Peak patrol (people) | 60.10 |
| Fixed-duty leave response (days) | 13.59 |
| Day 3: instant leave / dynamic leave / dynamic minus instant patrol (people) | 3.440 / 2.986 / 0.265 |
| Day 30: same three measures (people) | 3.187 / 3.284 / -0.060 |
| RQ2: recovery start / confirmation (day) | 8.34 / 22.34 |
| RQ2: vacancy at start / confirmation (posts) | 0.24 / 0.57 |
| RQ2: shock / control / paired excess (post-days) | 163.62 / 159.66 / 3.96 |
| RQ2: frozen / original target / expanding target (post-days) | 350.57 / 118.43 / 163.62 |
| RQ2: 15 / 30 / 60 days of training (post-days) | 106.50 / 163.62 / 243.62 |
| RQ2: 60 minus 15 days of training (post-days / minutes below criterion) | 137.12 / 6.16 |
| RQ1: routine / crisis low time, instant then dynamic (days) | 10.392 / 8.425 / 10.211 / 8.284 |
| RQ1: routine / crisis deaths, instant then dynamic (people) | 0.000 / 2.746 / 0.000 / 2.754 |
| RQ1: benefit in instant / dynamic model at q = 0.50 (days) | 1.967 / 1.927 |
| RQ1: benefit in instant / dynamic model at q = 0.52 (days) | 3.168 / 3.146 |
| RQ1: benefit in instant / dynamic model at q = 0.55 (days) | 6.481 / 6.520 |
| RQ1: instant minus dynamic benefit at the three lines (minutes) | 57 / 33 / -56 |
| Parameter ensemble: median time correction, seeds 731 / 2026 (days) | 0.03556 / 0.03605 |
| Scalar solver: RHS calls at absolute tolerances 1e-5 / 1e-8 | 102 / 354 |
<!-- GOTHAM-RESULTS-END -->

</details>

<a id="story"></a>

## Four experiments

The simulations use days as the unit of time and follow the whole city for 180 days. $S,C,I$ are the numbers of ordinary residents, active offenders on the street and people in custody. $P,W$ are the numbers of healthy officers and officers on injury leave respectively, and $n=P+W$ is the serving headcount. The fraction of healthy officers on duty is $u$, giving an actual street patrol of $P_{\rm street}=uP$ officers. $M$ is the number of authorised posts, $T$ the number of trainees and $V$ the number of residents who remain in the city after retiring because of injury. $D$ counts cumulative deaths. Fractional headcounts represent continuous population quantities. The [equations and parameters](#parameters) below can be used to reconstruct these quantities for any scenario.

### 1. How long a dispatch lag can the minimal model explain?

First switch off growth, injury leave and crisis switching. Routine recruitment from the ordinary resident population continues. Active offenders can leave voluntarily or enter custody, and those released return to either the ordinary resident population or the active group. On day 0, an additional recruitment shock transfers **1% of the pre-shock ordinary resident population $S^*$** into the active group. Dispatch adjusts gradually to the changing target duty fraction. The interval between the post-shock peaks in active offenders and actual patrol strength estimates the dispatch lag.

The default equilibrium is $C^*=62.76$, $I^*=109.23$ and $u^*=0.52352$. After the conserved coordinate is eliminated, the three local eigenvalues are approximately −0.32474, −0.08513 and −0.02035 day⁻¹. The slowest mode takes about **49 days** to decay to $1/e$ of its initial small perturbation. On the baseline trajectory, active crime peaks on day 0. On **day 6.98**, the actual duty fraction catches up with its target at that time and street patrol peaks at **60.10 officers**. `figure2` plots the $C$–$u$ trajectory from the same run and marks the direction of time. Custody is the third coordinate, so a crossing in this projection does not establish a periodic orbit.

In this zero-growth baseline, all officers are healthy, the response remains routine and the default rates satisfy $e=r/\tau_I$. Set $X=C+I$. Arrests cancel in the sum, giving $\dot X=j_JN_0-(j_J+e)X$. Thus 49.14 days is also the exact time constant for the post-shock deviation in $X$ to decay. `baselineAggregate` compares the analytical trajectory with the daily numerical solution. This time constant depends on the equality between the default rates.

### 2. If the steady states agree at a fixed workload, why do the injury-leave predictions reverse order after the shock?

Use zero growth, a routine response and an establishment of 100 posts, with all injured officers eventually returning to duty. The dynamic model accumulates new injuries and releases officers from leave at assessment, so the number on leave evolves as the workload changes. The instantaneous model uses the steady-state number on leave for the prevailing duty fraction at each instant. The two models have the same steady state at every **fixed** duty fraction. Both receive the same 1% shock from the same equilibrium with injury leave (initially 2.923 officers on leave).

| Saved snapshot | Instantaneous injury leave (people) | Dynamic injury leave (people) | Street patrol in the dynamic model relative to the instantaneous model |
|---|---:|---:|---|
| Day 3 | 3.440 | 2.986 | 0.265 more officers. Workload has risen and new injuries are still accumulating. |
| Day 30 | 3.187 | 3.284 | −0.060 officers. Workload has fallen and some officers injured earlier have yet to return. |

Let $k(u)=u(h_0+h_1u)$ and take $w=W/n,\ s=t/\tau$. For fixed $n$, $dw/ds=\tau k(u)(1-w)-w$. At the fixed baseline workload, the response timescale of a perturbation in injury leave, $(k+1/\tau)^{-1}$, is about **13.59 days**, 4.53 times the 3-day dispatch timescale. The notebook records this value and compares the analytical solution of the scalar equation with numerical integration. Empirical work supports treating ongoing injury leave as a separate state. The team chose the mean assessment time of 14 days for the model. [Study of police injury leave][leave]

### 3. How many posts are still vacant after two consecutive weeks at or above the street-control threshold?

The street-control index is $Q=P_{\rm street}/(P_{\rm street}+\kappa C)$, where $\kappa=0.50$ officers per active offender. The default threshold $q=0.50$ means that street patrol meets the modelled demand implied by the number of active offenders. After control falls below the threshold, $t_R$ is the **start** of the first full 14-day interval at or above it. The commissioner can confirm recovery only at $t_R+14$. The staffing shortfall is $[M-n]_+$ and cumulative vacancies over six months are $A_V=\int_0^{180}[M(t)-n(t)]_+dt$. One post vacant for ten days and ten posts each vacant for one day both contribute ten post-days. Officers on injury leave occupy serving posts. Trainees reserve posts and join the serving workforce upon graduation.

The paired experiment fixes **3% annual growth, dynamic injury leave, crisis switching enabled, 10% retirement at assessment, population-linked expansion of the establishment and a mean training time of 30 days**. Both runs start from the same fully staffed snapshot with some officers already injured and nobody in training. Only the additional recruitment on day 0 varies (1% or 0%). Routine recruitment continues in both runs, with the same rules for entering and leaving crisis mode.

| Recalculated with the original Wolfram functions | 1% additional shock | No additional shock |
|---|---:|---:|
| Cumulative vacancies over six months (post-days) | 163.62 | 159.66 |
| Vacancy gap on day 180 (posts) | 1.080 | 1.076 |
| When does the uninterrupted period at or above the criterion begin? | Starts on day 8.34, confirmed on day 22.34 | At or above the threshold throughout, so a recovery date does not apply |

The upper panel of `figure3Recovery` plots $Q(t)$ for the shocked run and the 0.50 threshold. The lower panel overlays vacancies in both runs on the same time axis. The shocked run still has **0.24 vacant posts** at the start of the qualifying interval and **0.57 vacant posts** at confirmation. The paired difference over six months is **3.96** vacant post-days. Without the additional shock, previously injured officers may still retire, the establishment continues to grow and posts must still wait for trainees to qualify. These processes explain the background vacancies in the control run. A cross-check against the shocked trajectory in the same notebook gives **8.3437 days** of low control, **4.2566 graduates** and **3.8677 retirements** in total, with approximately **100.389 serving officers** and **101.468 authorised posts** at the end. Switching between 15, 30 and 60 days in the NB §4 training selector compares the establishment, serving headcount and street patrol strength under each configuration. The workforce composition plot in the same section shows the number in training, and the training table gives cumulative graduations and vacant post-days. [Event location methods][events]

**How much of the confirmation-day shortfall does the shock add?** `matchedDayVacancy` reads both trajectories at the same time. On day 22.3437, the shocked run has 0.57108 vacant posts and the run without the additional shock has 0.53609, a difference of **0.03499 posts**. The control run never fell below the threshold, but the two runs can still be compared on this common date. The main plot in the lower panel of `figure3Recovery` gives vacancies on the day. Its inset shows the difference in cumulative vacancies between the runs from day 0 to each time point. The shock has added approximately 0.304 vacant post-days by confirmation and 3.957 by day 180. Around 92.3% of the extra burden accrues after confirmation. The post-confirmation period accounts for 87.6% of the observation window. Dividing by the duration of each period gives mean excess vacancies of 0.0136 posts before confirmation and 0.0232 afterwards.

### 4. Which outcomes change under the crisis rule and under different training times?

**Crisis rule.** The main experiment crosses 3 annual population growth rates (0%, 1%, 3%) × 2 injury-leave representations × 2 behavioural rules (routine throughout or crisis switching enabled), giving 12 runs. All use a fixed 1% shock, no permanent retirement and frozen hiring. At each growth rate, the four trajectories share a pre-shock equilibrium with injury leave. The crisis rule changes both subsequent recruitment and the outcomes of encounters. The experiment estimates their combined effect. Let $L(q)$ be the cumulative number of days for which $Q(t)<q$. For each injury-leave representation the policy benefit is $B(q)=L_{\rm routine}(q)-L_{\rm crisis}(q)$, with a positive value giving the number of low-control days saved. Cumulative deaths are counted separately in people.

| Saved zero-growth outcomes, $q=0.50$ | Routine $L$ (days) | Crisis-enabled $L$ (days) | Policy benefit $B$ (days) | Cumulative deaths, routine → crisis-enabled (people) |
|---|---:|---:|---:|---|
| Instantaneous injury leave | 10.392 | 8.425 | 1.967 | 0 → 2.746 |
| Dynamic injury leave | 10.211 | 8.284 | 1.927 | 0 → 2.754 |

For RQ1, both representations give a time benefit of about two days at the default threshold. Retaining injury history changes the estimated benefit from 1.96650 days to 1.92682 days, a reduction of about 57 minutes. Relative to the benefit in the instantaneous model, the correction is **2.02%**. The estimates of the additional deaths attributed to the rule differ by about 0.0085 people (dynamic minus instantaneous). These are scenario outputs from a continuous population model. In the zero-growth dynamic run, control first meets the threshold on day 8.284, recovery is confirmed on day 22.284, and the city exits crisis mode on day 27.691. The RQ2 staffing comparison allows both population growth and medical retirement and uses a different set of trajectories. [Hybrid dynamical systems][hybrid] · [Context for the fictional character][dccode]

Keep these four trajectories and the 0.45/0.60 behavioural switching thresholds fixed, varying only the threshold used for subsequent evaluation. Both models estimate a reduction in low-control days under the policy, but the discrepancy in the instantaneous estimate of the benefit depends on the threshold used to define low control. Time differences are calculated from unrounded values, and cumulative deaths are read directly from the original trajectories.

| Evaluation threshold $q$ recalculated with the original Wolfram functions | Instantaneous benefit (days) | Dynamic benefit (days) | Instantaneous minus dynamic benefit (minutes) |
|---|---:|---:|---:|
| 0.50 (default) | 1.967 | 1.927 | +57 |
| 0.52 | 3.168 | 3.146 | +33 |
| 0.55 | 6.481 | 6.520 | −56 |

The relative correction is defined as $100(B_{\mathrm{instant}}-B_{\mathrm{dynamic}})/B_{\mathrm{instant}}$ and is undefined if the denominator is zero. `policyEffectScale` gives +2.02%, +0.72% and −0.60% at the three evaluation thresholds. A higher threshold changes which intervals of each trajectory count towards the outcome. The four simulated trajectories and their switching histories are the same throughout. The ratio measures the difference between representations. Estimating prediction error against observations would require independent data.

**Hiring and training.** Under the growth and retirement assumptions of the paired staffing experiment, six-month cumulative vacancies under frozen hiring, filling the original establishment, and population-linked expansion are **350.57, 118.43 and 163.62 vacant post-days**, respectively. The original-establishment and expansion runs have 3.08 and 4.26 graduates respectively. The policy table reports $M(180)$ and $n(180)$ alongside vacant post-days. Raising the staffing target allows more trainees to enter, so a higher number of graduates can coexist with more vacant post-days. The original-establishment run ends with a target of 100.00 posts and 99.23 serving officers. The corresponding figures under expansion are 101.47 posts and 100.39 officers. Vacancies in each run are measured against its own authorised establishment. The difference in cumulative post-days therefore cannot be interpreted as an equivalent loss of personnel due to expansion. The table below varies only the mean training time, keeping the 1% shock and expansion target fixed.

`commonStaffingTargets` applies the same population-linked staffing target to these three existing workforce trajectories. Against this target, the six-month shortfalls under frozen hiring, filling the original establishment, and population-linked expansion are 482.40, 250.26 and 163.62 vacant post-days respectively. Only the evaluation target changes in this calculation. Actual admissions, graduations and serving headcounts follow each policy’s original trajectory. The training comparison below holds this expansion policy and its target fixed.

| Saved mean training time | Cumulative graduates by day 8 (people) | Cumulative graduates by day 180 (people) | Total low-control days, $q=0.50$ | Cumulative vacancies over six months (post-days) |
|---|---:|---:|---:|---:|
| 15 days | 0.0160 | 4.70 | 8.3410 | 106.50 |
| 30 days | 0.00854 | 4.26 | 8.3437 | 163.62 |
| 60 days | 0.00442 | 3.46 | 8.3452 | 243.62 |

Extending training from 15 to 60 days adds **137.12 vacant post-days** over six months and extends low control by only about **6 minutes**. With full initial staffing and nobody initially in training, both runs have very few graduates by day 8. The comparison fixes the application rule, admission capacity and initial state. Applying it to a department where trainees are about to graduate would require the corresponding initial training queue. The model provides no conversion between monetary costs and training quality.

<a id="training-law"></a>

**With the same mean of 30 days, which outcome changes when the distribution of training times changes?** In the single-stage model each trainee has the same constant graduation rate, giving a standard deviation of 30 days for the waiting time. With two successive stages of mean duration 15 days each, the total waiting time follows an Erlang-2 distribution with a standard deviation of about 21.21 days. Early graduation becomes less likely, although both distributions allow completion in an arbitrarily short positive time. Each distribution is run with and without the additional shock, starting at full staffing with an empty training queue. Both models use the same admissions rule. Each trajectory recalculates actual admissions from its own serving headcount, trainees and authorised posts. [Derivation for equal-rate compartments][chain]

<!-- GOTHAM-TRAINING-BEGIN -->
| Extra transfer | Training law (mean 30 days) | Day 8 graduates (people) | Day 180 graduates (people) | 180-day vacant post-days |
|---|---|---:|---:|---:|
| No extra transfer | Exponential | 0.00845 | 4.1503 | 159.6604 |
| No extra transfer | Erlang-2 | 0.00205 | 4.1460 | 166.0744 |
| 1% extra transfer | Exponential | 0.00854 | 4.2566 | 163.6173 |
| 1% extra transfer | Erlang-2 | 0.00206 | 4.2532 | 170.0800 |

Shock minus control (post-days), exponential / Erlang-2: 3.9569 / 4.0057. Difference of these contrasts (Erlang-2 minus exponential): 0.0488 post-days.
<!-- GOTHAM-TRAINING-END -->

In the shocked run, switching to two stages adds **6.46 vacant post-days** over six months. The run without the additional shock also gains **6.41 vacant post-days**. The increment attributable to the additional shock changes only from **3.9569** to **4.0057** vacant post-days, so the distribution changes that increment by about **0.0488 vacant post-days**. Although the numbers graduating by the end are similar, differences in the timing of graduations and the resulting feedback on admissions still produce different cumulative vacancies. The available data are insufficient to establish which distribution describes an actual training queue.

<a id="initial-pipeline"></a>

**How does the early result change if a trainee is already in the system before the shock?** The 6.16 minutes above come from the single-stage model with full initial staffing and nobody in training. For a separate comparison, set 100 authorised posts and 99 serving officers, retain the original number on injury leave and use two-stage training in both runs. At the start of day 0, one resident is either already in the second stage or still in the ordinary resident population. In the first case, the trainee reserves the sole vacancy. In the second, the post is immediately available for recruitment. Both changes contribute to the effect of the initial queue. The two runs share the same actual serving headcount, injury leave, custody population, duty fraction, authorised posts and total city population. This starting point is a synthetic staffing snapshot. Both runs use the same absolute day-0 transfer (1% of ordinary residents at the original full-establishment equilibrium with injury leave, or 98.28010 people), so the difference of one resident between the pools does not alter the size of the shock.

For each initial queue, set the mean total training time to 15 or 60 days and run each setting with and without the additional shock for 180 days, giving eight trajectories. `pipelineTable` gives the underlying values, and `pipelineEffects` pairs the results for each initial state. In the shocked runs, extending training from 15 to 60 days adds **57.07 minutes** of low control with an empty queue and **226.84 minutes** with one trainee already in the second stage. The two initial states gain **200.11 and 178.66 vacant post-days** respectively. For a trainee already in the second stage at the start, the remaining mean wait is half the total mean. Cumulative graduations by day 8 fall from 0.66258 to 0.23464 people across the two mean training times. Changing the same waiting-time parameter can therefore affect the early street-control measure and the six-month vacancy burden differently. In this design, the two durations apply both to the remaining stage of the existing trainee and to the entire course for new entrants. Changing the course for new entrants alone would require tracking two entry cohorts. The two starting states differ in the number of trainees, the stages they occupy and the reservation of posts. Isolating the effect of stage would require the same initial number of trainees in both runs.

The mechanism can also be checked without solving the full system. For one trainee initially in the second stage, the fraction completing training by day $t$ is $1-e^{-2t/\tau_{\rm train}}$. By day 8, the two means give 0.65585 and 0.23407, accounting for most of the early cumulative graduations in the runs with an initial trainee. The remainder comes from later entrants. The fractions are continuous person-equivalents. An individual graduation date remains unobserved.

<!-- GOTHAM-SECOND-BEGIN -->
| Model contrast | Unit | Estimate |
|---|---|---:|
| Shocked / control / excess vacancy at confirmation | posts | 0.57108 / 0.53609 / 0.03499 |
| Relative reduction from instantaneous benefit at q = 0.50 / 0.52 / 0.55 | % | 2.018 / 0.716 / -0.601 |
| 60 minus 15 days, late trainees at start = 0 | low-control minutes / vacant post-days | 57.067 / 200.112 |
| 60 minus 15 days, late trainees at start = 1 | low-control minutes / vacant post-days | 226.844 / 178.664 |
<!-- GOTHAM-SECOND-END -->

**Scope.** At the default parameter values, a 0.5% shock does not trigger crisis mode, a 1% shock gives the benefit correction above, and the correction reverses direction at 2%. With the shock fixed at 1%, draw the routine recruitment rate and mean injury-leave duration independently from uniform distributions spanning 80%–120% of their baseline values, recalculating the shared equilibrium for each sample. The two seeds each give 64 parameter sets (the first 32 in the first batch form a nested subset), with median time corrections of 0.03556 and 0.03605 days. The death correction is the additional deaths in the dynamic model minus the additional deaths in the instantaneous model. The 10th–90th percentile intervals span 0 in both batches. These quantiles describe the range of scenarios examined. Both sets of quantiles apply only to the 1% shock held fixed during sampling. [Scope of sensitivity analysis][sensitivity]

<a id="parameters"></a>

## Numerical implementation and reproduction

### Parameters and initialisation

The *Population flows and scenario inputs* cell in [Gotham.nb](./Gotham.nb) generates Table 1. Each row gives the symbol, default value, unit, interpretation and range of variation. All numerical values are scenario inputs set by the team. The source table gives the literature supporting each model mechanism and numerical method. The inputs below describe a fictional scenario, with time measured in days.

| Model component | Default inputs |
|---|---|
| Population and dispatch | The fully staffed reference case has $N_0=10{,}000$ non-police residents and a baseline establishment of $n_0=100$ posts. There are 100 serving officers in the fully staffed initial state and 99 in the initial training-queue experiment. Both initial populations total 10,100. $u_0=0.35,\ u_1=0.80,\ K=100$ people and $\tau_d=3$ days. |
| Resident flows | $j_J=0.00035,\ e=0.02$ day⁻¹, $a=0.0006$ (officer·day)⁻¹, $\tau_I=30$ days and $r=0.60$. $B_{\max}=3$ people/day and $K_B=50$ people. |
| Behaviour and injury leave | The recruitment multiplier and fatality fraction $(m_b,f_b)$ are $(1,0)$ under the routine rule and $(0.70,0.05)$ under the crisis rule. $h_0=0.002,\ h_1=0.004$ day⁻¹, and the mean time to assessment is $\tau=14$ days. The demand weight is $\kappa=0.50$ officers per active offender. |
| Staffing and growth | $p=0$ in the main experiment and $p=0.10$ in the staffing experiment. The training intake cap is $c_{\max}=0.5$ people/day, $\alpha=0.0001$ day⁻¹, $\tau_{\rm fill}=7$ days and $\tau_{\rm train}=30$ days (also compared with 15 and 60 days). $g_y=0,\,0.01,\,0.03$. |

$\gamma=\ln(1+g_y)/365$ is the daily city growth rate, $j_b=j_Jm_b$ is the effective recruitment rate, and $\dot C/C$ is the net rate of change per active offender when $C>0$. If recruitment flows and the population available for recruitment are observed, the routine regime has $m_b=1$ and the baseline rate $j_J$ can be estimated. If only the crisis regime is observed and both the baseline rate and the multiplier are unknown, the data constrain only the product $j_Jm_b$. When the injury hazard $h(u)$ is approximately constant, the probability that an officer continuously on duty sustains an injury within $\Delta t$ days is $1-\exp[-h(u)\Delta t]$. The ratio $\tau_d/\tau$ compares the dispatch time scale with the mean assessment time. The product $\gamma\tau$ is the logarithmic growth of the reference population over one mean assessment period.

### Checking the equations against the personnel flows

Let $P_{\rm street}=uP$ and $u_*(C)=u_0+(u_1-u_0)C/(K+C)$. Integration, conservation checks and plots use the same flow definitions. The fractions satisfy $r,f_b,p\in[0,1]$ and $0<u_0<u_1\le1$. All rates are non-negative, and all half-saturation scales and waiting times are positive.

| Flow | Definition and destination (people/day) |
|---|---|
| Residents | $J=j_Jm_b S$ flows from $S$ to $C$, and $E=eC$ returns from $C$ to $S$. With $B=B_{\max}C/(K_B+C)$, the flow into custody is $A=aP_{\rm street}C+(1-f_b)B$ and the flow into cumulative deaths is $F=f_bB$. The release flow $I/\tau_I$ returns in proportions $r$ and $1-r$ to $S$ and $C$, respectively. |
| Growth and establishment | $G=\gamma N_{\rm ref}$ enters $S$, where $N_{\rm ref}(t)=N_0e^{\gamma t}$. The fixed establishment is $M=n_0$ and the population-linked establishment is $M=n_0N_{\rm ref}/N_0$. |
| Injury leave and retirement | $Z=uP(h_0+h_1u)$ moves from $P$ to $W$. Of the assessment flow $W/\tau$, $R=pW/\tau$ people per day move to $V$ and the remainder return to $P$. |
| Hiring and training | $H=\min\{c_{\max},\alpha S,[M-n-T]_+/\tau_{\rm fill}\}$ moves from $S$ to $T$, where $[x]_+=\max(x,0)$. With hiring frozen, $H=0$. The graduation flow $U=T/\tau_{\rm train}$ moves from $T$ to $P$. |

$$
\begin{aligned}
\dot S&=G-J+E+rI/\tau_I-H, & \dot C&=J-E-A-F+(1-r)I/\tau_I,\\
\dot I&=A-I/\tau_I, & \dot D&=F,\\
\dot P&=U+(1-p)W/\tau-Z, & \dot W&=Z-W/\tau,\\
\dot T&=H-U, & \dot V&=R,\\
\dot u&=(u_*(C)-u)/\tau_d. &&
\end{aligned}
$$

In the two-stage experiment, $T$ again denotes all trainees. Let $B_2$ denote the number currently in the second stage, leaving $T-B_2$ in the first stage. Setting $a_2=2/\tau_{\rm train}$ gives $\dot B_2=a_2(T-2B_2)$, $U=a_2 B_2$ and $\dot T=H-U$. The population balance counts $T$ once, and the initial values must satisfy $0\le B_2(0)\le T(0)$. The experiment comparing waiting-time distributions with the same mean sets both initial values to zero. The initial training-queue experiment sets both to zero or both to one. The personnel balance always uses the actual initial headcount $n(0)$, while $n_0=100$ sets the reference establishment and is used in the city population balance.

The equations above are written in terms of healthy officers $P$ and officers on injury leave $W$. The dynamic model equivalently integrates $n,W$ and calculates $P=n-W$. In the instantaneous model with $n=n_0,\ p=0$, the duty fraction $u$ determines $W_{\rm inst}=n_0 k\tau/(1+k\tau)$, where $k=u(h_0+h_1u)$. For each completed scenario, the population and serving-officer balances are checked at daily intervals and at event times.

$$
S+C+I+T+V+P+W+D=N_{\rm ref}+n_0,\qquad
n(t)=n(0)+\int_0^t(U-R)\,ds .
$$

Medical retirement transfers injured officers to the city resident stock $V$, leaving both the healthy headcount and cumulative deaths continuous at the time of transfer. With full initial staffing, no trainees, no retirements and no expansion, the training intake should be zero. With hiring frozen and $T(0)=0$, $\dot n=-R$. The integral $\int [M-n]_+dt$ counts vacant post-days, including posts reserved by trainees. The integral $\int Wdt$ counts person-days of injury leave. After medical retirement, officers remain in $V$ for the rest of the 180-day window. Fixed characters are excluded from the population balance.

<a id="execute"></a>

### Reproducing the outcome measures from the initial state

1. **Set the starting conditions for each comparison.** NB §2 first finds a feasible equilibrium for the zero-growth routine model and repeats the calculation with injury leave. The four RQ1 runs share the injury-leave equilibrium and then transfer the specified residents from $S$ to $C$. RQ2 applies or omits the extra shock under identical staffing conditions. The initial training-queue experiment reallocates one person from the fully staffed reference snapshot to leave one vacancy. The absolute number transferred is the same for the empty queue and for the queue with one trainee in the final stage.
2. **Locate events.** Determine the initial regime immediately after the shock before integration, then use continuous expressions to locate threshold crossings during integration. The behavioural switching thresholds and the evaluation threshold for time spent below the control criterion are defined separately. Both `equilibrium` and `controlExposure` locate roots in sign-changing brackets using `FindRoot[..., Method -> "Brent"]`. The latter checks crossings on a finer interpolation grid and compares them with integration events at the default evaluation threshold. [Brent’s original algorithm][brent] The start of a qualifying interval and the confirmation date are separated by the full recovery window. Distinct statuses are retained for runs that never fall below the threshold, recovery that remains unconfirmed at the horizon, and a zero denominator in the measure.
3. **Check boundary cases.** NB §3 and §6 check the population and personnel balances, non-negativity, analytical decay when new injuries are switched off, zero intake when recruitment is unnecessary, and early solver termination. If the control index is undefined for part of an interval, read `knownLowDays` and `undefinedDays` separately. The full-window `lowDays` is marked as missing. A recovery confirmed before the gap remains identifiable.
4. **Locate the trajectories.** Keep the directory structure and choose **Evaluation → Evaluate Notebook** in a fresh Mathematica kernel. `reportEvidence` lists the objects, and `runRegister` records the configurations. `trainingShapePairs` and `trainingShapeFinePairs` store the default and refined runs for the waiting-time distributions with the same mean. Use `pipelineDefault[{late,mean,pulse}]` or `pipelineFine[{late,mean,pulse}]` to retrieve the initial training-queue experiment. The value of `late` is 0 (empty queue) or 1 (one second-stage trainee reserves the only vacancy), `mean` is 15 or 60 days, and `pulse` is 1 (extra shock) or 0.
5. **Verify the results.** `reviewChecks` checks personnel conservation, two-stage training, independent quadrature and numerical refinement. `companionPlanChecks` checks the evidence index and displayed values in this plan against the calculations from the same revision.

In NB §3, `baselineAggregate` checks the analytical trajectory for the combined headcount. In NB §4, `staffingBurdenTiming` gives cumulative differences before and after confirmation and over the full window. In NB §6, `commonStaffingTargets`, `staffingPolicyCrossings` and `policyRefinementContrast` give the vacancy burden under a common establishment, the crossings of the hiring-policy curves, and the refinement comparison across all four policy trajectories, respectively. Refining all four trajectories together changes the RQ1 time correction at the default evaluation threshold by only about 0.0044 seconds.

<a id="sensitivity"></a>

### Evidence on bifurcation, sensitivity and numerical error

- **Dispatch time scale and local stability.** In the minimal model with zero growth, all officers healthy and routine behaviour throughout, the reduced equilibrium coordinates are the number of active offenders, the number in custody and the actual duty fraction. Taking $d=1/\tau_d$ as the control parameter, `dispatchCertificate` derives the cubic characteristic polynomial from the reduced Jacobian and checks $a_1,a_2,a_3>0$ and $a_1a_2>a_3$. Holding the other inputs fixed, the equilibrium is locally stable for every $d>0$, with no loss of local stability along this parameter path. Trajectories with recorded events describe the model that permits behavioural switching. [Boyd, EE102 Lecture 13, slide labelled 13–26][boyd]
- **Initial conditions and parameters.** Shock fractions of 0.5%, 1% and 2% test the size of the initial transfer. The four matched combinations of policy and injury-leave representation share a pre-shock equilibrium. Seeds 731 and 2026 each provide 64 parameter draws, giving 512 policy trajectories. The first 32 draws from the first batch form a nested check. For each draw, calculate the policy differences and the corrections between models, then summarise the median, the 10th and 90th percentiles, cases in which the crisis rule was never triggered, and completion status. The simulation quantiles describe variation within the specified scenarios. [Scope of inference from the ensemble design][sensitivity]
- **Time windows.** `windowTable` crosses observation horizons of 90, 180 and 365 days with confirmation windows of 7, 14 and 28 days. On the zero-growth, dynamic-leave crisis trajectory, the qualifying intervals all begin at about day 8.284. The confirmation date is that starting day plus the corresponding window. In the RQ2 scenario with population growth and medical retirement, recovery is confirmed on day 22.34.
- **Numerical accuracy and cost.** For the fixed-duty injury-leave problem with an analytical solution, the 90-day scalar Fehlberg 4(5) calculation tightens the absolute tolerance from $10^{-5}$ to $10^{-8}$ people. The maximum global error against the analytical solution at accepted step endpoints falls from $2.76\times10^{-6}$ to $3.62\times10^{-9}$ people, while the number of right-hand-side evaluations rises from 102 to 354. The same Fehlberg coefficients give the stability function used to calculate the perturbation amplification factor at every accepted step size in both runs. Its maximum absolute values are 0.86231 and 0.93641, respectively, both below 1. This shows step-by-step decay for the fixed-duty subproblem at the accepted step sizes in both runs. The full switching system uses `NDSolveValue` with event location, and Wolfram selects the internal integration method automatically. For both typical and near-trigger scenarios, the comparison uses maximum step sizes of 0.5 and 0.25 days and accuracy goals of 9 and 10. The differences in time below the control criterion are less than $2\times10^{-8}$ days in the cases checked. For four distinct staffing trajectories, independent quadrature of vacancies is checked against the cumulative state, and the maximum step size is halved with the error goal raised from 9 to 10. The six-month difference in vacant post-days between the shocked and zero-shock runs changes by less than $4\times10^{-8}$ post-days. The difference in low-control time for 60 versus 15 days of training changes by less than $4\times10^{-7}$ minutes. These comparisons measure the influence of the numerical settings. The ensemble experiment characterises uncertainty in the model parameters separately. [Fehlberg’s original report](https://ntrs.nasa.gov/citations/19690021375) · [Event location][events] · [Wolfram NDSolveValue](https://reference.wolfram.com/language/ref/NDSolveValue.html)

<a id="sources"></a>

## Background sources and where they are used

| Source | What it supports and limits of applicability |
|---|---|
| *Gotham Central* and DC’s account of Batman | The comic centres on the city police department. The extra transfer on day 0 and the crisis rule are fictional counterfactuals defined by the researchers. [Publisher’s description][dc] · [Character background][dccode] |
| Kwofie, Dogbatsey and Moore (2023), Figure 1 and equations (1)–(4), and Holling (1959) | The former provides a precedent for compartments and flows describing active crime, custody and release. The latter supplies the finite-capacity analogy for the saturating response. This project defines its own recruitment rule, states, parameters and units. [Compartmental study of crime][crime] · [Saturating response][holling] |
| NYC Mayor’s Management Report, FY2023, printed pages 62 and 447–448 | The budgeted uniformed establishment was 35,030 and the actual headcount was 33,797, a gap of 1,233 officers. Absence due to injury on duty accounted for 1.08% of paid scheduled hours. The staffing figures are headcounts at a point in time, while the absence figure is a proportion of hours over the fiscal year. They motivate the distinction between posts, serving officers and absences. Estimating the duration of each spell of injury leave and the probability of retirement still requires individual start and end dates and assessment outcomes. [Original staffing table and footnote 2][nycstaff] · [Absence table, denominator and definition][nycabsence] |
| Violanti et al. (2013), Crawford and Disney (2014), and Merrick et al. (2023) | Shift and sick-leave records for 419 officers support modelling sustained absence. Research on medical retirement in England and Wales gives the institutional context for leaving the service after assessment. Merrick et al. studied Western Australian trainees. Their methods section records a six-month academy programme. Gotham uses 15, 30 and 60 days as mean effective waiting times from training intake to taking up a post in synthetic scenarios. The team also set the mean assessment time of 14 days and the retirement fraction of 10%. Establishing actual waiting times and attrition requires individual dates of entry into training, graduation, withdrawal and taking up a first post. [Injury-leave records][leave] · [Retirement study][retire] · [Training study, Methods/Setting][train] · [Serial-stage model][chain] |
| Dynamical systems, numerical integration and event handling | Neighbouring trajectories, the cubic Routh–Hurwitz criterion, hybrid systems, embedded Runge–Kutta methods and event location support the local stability analysis and numerical checks. Brent (1971) gives a root-finding algorithm for a bounded interval with opposite signs at its endpoints. In Boyd’s EE102 Lecture 13, the slide labelled 13–26 gives the stability conditions on the coefficients of a cubic. The citywide scenario curves and numerical findings come from the companion notebook. [Boyd’s cubic criterion][boyd] · [Brent’s bracketed root-finding algorithm][brent] · [NIST DLMF §3.5(v) on Gaussian quadrature][gauss] · [Hybrid dynamical systems][hybrid] · [Wolfram WhenEvent](https://reference.wolfram.com/language/ref/WhenEvent.html) |

Both research questions share a limit on extrapolation to real settings. The study did not estimate Gotham’s parameters from observed trajectories or validate intervention effects against independent city data. Testing predictions for real policing would require contemporaneous figures for posts and serving officers, individual injury-leave records and assessment outcomes, and dates of training intake and first deployment. A single absence snapshot gives only the stock at one point in time.

[dc]: https://www.dc.com/graphic-novels/gotham-central-2003/gotham-central-book-one-in-the-line-of-duty
[dccode]: https://www.dc.com/blog/2022/03/02/why-batman-doesnt-kill
[crime]: https://doi.org/10.3389/fams.2022.1086745
[holling]: https://doi.org/10.4039/Ent91385-7
[boyd]: https://web.stanford.edu/~boyd/ee102/ctrl-dyn.pdf#page=26
[brent]: https://maths-people.anu.edu.au/~brent/pub/pub005.html
[leave]: https://doi.org/10.5271/sjweh.3342
[retire]: https://doi.org/10.1016/j.jpubeco.2013.05.006
[train]: https://doi.org/10.1007/s10926-022-10059-2
[events]: https://doi.org/10.1016/S0898-1221%2800%2900045-6
[hybrid]: https://doi.org/10.1109/MCS.2008.931718
[sensitivity]: https://doi.org/10.1016/j.envsoft.2010.04.012
[nycstaff]: https://www.nyc.gov/assets/operations/downloads/pdf/mmr2023/nypd.pdf#page=8
[nycabsence]: https://www.nyc.gov/assets/operations/downloads/pdf/mmr2023/paid_absence_rates.pdf
[gauss]: https://dlmf.nist.gov/3.5#v
[chain]: https://doi.org/10.1007/s00285-019-01412-w
