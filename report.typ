// Change these values to update the cover and PDF metadata.
#let report-title = "Recovery in Gotham"
#let authors = ("Lijiangke Liu", "Yifan Wu")
#let module = "DESE71019"
#let project-url = "https://github.com/WkGrrk/Gotham_Simulation"
#let ink = rgb("#17263D")
#let muted = rgb("#475569")
#let rule = rgb("#B9C5D1")
#let accent = rgb("#23586C")

#let bat-svg = bytes((```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 164 69"
     fill="none" stroke="#000" stroke-width="2.5"
     stroke-linecap="round" stroke-linejoin="round">
  <path d="M82 65
           C77 49 66 46 58 57
           C55 39 43 34 33 46
           C29 31 18 24 4 26
           C18 13 33 6 49 5
           C52 15 59 21 72 23
           L74 11 L79 18 H85 L90 11 L92 23
           C105 21 112 15 115 5
           C131 6 146 13 160 26
           C146 24 135 31 131 46
           C121 34 109 39 106 57
           C98 46 87 49 82 65 Z"/>
  <path d="M72 24 C61 27 46 31 33 44
           M92 24 C103 27 118 31 131 44"
        stroke-width="1.25"/>
</svg>
```).text)
#let bat-emblem(width, alt: none) = image(bat-svg, width: width, alt: alt)

#set document(title: report-title, author: authors)
#set text(font: "Libertinus Serif", size: 11pt, lang: "en", region: "GB")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.")
#set page(
  paper: "a4",
  margin: (x: 25mm, top: 25mm, bottom: 25mm),
  footer: [
    #line(length: 100%, stroke: 0.45pt + rule)
    #v(2mm)
    #set text(font: "Arial", size: 8.5pt, fill: muted)
    #grid(
      columns: (1fr, auto, 1fr),
      align: (left + horizon, center + horizon, right + horizon),
      [#report-title],
      bat-emblem(10mm),
      context counter(page).display("1"),
    )
  ],
)

#block[
  #set par(justify: false, leading: 0.45em)
  #text(font: "Arial", size: 10pt, weight: "bold", fill: ink)[Imperial College London]
  #v(2mm)
  #text(font: "Arial", size: 10pt, fill: muted)[#module · Modelling and Simulation]

  #v(58mm)
  #place(right, dy: -8mm, bat-emblem(38mm, alt: "Black line drawing of a bat emblem"))
  #line(length: 17mm, stroke: 2pt + ink)
  #v(9mm)
  #text(size: 43pt, weight: "bold", fill: ink)[#report-title]
  #v(5mm)
  #text(size: 19pt, fill: muted)[
    Street control, injury leave and police staffing after a recruitment shock
  ]

  #v(18mm)
  #text(font: "Arial", size: 12pt, weight: "bold", fill: ink)[Lijiangke Liu #text(weight: "regular")[(CID 02425166)] #h(5mm) Yifan Wu #text(weight: "regular")[(CID 02264042)]]
  #v(5mm)
  #link(project-url)[
    #underline(text(font: "Arial", size: 10pt, fill: muted)[Coursework repository])
  ]
]

#v(1fr)
#block[
  #set text(font: "Arial", size: 8.5pt, fill: muted)
  #set par(justify: false, leading: 0.4em)
  *AI declaration* #linebreak()
  We developed the research idea and its Gotham setting, with assistance from OpenAI Codex in coding, checking results, and preparing the report.
]

#let mist = rgb("#EAF2F5")
#set text(size: 11pt)
#set par(leading: 0.64em, spacing: 0.91em, justify: false)
#show heading.where(level: 1): set text(size: 17pt, fill: ink, weight: "bold")
#show heading.where(level: 2): set text(size: 13pt, fill: ink, weight: "bold")
#show heading.where(level: 1): set block(above: 1.05em, below: 0.65em)
#show heading.where(level: 2): set block(above: 0.85em, below: 0.5em)
#show figure.caption: set text(size: 9.3pt, fill: muted)
#show figure.caption: set align(left)
#show figure.caption: set par(justify: false)
#set figure(gap: 6pt)
#set math.equation(numbering: "(1)")
#set table(stroke: (x, y) => (bottom: 0.4pt + rgb("#CBD5E1")), inset: (x: 6pt, y: 4pt))
#let tab(columns, ..cells) = {
  set text(size: 9.2pt)
  set par(justify: false)
  table(columns: columns, align: (x, y) => if x == 0 { left } else { right },
    fill: (x, y) => if y == 0 { mist } else { none }, ..cells)
}
#let plot(path, alt, width: 100%) = image(path, width: width, alt: alt)
// Day-zero 1% transfer, 3% annual growth and 10% retirement at assessment.
// Sample vacantAt[r,t] and r["series"]["vacancyDays"][t] every half day and at both crossings.
// Straight-line interpolation after simplification differs from sampled points by less than 0.06 pt at print size.
#let hiring-trajectories = image(bytes(```svg
<svg xmlns="http://www.w3.org/2000/svg" width="454" height="165" viewBox="0 0 454 165">
<g font-family="Arial, sans-serif" fill="#243448">
<text x="115" y="10" font-size="9.5" text-anchor="middle">A   Vacancies on each day</text>
<text x="351" y="10" font-size="9.5" text-anchor="middle">B   Cumulative vacancy burden</text>
<path d="M69,23L84,23" fill="none" stroke="#384B60" stroke-width="1.55"/>
<text x="88" y="25.8" font-size="8.1" text-anchor="start">Frozen hiring</text>
<path d="M162,23L177,23" fill="none" stroke="#007663" stroke-width="1.55" stroke-dasharray="5 2.5"/>
<text x="181" y="25.8" font-size="8.1" text-anchor="start">Fill original posts</text>
<path d="M275,23L290,23" fill="none" stroke="#A24B13" stroke-width="1.55" stroke-dasharray="7 2.5 1.5 2.5"/>
<text x="294" y="25.8" font-size="8.1" text-anchor="start">Expand with population</text>
<!-- Panel A -->
<path d="M32,134L209,134" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M29.7,134L32,134" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="27.9" y="136.6" font-size="8" text-anchor="end">0</text>
<path d="M32,109.25L209,109.25" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M29.7,109.25L32,109.25" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="27.9" y="111.85" font-size="8" text-anchor="end">1</text>
<path d="M32,84.5L209,84.5" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M29.7,84.5L32,84.5" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="27.9" y="87.1" font-size="8" text-anchor="end">2</text>
<path d="M32,59.75L209,59.75" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M29.7,59.75L32,59.75" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="27.9" y="62.35" font-size="8" text-anchor="end">3</text>
<path d="M32,35L209,35" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M29.7,35L32,35" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="27.9" y="37.6" font-size="8" text-anchor="end">4</text>
<path d="M32,35L32,134" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<path d="M32,134L209,134" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<path d="M32,134L32,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="32" y="145" font-size="8" text-anchor="middle">0</text>
<path d="M91,134L91,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="91" y="145" font-size="8" text-anchor="middle">60</text>
<path d="M150,134L150,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="150" y="145" font-size="8" text-anchor="middle">120</text>
<path d="M209,134L209,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="209" y="145" font-size="8" text-anchor="middle">180</text>
<text x="120.5" y="159" font-size="8.2" text-anchor="middle">Day after transfer</text>
<text x="9" y="84.5" font-size="8.2" text-anchor="middle" transform="rotate(-90 9 84.5)">Vacant posts</text>
<polyline points="32,134 36.42,131.64 40.85,129.16 56.58,119.96 63.69,115.89 71.33,111.62 80.46,106.62 104.28,93.88 134.76,77.87 170.16,59.5 209,39.55" fill="none" stroke="#384B60" stroke-width="1.55" stroke-linejoin="round"/>
<polyline points="32,134 42.33,128.63 45.77,126.98 49.21,125.45 53.14,123.88 56.58,122.68 60.02,121.61 63.69,120.64 67.4,119.79 71.33,119.03 75.76,118.32 80.46,117.69 88.54,116.88 97.88,116.22 108.7,115.72 120.99,115.37 135.25,115.13 152.46,115 209,114.91" fill="none" stroke="#007663" stroke-width="1.55" stroke-dasharray="5 2.5" stroke-linejoin="round"/>
<polyline points="32,134 37.9,129.72 41.83,126.98 45.27,124.73 48.72,122.65 52.16,120.78 56.09,118.87 60.02,117.22 63.69,115.89 67.89,114.58 71.83,113.55 76.25,112.56 80.46,111.77 84.61,111.12 89.03,110.52 98.38,109.56 109.19,108.8 121.97,108.23 136.23,107.84 153.93,107.57 176.55,107.4 209,107.28" fill="none" stroke="#A24B13" stroke-width="1.55" stroke-dasharray="7 2.5 1.5 2.5" stroke-linejoin="round"/>
<text x="86.69" y="79.89" font-size="8.1" text-anchor="middle">Day 32.23</text>
<path d="M80.69,82.89L64.69,112.49" fill="none" stroke="#4B5C6D" stroke-width="0.7"/>
<circle cx="63.69" cy="115.89" r="2.4" fill="white" stroke="#4B5C6D" stroke-width="0.9"/>
<!-- Panel B -->
<path d="M267,134L446,134" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M264.7,134L267,134" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="262.9" y="136.6" font-size="8" text-anchor="end">0</text>
<path d="M267,106.5L446,106.5" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M264.7,106.5L267,106.5" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="262.9" y="109.1" font-size="8" text-anchor="end">100</text>
<path d="M267,79L446,79" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M264.7,79L267,79" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="262.9" y="81.6" font-size="8" text-anchor="end">200</text>
<path d="M267,51.5L446,51.5" fill="none" stroke="#DCE5EA" stroke-width="0.55"/>
<path d="M264.7,51.5L267,51.5" fill="none" stroke="#8796A4" stroke-width="0.6"/>
<text x="262.9" y="54.1" font-size="8" text-anchor="end">300</text>
<path d="M267,35L267,134" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<path d="M267,134L446,134" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<path d="M267,134L267,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="267" y="145" font-size="8" text-anchor="middle">0</text>
<path d="M326.67,134L326.67,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="326.67" y="145" font-size="8" text-anchor="middle">60</text>
<path d="M386.33,134L386.33,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="386.33" y="145" font-size="8" text-anchor="middle">120</text>
<path d="M446,134L446,136.6" fill="none" stroke="#8796A4" stroke-width="0.65"/>
<text x="446" y="145" font-size="8" text-anchor="middle">180</text>
<text x="356.5" y="159" font-size="8.2" text-anchor="middle">Day after transfer</text>
<text x="238" y="84.5" font-size="8.2" text-anchor="middle" transform="rotate(-90 238 84.5)">Vacant post-days</text>
<polyline points="267,134 270.98,133.95 274.96,133.81 278.93,133.57 282.91,133.23 286.89,132.79 290.87,132.24 294.84,131.59 299.05,130.79 303.3,129.88 307.27,128.92 311.75,127.73 316.01,126.48 320.2,125.14 324.18,123.78 332.14,120.77 340.09,117.39 344.07,115.56 348.54,113.39 356.5,109.25 364.46,104.74 372.41,99.87 376.39,97.29 380.86,94.29 388.82,88.66 396.77,82.67 404.73,76.32 408.71,73.01 413.18,69.18 421.14,62.08 425.12,58.4 429.59,54.15 437.55,46.31 441.52,42.26 446,37.59" fill="none" stroke="#384B60" stroke-width="1.55" stroke-linejoin="round"/>
<polyline points="267,134 274.46,133.84 281.92,133.36 289.87,132.55 299.05,131.31 306.78,130.08 316.01,128.47 333.13,125.19 356,120.53 386.33,114.14 446,101.43" fill="none" stroke="#007663" stroke-width="1.55" stroke-dasharray="5 2.5" stroke-linejoin="round"/>
<polyline points="267,134 270.48,133.95 274.46,133.78 277.94,133.52 281.92,133.13 285.89,132.62 289.87,132.02 299.05,130.34 307.27,128.57 316.01,126.48 324.68,124.26 334.62,121.59 358.99,114.72 392.8,104.83 446,89.01" fill="none" stroke="#A24B13" stroke-width="1.55" stroke-dasharray="7 2.5 1.5 2.5" stroke-linejoin="round"/>
<text x="303.01" y="99.48" font-size="8.1" text-anchor="middle">Day 49.28</text>
<path d="M305.51,102.48L315.21,123.08" fill="none" stroke="#4B5C6D" stroke-width="0.7"/>
<circle cx="316.01" cy="126.48" r="2.4" fill="white" stroke="#4B5C6D" stroke-width="0.9"/>
</g>
</svg>
```.text), format: "svg", width: 100%, alt: "Daily vacancies and cumulative vacant post-days under frozen hiring, filling the original establishment, and population-linked expansion. Frozen hiring and expansion cross on day 32.23 for daily vacancies and day 49.28 for cumulative vacancy burden.")
#let src(target, n) = link(target)[\[#n\]]
#let computational-revision = "f291376d35d1bbb17ad3e740afe6572ec1713518"
#let notebook-url = project-url + "/blob/" + computational-revision + "/Gotham.nb"

#pagebreak()
#set page(margin: (x: 25mm, top: 22mm, bottom: 23mm))

#block[
  #text(size: 30pt, weight: "bold", fill: ink)[Contents]
  #v(3mm)
  #line(length: 17mm, stroke: 1.2pt + accent)
  #v(2mm)
  #set text(font: "Arial", size: 10pt, fill: muted)
  #set outline.entry(fill: repeat(gap: 0.42em, text(size: 8pt, fill: rule)[.]))
  #show outline.entry.where(level: 1): set block(above: 1.1em)
  #show outline.entry.where(level: 1): set text(size: 11pt, weight: "bold", fill: ink)
  #show outline.entry.where(level: 2): set block(above: 0.60em)
  #outline(title: none, depth: 2, indent: 1.4em)
]

#pagebreak()
#heading(numbering: none)[Abstract]

Street control can recover while police posts remain vacant after a recruitment shock. In a synthetic 180-day model of Gotham, 1% of ordinary residents enter active crime on day zero. At zero growth and a control threshold of 0.50, the combined crisis rule saves 1.927 low-control days and adds 2.754 model deaths under dynamic injury leave. Accounting for injury history reduces the estimated time benefit by 57 minutes (2.02%) and increases the death increment by 0.0085. With 3% annual growth, medical retirement and posts linked to a common reference-population projection, street recovery is confirmed on day 22.34 after 14 consecutive days at or above the threshold. At confirmation, 0.571 posts are vacant, including 0.035 attributable to the shock. Of the 3.96 additional vacant post-days, 92.3% accrue after confirmation. Starting fully staffed with an empty single-stage training queue, extending mean training from 15 to 60 days adds 137.12 vacant post-days and only 6.16 minutes of low control.

#counter(heading).update(0)
= Question and scope <sec-scope>

After the Joker recruits a group of Gotham residents, two records could tell different stories about the city’s recovery. The deployment record counts officers actually on street patrol. The staffing record counts serving officers against authorised posts. An injured officer retains a post while off patrol. A medical retirement leaves a vacancy, and a trainee may reserve that vacancy weeks before joining the force. Taking the department-centred perspective of _Gotham Central_, we use a fictional crisis rule coupling the Joker’s recruitment with Batman’s response to examine when these measures diverge. #src(<r-dc>, 1)

Public workforce records motivate the distinction. The FY2023 New York City Mayor’s Management Report lists 35,030 budgeted uniformed NYPD positions and an actual headcount of 33,797, a difference of 1,233. Its absence table reports a separate 1.08% for line-of-duty injury leave as a share of paid scheduled hours. The headcount gap measures positions at a point in time. The absence rate measures time during a year. Estimating a mean leave duration would require dates and counts for individual absences. The records therefore motivate distinct model states for approved posts, serving staff and healthy staff. The durations and hazards in Gotham are scenario inputs. #src(<r-nyc>, 2)

The model follows one well-mixed city for 180 days. Fractional counts represent continuous population stocks. Police hiring is a departmental decision. The Joker’s recruitment and Batman’s response follow stipulated rules. Two comparisons separate the effects of those rules from the timing of workforce replacement.

- *RQ1.* How does modelling time on injury leave change the 180-day effect attributed to the crisis rule on low-control days and deaths? Within each injury representation we compare the crisis-enabled rule with routine behaviour, then compare those effects across representations.
- *RQ2.* When street recovery is confirmed, how many posts remain vacant, and how do hiring policy and training time affect 180-day vacancy-days? We compare matched personnel trajectories at the same calendar time and over the full window.

= Minimal model and scales <sec-model>

The smallest model tracks ordinary residents $S$, people active in street crime $C$ and people in custody $I$. All stocks are in people and continuous flows are in people per day. The split between active crime, custody and release follows the compartmental structure of Kwofie et al. Gotham uses externally driven recruitment and sends released residents directly into one of two groups. Daily recruitment is $J=j_J S$, voluntary exit is $E=e C$ and the mean custody time is $tau_I$. A fraction $r$ of releases enters $S$ and the rest re-enters $C$. #src(<r-crime>, 3)

#figure(plot("figures/population-flows.png", "Compartment diagram with solid continuous transfers and a dashed recruitment shock"),
  caption: [Population flows. Solid arrows are continuous transfers in people/day. The dashed arrow transfers 1% of pre-shock ordinary civilians from $S$ to $C$ once, at day 0. The first model uses $S$, $C$ and $I$. The additional compartments are introduced in @sec-leave. Notebook object `figure1`.]) <fig-flows>

Let $P_s$ be the number on patrol. Police arrests increase with both $P_s$ and $C$. Batman contributes $B(C)=B_max C/(K_B+C)$ contacts per day, where $K_B$ is the active population at half capacity. This borrows the form of a saturating response to represent one individual’s finite capacity. In routine mode every contact enters custody. Hence $A=a P_s C+B(C)$ and the resident equations are #src(<r-holling>, 4)

$ dot(S) = -J + E + r I/tau_I, quad
  dot(C) = J - E - A + (1-r) I/tau_I, quad
  dot(I) = A - I/tau_I. $ <eq-residents>

The resident equations sum to zero. Each outflow vanishes when its source stock is empty, so the continuous dynamics preserve nonnegative populations. In the fully healthy baseline $P_s=n_0 u$. The duty fraction $u$ moves toward a saturating target over the dispatch time $tau_d$.

$ u_*(C)=u_0+(u_1-u_0) C/(K+C), quad
  dot(u) = (u_*(C)-u)/tau_d. $ <eq-duty>

The interval from $u_0$ to $u_1$ is invariant because the target stays within it. At day zero the pulse moves $0.01 S^*$ people from $S$ to $C$, where the asterisk denotes pre-shock equilibrium. Roughly 98 people move at default inputs. Custody, duty and total population stay continuous. The duty target jumps, but actual dispatch adjusts over time, so patrol can peak after active crime.

#figure(tab((1fr, 1.45fr, 1.20fr), table.header([*Module*], [*Scenario input*], [*Value and unit*]),
  [Scale], [$N_0$, $n_0$], [10,000 people, 100 posts],
  [Recruitment and exit], [$j_J$, $e$], [0.00035, 0.020 day⁻¹],
  [Police arrests], [$a$], [0.00060 (officer·day)⁻¹],
  [Batman contacts], [$B_max$, $K_B$], [3 people/day, 50 people],
  [Custody], [$tau_I$, $r$], [30 days, 0.60],
  [Dispatch], [$u_0$, $u_1$, $K$, $tau_d$], [0.35, 0.80, 100 people, 3 days],
  [Absence and control], [$h_0$, $h_1$, $tau$, $kappa$], [0.002, 0.004 day⁻¹, 14 days, 0.50 officer/active person],
  [Intake and staffing], [$c_max$, $alpha$, $tau_("fill")$, $tau_("train")$], [0.5 people/day, 0.0001 day⁻¹, 7 days, 15/30/60 days],
  [Scenarios], [$p$, annual growth $g_y$, initial transfer], [0/0.10, 0/1/3%, 0/1% default contrasts]),
  caption: [Scale, rate and timing assumptions. The 10,000 baseline excludes police. All numerical inputs are synthetic. The notebook’s `ledger` lists the sensitivity ranges.], kind: table) <tab-inputs>

The crisis rule tracks street control $Q=P_s/(P_s+kappa C)$, where $kappa C$ expresses demand in units of patrol officers. Crisis mode starts when $Q$ crosses 0.45 downwards or the day-zero pulse leaves $Q<=0.45$. The Joker’s continuing recruitment then falls to 70% of its routine rate and 5% of Batman’s contacts result in model deaths. An upward crossing of 0.60 restores routine recruitment and sends all contacts to custody again. Contact capacity stays fixed. We use a separate threshold $q$ to evaluate recovery.

Scaling the resident stocks and patrol by $N_0$ and $n_0$ respectively distinguishes a population fraction from a proportion of the force. With time scaled by the assessment duration introduced in @sec-leave, the dispatch ratio is $tau_d/tau=3/14$. With annual population growth $g_y$, the daily growth rate is $gamma=ln(1+g_y)/365$. The dimensionless rate $gamma tau$ is about 0.00113 at 3% annual growth, so growth is small over one assessment interval and accumulates over the full staffing window. The day-zero transfer redistributes existing residents at once. Subsequent arrivals follow a common population projection. This projection also sets the number of authorised posts in the expansion scenario.

= Baseline behaviour <sec-baseline>

Before introducing injury, we hold growth at zero and keep the response routine. The conservation law permits $S=N_0-C-I$. At equilibrium $u=u_*(C)$, $I=tau_I A$ and the active crime balance reduces to

$ j_J N_0=(j_J+e)C+(j_J tau_I+r)A(C,u_*(C)). $ <eq-equilibrium>

The right-hand side grows strictly with $C$ for the stated parameters. It starts at zero and exceeds $j_J N_0$ at $C=N_0$. We solve the bracketed scalar equation with Brent’s method and substitute back into the rate equations. The root is feasible with $C^*=62.7588$, $I^*=109.2314$, $S^*=9828.0098$ and $u^*=0.52352$. Positive ongoing recruitment makes a crime-free state with ordinary residents transient. Equilibration provides a custody release stream on the day of the pulse, so the response is attributable to the extra transfer. #src(<r-brent>, 5)

The reduced Jacobian in $(C,I,u)$ has eigenvalues −0.32474, −0.08513 and −0.02035 day⁻¹, so the equilibrium is locally asymptotically stable. The slowest mode has a direct interpretation. At the default rates, voluntary exit and release to ordinary life occur at the same per-person rate, $e=r/tau_I=0.020$ day⁻¹. Adding the equations for active crime and custody gives, for $X=C+I$,

$ dot(X)=j_J(N_0-X)-e C-r I/tau_I=j_J N_0-(j_J+e)X. $ <eq-aggregate>

Thus the combined population relaxes with a time constant of $1/(j_J+e)=49.14$ days. Arrests move people between the two groups and cancel from their sum. Raising duty by 0.005 leaves $X$ at equilibrium. In this test, and in separate one-person transfers from $S$ to $C$ or $I$ to $S$, the norm of deviations scaled by the equilibrium coordinates falls by day 180. Holding the remaining inputs at their defaults, the Routh–Hurwitz conditions hold for every dispatch rate $d=1/tau_d>0$. #link(<app-stability>)[Appendix A.1] also excludes periodic orbits in this routine baseline. The global behaviour of the full switched system remains open. #src(<r-boyd>, 6)

#figure(plot("figures/baseline.svg", "Crime and patrol curves alongside the crime-duty phase projection"),
  caption: [Minimal-model response to the 1% transfer, with zero growth and routine response. Active crime peaks at the transfer and patrol peaks 6.98 days later. The $C$–$u$ trajectory is a projection of $(C,I,u)$, with custody omitted. Notebook object `figure2`.]) <fig-baseline>

After the pulse, crime declines while duty is still rising towards its target (@fig-baseline). With 100 healthy officers, patrol peaks at 60.10 on day 6.98 when actual duty catches the falling target. The peak lag measures the response to the pulse. The slower adjustment of $C+I$ follows @eq-aggregate. Different custody stocks could give the same coordinates in the projected $C$–$u$ path. Once injury depletes the healthy pool, duty alone also ceases to determine patrol.

= Injury leave and staffing <sec-leave>

== A matched comparison of injury leave

The baseline counts every serving officer as healthy. We split serving staff $n$ into healthy officers $P$ and officers on injury leave $W$, and use $P_s=u P$. Violanti et al. tracked absence spells using payroll records for 419 urban police officers and measured incidence across durations extending to 90 days or more. That distinction between injury and time off work motivates the leave compartment. We specify its mean assessment time and deployment-related injury hazard as scenario inputs. #src(<r-leave>, 7)

At duty fraction $u$, only deployed officers incur new injuries. The inflow to leave is $Z=u P(h_0+h_1u)$ and assessment occurs at rate $W/tau$. This constant per-officer assessment hazard implies exponentially distributed waiting times with mean $tau$. For fixed $u$ and $n$, with all assessed officers returning, write $k=u(h_0+h_1u)$, $w=W/n$ and $s=t/tau$. Then

$ (dif w)/(dif s) = k tau (1-w)-w, quad
  W^*(u)=n k tau/(1+k tau). $ <eq-leave>

The dimensionless product $k tau$ is the effective entry hazard times one mean assessment period. The exact solution approaches $W^*$ exponentially at rate $k+1/tau$. At the common pre-shock duty level, the associated time scale is 13.59 days, 4.53 times the dispatch time. The two injury models share $W^*(u)$ at every constant workload. The instantaneous model substitutes that value throughout the run. The dynamic model evolves the injury stock and thereby retains the history of duty. Both start from the same injury equilibrium with 2.923 people on leave. The one-off transfer initially changes crime and the target duty, while both actual duty and street patrol remain continuous.

The resulting difference in patrol changes sign over the routine response. At day 3 instantaneous leave predicts 3.440 people on leave, compared with 2.986 under dynamic leave. Injury has had limited time to accumulate, and dynamic leave gives 0.265 more officers on patrol. At day 30 the instantaneous burden has fallen to 3.187 and the dynamic stock still contains 3.284, leaving 0.060 fewer officers on patrol in the dynamic case. In @fig-leave, panel A shows people on leave and panel B shows the difference in patrol (dynamic minus instantaneous). The reversal motivates comparing the two rules within each injury representation.

#figure(plot("figures/injury-leave.svg", "Instantaneous and dynamic injury leave curves and their patrol difference"),
  caption: [Routine response at zero growth, full staffing and complete return from leave. Both trajectories start at the same injury equilibrium and receive the same 1% transfer. The marked days reproduce the notebook’s `pairedLeave` checkpoints.]) <fig-leave>

== From health to vacancies

A share $p$ of assessed officers enters the retired resident pool $V$ at rate $R=p W/tau$. The remainder return to health. A medical retirement reduces serving headcount while leaving the person in the city’s population ledger (#link(<app-flows>)[Appendix A.2]). Crawford and Disney’s study of police pensions motivates this exit from service. The 10% share and 14-day mean assessment are synthetic. #src(<r-retire>, 8)

Authorised posts $M$ can stay at 100 or grow along the same external population projection in both matched runs. Trainees reserve vacancies on admission and join the serving force on graduation. A single stage gives an exponential wait to graduation. Two stages at the same total mean reduce the chance of very early graduation for new entrants. In a six-month Western Australian academy programme, Merrick et al. recorded time-loss injuries in 264 of 1,316 recruits. Gotham uses synthetic effective waits of 15–60 days and assumes every admitted trainee eventually graduates. Applying the result to an academy would require its completion and withdrawal records. #src(<r-merrick>, 9) #src(<r-chain>, 10)

At $kappa=0.50$ officer per active person, the default criterion $Q=q=0.50$ means patrol equals weighted demand. A decline in active crime can lift $Q$ even with constant patrol. Following a period below $q$, $t_R$ starts the first complete 14-day interval at or above it. Recovery can be confirmed at $t_c=t_R+14$. A run that always meets the criterion has no recovery date. The notebook flags exposure as missing if $Q$ is undefined for part of the window.

Vacancies are $v(t)=[M(t)-n(t)]_+$, including posts reserved for trainees. The integral $A_V(t)=integral_0^t v(s) dif s$ measures accumulated vacant post-days. One post vacant for one day contributes one post-day. Since headcount rises with graduations $U$ and falls with retirements $R$, a positive gap grows at rate $dot(M)+R-U$. An expanding force can therefore gain officers and still accumulate vacancies. In @fig-staff we compare both stocks on the shocked run’s confirmation day, then compare both integrals over 180 days.

#figure(plot("figures/staffing.png", "Street recovery, matched vacancy stocks and the 180-day cumulative excess, with confirmation on day 22.34"),
  caption: [Paired runs with dynamic leave, 3% annual growth, population-linked posts, 10% retirement at assessment and an empty queue with 30-day mean training. Both allow the crisis rule. A shows the shocked run’s first 40 days, including confirmation on day 22.34 and crisis exit on day 28.19. B follows both vacancy counts for 180 days. Its inset integrates the shocked minus unshocked gap from day zero, in vacant post-days. Notebook runs `staffingShockRun` and `staffingBaseRun`.]) <fig-staff>

= Policy, workforce outcomes and numerical credibility <sec-results>

== RQ1 · Crisis-rule benefits and model deaths

The main experiment crosses three annual growth rates (0%, 1% and 3%), two injury representations and two behaviour rules. All twelve runs start from the same zero-growth, routine injury equilibrium with full staffing, receive the 1% pulse and allow complete return from leave. Police hiring is frozen. The zero-growth comparison pairs each crisis-enabled run with its routine counterpart. Because the two behavioural changes switch together, these pairs identify their combined effect.

For each injury model, the time benefit is routine minus crisis-enabled days spent below $q$ over 180 days. The death increment is crisis-enabled minus routine cumulative deaths over the same window. In the zero-growth dynamic run, the pulse takes $Q$ from 0.61616 to 0.38645. Control reaches 0.50 on day 8.284 and stays above it for 14 days, confirming recovery on day 22.284. Crisis mode remains active throughout that interval and ends on day 27.691, about 5.41 days after confirmation (@fig-policy-time, panel A).

#figure(plot("figures/policy-trajectories.svg", "Street-control time series for both rules, with a zoom of all four evaluation crossings"),
  caption: [Event timing in the zero-growth experiment. Both rules receive the same 1% day-zero transfer and there is no medical retirement or police recruitment. A compares the first 35 days under dynamic leave. The shaded interval marks crisis mode and ends at the 0.60 exit line. B magnifies the four crossings of the 0.50 evaluation line. The routine series are blue and the crisis-enabled series are orange in both panels. Plotted from `controlAt` on `runs` in the notebook.]) <fig-policy-time>

#figure(tab((1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([*Injury leave*], [*Routine low days*], [*Crisis low days*], [*Time saved (days)*], [*Deaths added (people)*]),
  [Instantaneous], [10.392], [8.425], [1.967], [2.746],
  [Dynamic], [10.211], [8.284], [1.927], [2.754]),
  caption: [Matched 180-day rule outcomes at zero growth and $q=0.50$. Routine deaths are zero in both injury models. Contrasts use unrounded values. Notebook objects `mainTable` and `policyEffectScale`.], kind: table) <tab-policy>

At the default criterion, dynamic leave gives 1.927 days saved and 2.754 additional model deaths (@tab-policy). Relative to instantaneous leave, the routine crossing moves 0.181 days earlier and the crisis-enabled crossing 0.141 days earlier (@fig-policy-time, panel B). Their unequal shifts reduce the time benefit from 1.967 days by 0.03969 days, or 57 minutes (2.02%). The rule assigns a positive fatal share to crisis contacts and zero to routine contacts. Once crisis is active, this assumption fixes the direction of the death effect. Its magnitude depends on contact rates and time in crisis. Dynamic leave adds 0.0085 model deaths to the rule’s estimated increment. We report days and deaths separately because the model assigns them no common value.

#figure(plot("figures/policy-comparison.png", "Paired policy benefits across evaluation thresholds and model deaths across growth rates"),
  caption: [Policy effects. In A and C, solid blue denotes dynamic leave and dashed orange denotes instantaneous leave, as in @fig-leave. A shows time saved and B gives the instantaneous minus dynamic difference in minutes on four fixed zero-growth trajectories. C shows crisis-minus-routine deaths across three growth rates on a magnified vertical scale. Notebook tables `policyLineTable` and `policyGrowthTable`.]) <fig-policy>

With $q=0.52$ the instantaneous and dynamic benefits are 3.168 and 3.146 days, giving a +33 minute correction. At $q=0.55$ they are 6.481 and 6.520 days, giving −56 minutes. Each threshold is applied to the same four zero-growth trajectories (@fig-policy, panels A and B), leaving the switching histories fixed. At $q=0.55$ the criterion requires patrol to reach about 1.22 times weighted demand, so a longer part of each recovery counts as low control. The rule saves time at every evaluated line, while the correction for including injury history can favour either representation. Across 0–3% annual growth the dynamic death increment rises only from 2.754 to 2.758 people at the displayed precision (@fig-policy, panel C).

== RQ2 · Matched vacancies and the training pipeline

RQ1 kept all posts filled to isolate injury leave. For RQ2 authorised posts grow along the common 3% annual population projection, and 10% of assessed officers retire. Both matched runs start with 100 filled posts, some officers on leave and an empty training queue. After the 1% pulse, the first sustained crossing occurs on day 8.34 with 0.24 posts vacant. By confirmation on day 22.34 there are 0.571 vacancies. Without the extra pulse, recruitment into crime continues and street control stays above criterion throughout. This control run has no recovery date of its own. On the shocked group’s confirmation day it has 0.536 vacancies, giving a same-day excess of 0.035 posts (@fig-staff).

By the confirmation day, the shock has added 0.304 vacant post-days. Over 180 days the two runs accumulate 163.62 and 159.66 vacant post-days, so the shock accounts for 3.96 extra post-days, or 2.4% of the shocked run’s total. The post-confirmation period occupies 87.6% of the observation window and accounts for 92.3% of that extra burden (@fig-staff, inset). Mean excess vacancies are 0.0136 posts before confirmation and 0.0232 afterwards. By day 180 the current excess has fallen to 0.004 posts. The paired difference includes any change in crisis activation induced by the pulse.

#figure(tab((1.35fr, 1fr, 1fr, 1fr, 1.1fr),
  table.header([*Recruitment policy*], [*Posts at day 180*], [*Serving at day 180*], [*Graduates (people)*], [*Vacant post-days*]),
  [Frozen], [100.00], [96.18], [0.00], [350.57],
  [Fill original posts], [100.00], [99.23], [3.08], [118.43],
  [Expand with population], [101.47], [100.39], [4.26], [163.62]),
  caption: [Personnel policies after the 1% transfer with 3% annual growth and a 30-day mean training delay. Vacancies are measured against each policy’s own authorised establishment. Notebook object `staffingPolicyTable`.], kind: table) <tab-staff>

Freezing hiring, filling the original posts and expanding the establishment all receive the same pulse, growth and retirement assumptions (@tab-staff). On day 22.34 frozen hiring has fewer vacant posts than expansion (0.506 versus 0.571). Expansion begins creating posts while the first recruits are still training. Under frozen hiring, retirements accumulate without replacement. The frozen group overtakes expansion in *current* vacancies on day 32.23 and in *accumulated* vacant post-days on day 49.28 (@fig-hiring). The delay between crossings is the time it takes the later shortfalls to outweigh expansion’s earlier ones.

#figure(hiring-trajectories,
  caption: [Hiring policies under the same shock and 30-day mean training time. A measures the current gap to each policy’s authorised posts. B accumulates that gap over time. Markers locate the positive-time crossings of the frozen and expanding policies. All three start fully staffed. Notebook objects `runs`, `vacantAt` and the `vacancyDays` series.]) <fig-hiring>

By day 180, filling the original 100 posts yields 99.23 serving officers. Expansion yields 100.39 serving officers against 101.47 authorised posts, with 4.26 graduates and 3.87 retirements. The last column of @tab-staff measures how well each policy fills the posts it authorises. To compare staffing against one planning target, apply the expanding establishment $M_g(t)=100(1.03)^(t/365)$ to all three headcounts. The fixed-establishment runs never exceed 100 serving officers, so each gains $integral_0^180 (M_g(t)-100) dif t=131.83$ post-days of shortfall under this benchmark. The common-target shortfalls are 482.40, 250.26 and 163.62 post-days for frozen hiring, filling original posts and expansion, respectively. Filling original posts performs best against its own commitments, while expansion comes closest to the shared planning target. A cost comparison would require staffing and training expenditure.

#figure(plot("figures/training-trajectories.svg", "Early graduation and whole-window vacant post-days for three training means"),
  caption: [Training under one population-linked establishment, full initial staffing and an empty single-stage queue. A marks day 8 and B gives cumulative vacant post-days. Lengthening mean training from 15 to 60 days adds 137.12 vacant post-days over 180 days and 6.16 minutes below the street-control threshold. Notebook objects `trainingRuns` and `staffTiming`.]) <fig-training>

The comparison across hiring policies changes the target itself. We next hold the expanding target path fixed and vary the training mean. Even at the 15-day mean, the model has produced only 0.016 graduates by day 8 (@fig-training, A). Consequently, lengthening the mean to 60 days adds just 6.16 minutes below the street-control threshold, yet raises cumulative vacancies from 106.50 to 243.62 post-days (@tab-time). The #link(notebook-url)[training selector] in notebook §4 shows the early patrol curves nearly coinciding before serving headcounts separate. At an equal 30-day mean, two training stages add 6.46 vacant post-days with the shock and 6.41 without it. Much of this change is common to both runs, leaving a change of only 0.049 post-days in the effect attributed to the shock (@tab-shape).

To see how the initial queue affects early graduations, both initial queue conditions in the two-stage comparison start with one vacancy and 99 serving officers on the same expansion path. Extending mean training from 15 to 60 days adds 57 minutes below threshold with an empty queue and 227 minutes with one trainee already in stage two (@fig-pipeline and @tab-pipeline). The corresponding increases in vacant post-days are 200.11 and 178.66. The late trainee already reserves the vacant post. The two starting queues differ in both occupancy and stage. The result applies to a change that also alters the remaining wait of existing trainees.


== Sensitivity and numerical credibility

At a transfer of 0.5%, crisis never activates. Raising the transfer from 1% to 2% reverses the time correction to −0.0213 days (−31 minutes). At a fixed 1% transfer we sample routine recruitment and mean assessment time independently and uniformly between 80% and 120% of their defaults. Each draw supplies a common equilibrium for four runs. Two independent batches of 64 give 512 trajectories. All quartets are valid, and every dynamic crisis-enabled run enters crisis. The time benefit is larger with instantaneous leave in all 128 draws, and the difference tends to grow with mean assessment time (within-batch Pearson correlations 0.84 and 0.77). At fixed duty, increasing $tau$ raises both the equilibrium leave fraction $k tau/(1+k tau)$ and the adjustment time $tau/(1+k tau)$. The correlations therefore include both changes. Holding $k tau$ fixed across assessment times would isolate adjustment speed at a given duty level. Death corrections span zero even between the 10th and 90th percentiles in each batch (@fig-sensitivity and @tab-sensitivity). These are associations within the sampled ranges. #src(<r-saltelli>, 11)

#figure(plot("figures/sensitivity-distributions.svg", "Shock-size scenarios and empirical cumulative distributions for the time and death corrections"),
  caption: [Sensitivity at $q=0.50$. A varies the initial transfer with other inputs fixed. B and C show empirical cumulative distributions at a fixed 1% transfer. Each seed supplies 64 matched draws. At any correction on the horizontal axis, the height gives the share of draws at or below that value. Time is instantaneous minus dynamic benefit. Deaths are dynamic minus instantaneous crisis-attributed deaths. Notebook objects `shockCases`, `sampleA` and `sampleB`.]) <fig-sensitivity>

In the zero-growth dynamic crisis run, the start of sustained recovery stays at day 8.284 across 90-, 180- and 365-day observation horizons. Requiring 7, 14 or 28 consecutive days above the line changes when recovery can be confirmed.

Wolfram `NDSolveValue` integrates the system and `WhenEvent` locates the switches and default evaluation crossings. A finer Brent root search on the four saved zero-growth trajectories changes each low-control duration by less than $10^(-6)$ days at $q=0.50, 0.52, 0.55$. The corresponding change in the four-term contrast is bounded by 0.35 seconds across the two search meshes. We also repeated all four default RQ1 integrations with the maximum step halved from 0.5 to 0.25 days and both `AccuracyGoal` and `PrecisionGoal` raised from 9 to 10. At $q=0.50$ the event-based time correction was 57.14758 and 57.14765 minutes, a change of about 0.0044 seconds. The death correction changed by about $1.15 times 10^(-9)$ people. For RQ2 the same refinement gives 3.95685848 additional vacant post-days against 3.95685852 originally. Independent quadrature checks the vacancy integrals. Both hiring-policy crossing times agree to 0.01 days under refinement. #src(<r-wolfram>, 12)

The fixed-duty leave solution provides an independent accuracy and stability test for a six-stage Fehlberg 4(5) pair. Tightening absolute tolerance from $10^(-5)$ to $10^(-8)$ people reduces the maximum global error at the accepted mesh points from $2.76 times 10^(-6)$ to $3.62 times 10^(-9)$ people. Right-hand-side evaluations increase from 102 to 354. The largest perturbation amplification factor is below one in each run, confirming contraction for this scalar decay problem at the accepted steps. #src(<r-fehlberg>, 13)

#pagebreak(weak: true)
= Conclusions and limits <sec-conclusion>

Under the 1% shock, the combined crisis rule saves low-control time at each tested evaluation threshold and increases model deaths. Injury history changes the size of both effects. At the default threshold the estimated time benefit falls by 2.02% and the death increment rises by 0.0085 at zero growth. Changing the evaluation line or the shock size can reverse which injury model gives the larger time saving. The death correction also takes both signs across the sampled inputs.

A department can confirm 14 days of adequate patrol coverage while replacements are still in training. In the expanding-force scenario, only 0.035 of the 0.571 vacancies at confirmation are attributable to the shock. Frozen hiring has fewer vacancies than expansion on that day, yet records the largest cumulative shortfall by day 180. A staffing assessment therefore needs the current vacancy count, the accumulated vacant post-days and the establishment used for both. Training delays matter for that accumulated burden even when few officers graduate during street recovery. With the same initial staffing shortfall, early recovery was more sensitive to training time with one trainee already in stage two than with an empty queue.

The model uses citywide continuous stocks and synthetic rates. Dated injury spells, including ongoing cases and exits to retirement, could distinguish the leave models. Rates fitted in an earlier period could predict held-out leave counts at similar current duty but different recent workloads. If recruitment flows and civilian exposure are observed, routine-period data can estimate the baseline rate because the routine multiplier equals one. In a regime with an unknown multiplier, the same observations identify only its product with the baseline rate if that rate is also unknown. Testing the combined rule would also require comparable regimes with observations of street control and deaths. For staffing, authorised posts, serving headcount, initial queue stage, admissions, first deployments and withdrawals would support a similar test against later graduations and vacant post-days.

#heading(numbering: none)[Code availability]

The #link(notebook-url)[Wolfram notebook] contains the simulations and scenario registry. #link(<app-replay>)[Appendix A.4] gives the replay instructions and identifies the series used for the paired integrals and hiring-policy crossings.

#pagebreak(weak: true)
#set text(size: 10pt)
#set par(leading: 0.54em, spacing: 0.65em)
#heading(numbering: none)[Appendix A · Stability and workforce checks]

#heading(level: 2, numbering: none)[A.1 Stability for positive dispatch times] <app-stability>

Write $c=A_C$, $b=A_u$ and $m=u_*'(C^*)$ at the minimal equilibrium, and let $x=j_J+e+c$, $y=(1-r)/tau_I-j_J$, $z=1/tau_I$. Here the arrest slopes are partial derivatives of $A(C,u)$ at fixed $u$ and $C$, respectively. The reduced Jacobian and its characteristic polynomial are

$ cal(J) = mat(-x, y, -b; c, -z, b; d m, 0, -d), quad
  det(lambda bb(I)_3-cal(J))=(lambda+d)[(lambda+x)(lambda+z)-y c]+b m d(lambda+z-y). $

Set $A_1=x+z$, $A_2=x z-y c$, $H=b m$ and $Z=z-y$. Then $A_2=(j_J+e)z+c Z>0$ and $Z=r z+j_J>0$. The cubic coefficients are

$ a_1=A_1+d, quad a_2=A_2+d(A_1+H), quad a_3=d(A_2+H Z). $

The Routh–Hurwitz margin is $a_1 a_2-a_3=A_1 A_2+d[A_1^2+H(A_1-Z)]+d^2(A_1+H)$. Since $A_1-Z=x+y=e+c+(1-r)z>0$, all four conditions are strict for $d>0$. This is the sign test in `dispatchCertificate`.

At the default equality $e=r/tau_I$, @eq-aggregate implies that a periodic solution would have to remain in the plane $X=X^*$, since every other value of $X$ moves monotonically towards equilibrium. In that plane, with $I=X^*-C$, the feasible $(C,u)$ rectangle has $0<=C<=X^*$ and $u_0<=u<=u_1$. The planar divergence is $-e-(1-r)/tau_I-A_C(C,u)-d$, strictly negative throughout the rectangle because the arrest rate increases with $C$ at fixed $u$. Bendixson’s criterion therefore excludes non-constant periodic orbits in the default, zero-growth, fully healthy routine model for all $d>0$. #src(<r-bendixson>, 14)

#heading(level: 2, numbering: none)[A.2 Full workforce ledger] <app-flows>

With annual growth $g_y$, set $gamma=ln(1+g_y)/365$, $N_("ref")=N_0 exp(gamma t)$ and $G=gamma N_("ref")$. Set $M=n_0 N_("ref")/N_0$ when expanding and $M=n_0$ otherwise. At each time the behavioural pair $(m_b,f_b)$ is $(1,0)$ or $(0.70,0.05)$. Use $J=j_J m_b S$, $A=a P_s C+(1-f_b)B(C)$ and $F=f_b B(C)$. Training admissions are $H=min(c_max, alpha S, [M-n-T]_+/tau_("fill"))$ when allowed and zero when frozen. The default graduation flow is $U=T/tau_("train")$. With a second-stage stock $T_2$, use $a_2=2/tau_("train")$, $U=a_2 T_2$ and $dot(T_2)=a_2(T-2T_2)$. Then the two stages contribute equally to the mean waiting time.

$ dot(S)=G-J+E+r I/tau_I-H, quad dot(C)=J-E-A-F+(1-r)I/tau_I, $
$ dot(I)=A-I/tau_I, quad dot(D)=F, quad
  dot(W)=Z-W/tau, quad dot(n)=U-R, $
$ dot(T)=H-U, quad dot(V)=R. $

Together with @eq-duty, these equations advance the dynamic model. Summing the equations for $S,C,I,D,n,T,V$ gives $G$. Since $W$ is part of $n$ and $T_2$ is part of $T$, each person enters the population ledger once. Thus $S+C+I+D+n+T+V=N_("ref")+n_0$. In the one-vacancy experiment, one initially healthy officer is reassigned to $S$ for the empty-queue start or to the second training stage for the late-trainee start. This preserves the population total in both cases. Holding the absolute pulse fixed also keeps the difference in $S$ from changing the shock size.

#heading(level: 2, numbering: none)[A.3 Training and sensitivity results]

#figure(tab((1fr, 1.15fr, 1fr, 1fr, 1.1fr),
  table.header([*Extra transfer*], [*Training law*], [*Day 8 graduates*], [*Day 180 graduates*], [*Vacant post-days*]),
  [None], [Exponential], [0.00845], [4.1503], [159.6604],
  [None], [Erlang-2], [0.00205], [4.1460], [166.0744],
  [1%], [Exponential], [0.00854], [4.2566], [163.6173],
  [1%], [Erlang-2], [0.00206], [4.2532], [170.0800]),
  caption: [Equal 30-day mean waits and the same admission rule under the expansion target. All runs start full with no trainees. Within-law shock effects are 3.9569 and 4.0057 post-days, respectively. Notebook objects `trainingShapeTable` and `trainingShapePairedDeltas`.], kind: table, numbering: _ => [A1]) <tab-shape>

#figure(tab((0.9fr, 0.85fr, 0.9fr, 1.05fr, 1.05fr, 1.1fr),
  table.header([*Late trainees at start*], [*Mean wait (days)*], [*Extra transfer*], [*Day 8 graduates*], [*Low control (days)*], [*Vacant post-days*]),
  [0], [15], [None], [0.10452], [0.0000], [127.63],
  [0], [15], [1% pulse], [0.10457], [8.6852], [130.03],
  [0], [60], [None], [0.00964], [0.0000], [323.43],
  [0], [60], [1% pulse], [0.00964], [8.7249], [330.14],
  [1], [15], [None], [0.66252], [0.0000], [113.19],
  [1], [15], [1% pulse], [0.66258], [8.4806], [115.60],
  [1], [60], [None], [0.23464], [0.0000], [287.49],
  [1], [60], [1% pulse], [0.23464], [8.6382], [294.27]),
  caption: [Two-stage runs start with 99 serving officers. Authorised posts grow from 100 initially to 101.47 on day 180. Both shocked starts transfer 98.2801 people (1% of the full-staffing civilian reference). The initial vacancy is open with an empty queue and reserved with one stage-two trainee. Contrasts use unrounded `pipelineTable` and `pipelineEffects` outputs.], kind: table, numbering: _ => [A2]) <tab-pipeline>

#figure(plot("figures/pipeline-trajectories.svg", "Early graduates and the first upward crossing of Q = 0.50 for each initial queue and training time"),
  caption: [Day 8 graduations (A) and first return to $Q=0.50$ (B) in the four shocked runs of @tab-pipeline. Extending training from 15 to 60 days delays the crossing by 57 minutes with an empty queue (dashed) and 227 minutes with a late trainee (solid). Notebook object `pipelineDefault`.], numbering: _ => [A1]) <fig-pipeline>

#figure(tab((1fr, 1fr, 1fr, 1fr, 1fr),
  table.header([*Training mean (days)*], [*Graduates by day 8*], [*Graduates by day 180*], [*Low control (days)*], [*Vacant post-days*]),
  [15], [0.01600], [4.701], [8.3410], [106.50],
  [30], [0.00854], [4.257], [8.3437], [163.62],
  [60], [0.00442], [3.463], [8.3452], [243.62]),
  caption: [Single-stage expansion runs, initially fully staffed with an empty queue. Graduates are cumulative people. Time contrasts use unrounded `staffTiming` durations.], kind: table, numbering: _ => [A3]) <tab-time>

#figure(tab((1.2fr, 1.0fr, 1.6fr, 1.65fr),
  table.header([*Sample*], [*Valid quartets*], [*Time correction (days)*], [*Death correction (people)*]),
  [731, nested], [32/32], [0.0248 / 0.0361 / 0.0452], [−0.0023 / 0.0053 / 0.0222],
  [731, full], [64/64], [0.0238 / 0.0356 / 0.0487], [−0.0020 / 0.0044 / 0.0218],
  [2026, full], [64/64], [0.0166 / 0.0361 / 0.0455], [−0.0008 / 0.0074 / 0.0244]),
  caption: [Matched draws, 10th / 50th / 90th percentiles. Time is instantaneous minus dynamic benefit. Deaths are dynamic minus instantaneous death increments. Notebook object `sensitivityTable`.], kind: table, numbering: _ => [A4]) <tab-sensitivity>

#heading(level: 2, numbering: none)[A.4 Computational reproduction] <app-replay>

Open #link(notebook-url)[`Gotham.nb`] from the computational revision #raw(computational-revision.slice(0, 7)) with its companion documents and `figures/` directory. Evaluate the notebook in a fresh Wolfram 15.0.1 kernel (Windows 64-bit). The replay passes 71 model checks, six document checks and five checks on the reported calculations.

For @fig-staff, subtract `run["series"]["vacancyDays"][t]` for `staffingBaseRun` from the same series for `staffingShockRun`. The excess is 0, 0.30397 and 3.95686 vacant post-days at day zero, confirmation and day 180. Notebook §4 defines `exportStaffingReportFigure[path]` using `figures/render_staffing.wl`. Set the output path to `figures/staffing.png` under the notebook directory. `staffingPolicyCrossings` reproduces the two crossing times marked in @fig-hiring. `commonStaffingTargets` gives the common-target comparison and `policyRefinementContrast` reproduces the four-run accuracy check.

#pagebreak(weak: true)
#set text(size: 11pt)
#heading(numbering: none)[References]

#let entry(num, body) = block(breakable: false, spacing: 7pt)[
  #set text(size: 10.4pt)
  #set par(leading: 0.58em, justify: false)
  #show link: set text(fill: accent)
  #grid(
    columns: (23pt, 1fr),
    column-gutter: 5pt,
    text(font: "Arial", size: 9.2pt, weight: "bold", fill: muted)[\[#num\]],
    body,
  )
  #v(2.5pt)
]
#entry(1)[Brubaker, E., Rucka, G. and Lark, M. _Gotham Central, Book One. In the Line of Duty_. DC Comics. #link("https://www.dc.com/graphic-novels/gotham-central-2003/gotham-central-book-one-in-the-line-of-duty")[Publisher’s description.]] <r-dc>
#entry(2)[City of New York (2023). _Mayor’s Management Report_. #link("https://www.nyc.gov/assets/operations/downloads/pdf/mmr2023/nypd.pdf#page=8")[NYPD resource indicators, p. 62] and #link("https://www.nyc.gov/assets/operations/downloads/pdf/mmr2023/paid_absence_rates.pdf")[Annual Paid Absence Rates, pp. 447–448].] <r-nyc>
#entry(3)[Kwofie, T., Dogbatsey, M. and Moore, S. E. (2023). Curtailing crime dynamics: A mathematical approach. _Frontiers in Applied Mathematics and Statistics_, 8, 1086745. #link("https://doi.org/10.3389/fams.2022.1086745")[doi:10.3389/fams.2022.1086745].] <r-crime>
#entry(4)[Holling, C. S. (1959). Some characteristics of simple types of predation and parasitism. _The Canadian Entomologist_, 91(7), 385–398. #link("https://doi.org/10.4039/Ent91385-7")[doi:10.4039/Ent91385-7].] <r-holling>
#entry(5)[Brent, R. P. (1971). An algorithm with guaranteed convergence for finding a zero of a function. _The Computer Journal_, 14(4), 422–425. #link("https://maths-people.anu.edu.au/~brent/pub/pub005.html")[Author’s copy.]] <r-brent>
#entry(6)[Boyd, S. _EE102 Lecture 13. Dynamic analysis of feedback_. Stanford University, slide 13–26. #link("https://web.stanford.edu/~boyd/ee102/ctrl-dyn.pdf#page=26")[Three-term stability test.]] <r-boyd>
#entry(7)[Violanti, J. M. et al. (2013). Shift work and long-term injury among police officers. _Scandinavian Journal of Work, Environment & Health_, 39(4), 361–368. #link("https://doi.org/10.5271/sjweh.3342")[doi:10.5271/sjweh.3342].] <r-leave>
#entry(8)[Crawford, R. and Disney, R. (2014). Reform of police pensions in England and Wales. _Journal of Public Economics_, 116, 62–72. #link("https://doi.org/10.1016/j.jpubeco.2013.05.006")[doi:10.1016/j.jpubeco.2013.05.006].] <r-retire>
#entry(9)[Merrick, N. et al. (2023). Injury profiles of police recruits undergoing basic physical training: a prospective cohort study. _Journal of Occupational Rehabilitation_, 33, 170–178. #link("https://doi.org/10.1007/s10926-022-10059-2")[doi:10.1007/s10926-022-10059-2].] <r-merrick>
#entry(10)[Hurtado, P. J. and Kirosingh, A. S. (2019). Generalizations of the ‘linear chain trick’: incorporating more flexible dwell time distributions into mean field ODE models. _Journal of Mathematical Biology_, 79, 1831–1883. #link("https://doi.org/10.1007/s00285-019-01412-w")[doi:10.1007/s00285-019-01412-w].] <r-chain>
#entry(11)[Saltelli, A. and Annoni, P. (2010). How to avoid a perfunctory sensitivity analysis. _Environmental Modelling & Software_, 25(12), 1508–1517. #link("https://doi.org/10.1016/j.envsoft.2010.04.012")[doi:10.1016/j.envsoft.2010.04.012].] <r-saltelli>
#entry(12)[Wolfram Research. Wolfram Language documentation. #link("https://reference.wolfram.com/language/ref/NDSolveValue.html")[NDSolveValue] and #link("https://reference.wolfram.com/language/ref/WhenEvent.html")[WhenEvent].] <r-wolfram>
#entry(13)[Fehlberg, E. (1969). _Low-order classical Runge–Kutta formulas with stepsize control and their application to some heat transfer problems_. NASA Technical Report R-315, Table III. #link("https://ntrs.nasa.gov/citations/19690021375")[NASA Technical Reports Server.]] <r-fehlberg>
#entry(14)[MIT OpenCourseWare (2010). _18.03 Differential Equations, Notes and Exercises, Chapter LC_. #link("https://ocw.mit.edu/courses/18-03-differential-equations-spring-2010/710fc2d94f7168bf0c568a3675679aaa_MIT18_03S10_lc.pdf#page=3")[Bendixson’s criterion.]] <r-bendixson>
