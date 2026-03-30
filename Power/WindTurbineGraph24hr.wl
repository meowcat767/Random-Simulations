(* ::Package:: *)

(*constants*)
rho = 1.225; (*air density*)
radius = 1.5; (*meters*)
Cp = 0.35; (*efficiency*)
generatorEfficiency = 0.9;

(*rotor area*)
A = Pi radius^2;

(*wind speed function (m/s) varying over time*)
v[t_] := 8 + 2 Sin[t/3]

(*mechanical power over wind*)
Pwind[t_] := 0.5 rho A v[t]^3 Cp 

(*electrical output after generator losses*)
Pelectric[t_] := generatorEfficiency Pwind[t]

(*simulate 24 hours*)
energyWh = NIntegrate[Pelectric[t], {t, 0, 24}]
energykWh = energyWh/1000

Plot[Pelectric[t], {t, 0, 24},
	AxesLabel->{"Hours", "Watts"},
	PlotLabel->"Wind Turbine Power Output"
]



