BeginPackage["GothamStaffingGraphics`"];

staffingReportFigure::usage =
  "staffingReportFigure[shockRun, baseRun, confirmationDay, vacantAt, controlAt] " <>
  "draws the report's matched staffing comparison. The inset subtracts the two cumulative vacancy-day series.";

Begin["`Private`"];

staffingReportFigure[shock_Association, base_Association, confirmed_?NumericQ, vacantAt_, controlAt_] :=
 Module[{horizon = shock["end"], parameters = shock["parameters"],
   blue = RGBColor["#165B80"], orange = RGBColor["#A34B13"],
   purple = RGBColor["#594A76"], ink = RGBColor["#243448"], muted = RGBColor["#526475"],
   grid = RGBColor["#DCE4E8"], shade = RGBColor["#EAF3F5"],
   start, exit, criterion, days, earlyDays, control, vacancies, accumulated,
   atConfirmation, earlyEnd, qMin, qMax, vMax, aMax, ticks, band, fmt, txt,
   common, upper, lower, inset, insetPoint},

  start = confirmed - parameters["recoveryDays"];
  exit = FirstCase[shock["events"], {t_, "exit", ___} :> t, Missing["NoExit"]];
  criterion = parameters["evaluation"];
  earlyEnd = Min[horizon, 10 Ceiling[1.3 Max[confirmed, If[NumberQ[exit], exit, confirmed]]/10]];
  days = Union[N[Subdivide[0, horizon, Ceiling[4 horizon]]], N[{start, confirmed}],
    If[NumberQ[exit], {N[exit]}, {}]];
  earlyDays = Union[Select[days, # <= earlyEnd &], {N[earlyEnd]}];
  control = {#, controlAt[shock, #]} & /@ earlyDays;
  vacancies = Table[{#, vacantAt[r, #]} & /@ days, {r, {shock, base}}];
  accumulated[t_?NumericQ] := shock["series"]["vacancyDays"][t] - base["series"]["vacancyDays"][t];
  atConfirmation = {vacantAt[shock, confirmed], vacantAt[base, confirmed]};
  qMin = .05 Floor[Min[control[[All, 2]]]/.05];
  qMax = .05 Ceiling[(Max[control[[All, 2]]] + .01)/.05];
  vMax = .2 Ceiling[(Max[vacancies[[All, All, 2]]] + .03)/.2];
  aMax = Ceiling[Max[accumulated /@ days]];
  ticks = FindDivisions[{0, horizon}, 6];

  fmt[n_, decimals_] := ToString[NumberForm[N[n], {8, decimals}, NumberPadding -> {"", "0"}]];
  txt[t_, size_, color_:Automatic] := Style[t, FontSize -> size, FontFamily -> "Arial",
    FontColor -> If[color === Automatic, ink, color]];
  band[lo_, hi_] := {shade, Rectangle[{start, lo}, {confirmed, hi}]};
  common = {Frame -> {{True, False}, {True, False}}, Axes -> False,
    FrameStyle -> Directive[muted, AbsoluteThickness[.65]], FrameTicksStyle -> Directive[muted, FontFamily -> "Arial", 9],
    LabelStyle -> Directive[ink, FontFamily -> "Arial", 10], GridLinesStyle -> Directive[grid, Thin],
    PlotRangePadding -> None, Background -> White, ImagePadding -> {{54, 13}, {39, 22}},
    ImageSize -> 530, AspectRatio -> .29};

  upper = ListLinePlot[control, Evaluate[Sequence @@ common],
    PlotRange -> {{0, earlyEnd}, {qMin, qMax}},
    PlotStyle -> Directive[blue, AbsoluteThickness[2.2]], GridLines -> {None, {criterion}},
    FrameLabel -> {txt["Day after transfer", 10], txt["Street control, Q", 10]},
    FrameTicks -> {{Automatic, None}, {FindDivisions[{0, earlyEnd}, 5], None}},
    PlotLabel -> txt[Style["A   Street recovery and crisis exit", Bold], 12],
    Prolog -> band[qMin, qMax],
    Epilog -> {
      {muted, Dashed, AbsoluteThickness[.8], Line[{{0, criterion}, {earlyEnd, criterion}}]},
      Text[txt["Criterion " <> fmt[criterion, 2], 9, muted], Offset[{-3,-8},{earlyEnd, criterion}], {1,0}],
      {blue, AbsolutePointSize[4.8], Point[{#, controlAt[shock,#]} & /@ {start, confirmed}]},
      Text[txt[Row[{"Confirmation window: days ", fmt[start,2], "\[Dash]", fmt[confirmed,2]}], 10],
        {(start + confirmed)/2, qMin + .17 (qMax - qMin)}],
      If[NumberQ[exit],
        {blue, AbsolutePointSize[4.8], Point[{exit, controlAt[shock,exit]}],
         Text[txt["Crisis exit, day " <> fmt[exit,2], 9, muted],
           Offset[{6,-10},{exit, controlAt[shock,exit]}], {-1,0}]}, {}]
    }];

  (* Map the inset axes into panel B so inset and main-panel text use the same print scale. *)
  insetPoint[t_, a_] := {.55 horizon + .42 t, vMax (.16 + .39 a/aMax)};
  inset = {
    Text[txt["Cumulative excess vacant post-days",10], Offset[{0,13}, insetPoint[horizon/2,aMax]]],
    {grid, Thin, Table[Line[{insetPoint[0,a],insetPoint[horizon,a]}], {a,{aMax/2,aMax}}]},
    {muted, Thin, Line[{insetPoint[0,aMax],insetPoint[0,0],insetPoint[horizon,0]}]},
    Table[Text[txt[ToString[a],8,muted],Offset[{-5,0},insetPoint[0,a]],{1,0}],{a,{0,aMax/2,aMax}}],
    Table[Text[txt[ToString[t],8,muted],Offset[{0,-8},insetPoint[t,0]]],{t,{0,horizon/2,horizon}}],
    {purple, AbsoluteThickness[1.5], Line[insetPoint[#,accumulated[#]] & /@ days],
     AbsolutePointSize[3.5],Point[insetPoint[#,accumulated[#]] & /@ {0,confirmed,horizon}]},
    Text[txt[fmt[accumulated[confirmed],3],9,purple],Offset[{0,8},insetPoint[confirmed,accumulated[confirmed]]]],
    Text[txt[fmt[accumulated[horizon],3],9,purple],Offset[{-1,-9},insetPoint[horizon,accumulated[horizon]]],{1,0}]
  };

  lower = ListLinePlot[vacancies, Evaluate[Sequence @@ common],
    PlotRange -> {{0,horizon},{0,vMax}}, FrameTicks -> {{Automatic,None},{ticks,None}},
    FrameLabel -> {txt["Day after transfer",10],txt["Vacant posts",10]},
    PlotStyle -> {Directive[blue,AbsoluteThickness[2.2]],Directive[orange,Dashed,AbsoluteThickness[1.7]]},
    PlotLabel -> txt[Style["B   Vacant posts in the two matched runs", Bold],12],
    Prolog -> band[0,vMax],
    Epilog -> {
      {blue,AbsolutePointSize[4.8],Point[{confirmed,First[atConfirmation]}]},
      {orange,AbsolutePointSize[4.8],Point[{confirmed,Last[atConfirmation]}]},
      Text[txt["At confirmation",10], Scaled[{.028,.94}], {-1,0}],
      Text[txt["With transfer   " <> fmt[First[atConfirmation],3],10,blue],Scaled[{.028,.85}],{-1,0}],
      Text[txt["Zero transfer   " <> fmt[Last[atConfirmation],3],10,orange],Scaled[{.028,.76}],{-1,0}],
      inset
    }];
  GraphicsColumn[{upper,lower},Spacings -> 0,ImageSize -> 530,Background -> White]
];

End[];
EndPackage[];
