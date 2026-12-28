(* dense-qcd-masters 0.1 (28 December 2026): exact forms of quantities that arXiv:2612.27160 gives numerically.
   Normalizations as in the paper (mu = 1). Equation numbers refer to arXiv:2612.27160v1.
   c0 = a[1] Nf + a[2] CF^2/Nf + a[3] CA CF/Nf + a[4] CA^2/Nf + a[5] CF + a[6] CA, Eq. (6.1). *)
(* c_0 at N_c = N_f = 3, Eq. (6.2) *)
c0 = -32437/648 + 362/27*Log[2] + 137/9*Log[2]^2 - 16/9*Log[2]^3 + 201/64*Pi^2 + 305/324*Pi^2*Log[2] - 29179/864*Zeta[3] - 3/80*Pi^4;
(* coefficient of N_f in c_0, Eq. (6.1) *)
a[1] = -83/162 + 145/54*Log[2] - 4/9*Log[2]^2 - 157/576*Pi^2 + 5/6*Pi^2*Log[2] - 55/16*Zeta[3];
(* coefficient of C_F^2/N_f in c_0, Eq. (6.1) *)
a[2] = -153/32 + 28/3*Log[2] - 1/6*Pi^2 - 1/3*Pi^2*Log[2] - 11/4*Zeta[3];
(* coefficient of C_A C_F/N_f in c_0, Eq. (6.1) *)
a[3] = 4673/288 + 4/9*Log[2] - 5/12*Pi^2 + 1/3*Pi^2*Log[2] + 5/12*Zeta[3];
(* coefficient of C_A^2/N_f in c_0, Eq. (6.1) *)
a[4] = -27823/1296 - 23/9*Log[2] + 1/4*Pi^2 - 1/12*Pi^2*Log[2] + 41/16*Zeta[3];
(* coefficient of C_F in c_0, Eq. (6.1) *)
a[5] = 6581/864 - 82/27*Log[2] + 32/3*Log[2]^2 - 16/3*Log[2]^3 - 389/216*Pi^2 + 7/3*Pi^2*Log[2] - 137/16*Zeta[3];
(* coefficient of C_A in c_0, Eq. (6.1) *)
a[6] = -5647/1296 + 197/54*Log[2] + 7/9*Log[2]^2 + 16/9*Log[2]^3 + 451/216*Pi^2 - 14/9*Pi^2*Log[2] - 199/32*Zeta[3] - 1/80*Pi^4;
(* constant term of the renormalized colour sector p^R_410, Eqs. (5.7)-(5.8) *)
pR[410] = -111292/81 - 1472/9*Log[2] + 16*Pi^2 - 16/3*Pi^2*Log[2] + 164*Zeta[3];
(* constant term of the renormalized colour sector p^R_411, Eqs. (5.7)-(5.8) *)
pR[411] = 9346/9 + 256/9*Log[2] - 80/3*Pi^2 + 64/3*Pi^2*Log[2] + 80/3*Zeta[3];
(* constant term of the renormalized colour sector p^R_412, Eqs. (5.7)-(5.8) *)
pR[412] = -306 + 1792/3*Log[2] - 32/3*Pi^2 - 64/3*Pi^2*Log[2] - 176*Zeta[3];
(* constant term of the renormalized colour sector p^R_420, Eqs. (5.7)-(5.8) *)
pR[420] = -79036/81 - 22016/27*Log[2] - 1664/9*Log[2]^2 + 1024/9*Log[2]^3 + 5420/27*Pi^2 - 160/9*Pi^2*Log[2] - 398*Zeta[3] - 4/5*Pi^4;
(* constant term of the renormalized colour sector p^R_421, Eqs. (5.7)-(5.8) *)
pR[421] = 51178/27 + 32768/27*Log[2] + 2048/3*Log[2]^2 - 1024/3*Log[2]^3 - 5992/27*Pi^2 + 128/3*Pi^2*Log[2] - 548*Zeta[3];
(* constant term of the renormalized colour sector p^R_430, Eqs. (5.7)-(5.8) *)
pR[430] = -6976/81 + 3200/27*Log[2] - 256/9*Log[2]^2 - 101/9*Pi^2 + 536/9*Pi^2*Log[2] - 220*Zeta[3];
(* finite term of the bare p_421, Eq. (5.2) *)
p421bare = 41422/27 + 28160/27*Log[2] + 2048/3*Log[2]^2 - 1024/3*Log[2]^3 - 5704/27*Pi^2 + 128/3*Pi^2*Log[2] - 1324/3*Zeta[3];
(* infrared-pole coefficient kappa_IR, App. E *)
kappaIR = 6 - 1/2*Pi^2;
(* finite term inside the bracket of the localized contribution I^loc_75, App. D *)
Iloc[75] = 23377/108 + 128/27*Log[2] - 1015/27*Pi^2 + 520/3*Zeta[3] + 1/5*Pi^4;
(* finite term inside the bracket of the localized contribution I^loc_76, App. D *)
Iloc[76] = 3547/36 - Pi^2 - 16/3*Zeta[3];
(* finite term inside the bracket of the localized contribution I^loc_77, App. D *)
Iloc[77] = 23441/108 + 6688/27*Log[2] - 448/9*Log[2]^2 + 256/9*Log[2]^3 - 1039/27*Pi^2 + 220/3*Zeta[3] + 1/5*Pi^4;
(* finite term inside the bracket of the localized contribution I^loc_78, App. D *)
Iloc[78] = 6733/324 - 11200/81*Log[2] - 512/27*Log[2]^2 + 295/81*Pi^2 - 160/27*Pi^2*Log[2] + 82*Zeta[3];
