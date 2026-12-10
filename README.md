# Gotham Simulation

Can street control recover while police posts are still vacant? This Wolfram Mathematica project follows a fictional city for 180 days after 1% of its ordinary residents enter active crime on day zero. The model tracks street activity, patrol deployment, injury leave, recruitment and training.

[Open the Mathematica notebook](./Gotham.nb) · [Read the research plan (English)](./GOTHAM_PROJECT_PLAN.md)

Injury leave reduces the healthy pool while the officer retains a post. Medical retirement creates a vacancy, and a trainee can reserve that vacancy weeks before becoming available for deployment.

## What the simulations compare

- **Time on injury leave.** The model compares routine behaviour with a crisis response under two representations of injury leave. At zero population growth and a control threshold of 0.50, accounting for the time officers spend recovering reduces the estimated benefit of the crisis response by 57 minutes over 180 days.
- **Time to fill a post.** The staffing experiment compares a shocked city with a matched city that receives no shock. With 3% annual growth and population-linked staffing, the shocked city completes 14 consecutive days at or above the control threshold on day 22.34. It still has 0.571 vacant posts at that point. The matched comparison attributes 0.035 of those posts to the shock. Fractional counts arise because the model treats population stocks as continuous.

## Run the notebook

1. Clone or download this repository and keep its directory structure. The notebook uses the [research plan](./GOTHAM_PROJECT_PLAN.md) and the [Wolfram plotting code](./figures/render_staffing.wl).
2. Open `Gotham.nb` in Wolfram Mathematica. The project was developed with version 15.0.1 on Windows. Start a fresh kernel and choose **Evaluation → Evaluate Notebook**.
3. Read sections 1–3 for the equations, equilibrium and baseline trajectory. Section 4 runs the paired experiments, section 5 examines sensitivity and numerical accuracy, and section 6 brings the results and verification checks together.

To save the staffing comparison after evaluation, run this cell. The two main panels show street control and vacant posts. The inset shows the additional vacant post-days accumulated after the shock relative to the matched city.

```wl
exportStaffingReportFigure[FileNameJoin[{NotebookDirectory[], "figures", "staffing.png"}]]
```

## Contributors (2)

<a href="https://github.com/WkGrrk"><img src="https://avatars.githubusercontent.com/u/116031600?s=64" width="32" height="32" align="middle" alt=""> <strong>WkGrrk</strong></a>

<a href="https://github.com/FrankLiu20233"><img src="https://avatars.githubusercontent.com/u/147918108?s=64" width="32" height="32" align="middle" alt=""> <strong>FrankLiu20233</strong></a>
