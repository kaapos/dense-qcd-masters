# dense-qcd-masters

Exact ε⁰ coefficients of all 78 four-loop master integrals that enter the four-loop pressure of cold and dense QCD
computed in [arXiv:2612.27160](https://arxiv.org/abs/2612.27160), and the exact forms of the quantities built from them.

For 61 of the 78 masters, Table 11 of arXiv:2612.27160 gives the ε⁰ coefficient numerically. Here all 78 are given
in closed form. They agree with the numerical values (largest deviation 2.26σ; χ² = 57.5 for 61 values).

> **Status (version 0.1, 28 December 2026):** results only. The derivations, and code that verifies them, will be
> added in a later version.

## Main result

The constant $c_0$ of the four-loop pressure at $N_c = N_f = 3$ (Eq. (6.2) of arXiv:2612.27160), with $L = \ln 2$
and $\zeta_3 = \zeta(3)$:

```math
c_0 = -\frac{32437}{648}+\frac{362}{27} L+\frac{201}{64} \pi^{2}+\frac{137}{9} L^{2}+\frac{305}{324} \pi^{2} L-\frac{16}{9} L^{3}-\frac{29179}{864} \zeta_3-\frac{3}{80} \pi^{4}
```

$c_0 = -40.854329074805696718\ldots$, compared with $-40.84(5)$ in arXiv:2612.27160.

## Contents

| File | Content |
|---|---|
| [`note/results.pdf`](note/results.pdf) | Short note with all results, compared with the numerical values of arXiv:2612.27160 |
| [`results/masters_eps0.csv`](results/masters_eps0.csv) | ε⁰ coefficients of the 78 masters |
| [`results/masters_eps0.m`](results/masters_eps0.m) | The same for Mathematica, as `eps0[n]` |
| [`results/pressure.csv`](results/pressure.csv) | $c_0$, its colour coefficients $a_1,\dots,a_6$, the constants of the renormalized colour sectors and further quantities (19 in all) |
| [`results/pressure.m`](results/pressure.m) | The same for Mathematica |
| [`check.py`](check.py) | Evaluates every result to 50 digits and compares it with arXiv:2612.27160 |

## Conventions

Notation and normalizations are those of arXiv:2612.27160v1, with quark chemical potential $\mu = 1$. The masters
$I_n$ are numbered as in its Table 11; the CSV file repeats the topology and list representation of each. With the
common factor $(4\pi)^{-8}(\bar\Lambda/2)^{8\varepsilon}$ omitted,

```math
I_n = \frac{c^{(n)}_{-2}}{\varepsilon^2}+\frac{c^{(n)}_{-1}}{\varepsilon}+I_n^{(0)}+\mathcal O(\varepsilon),
```

and the files give $I_n^{(0)}$. The pole coefficients are in Table 11 of arXiv:2612.27160.

Every result is a rational linear combination of the eight constants
$1,\ \ln 2,\ \ln^2 2,\ \ln^3 2,\ \pi^2,\ \pi^2\ln 2,\ \zeta(3),\ \pi^4$.
The CSV files give the eight rational coefficients (columns `rational`, `ln2`, `ln2^2`, `ln2^3`, `pi^2`,
`pi^2*ln2`, `zeta3`, `pi^4`) and the value to 40 digits. The last column is the corresponding number in
arXiv:2612.27160. There, "closed form" marks the 17 masters whose closed form Table 11 already gives; ours agree
with them identically.

## Check

```
python3 check.py      # needs mpmath
```

## How to cite

Please cite arXiv:2612.27160 and this repository (see [`CITATION.cff`](CITATION.cff)).

## License

The note and the data (`note/`, `results/`) are licensed under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), the code (`check.py`) under the MIT license
([`LICENSE`](LICENSE)).
