#!/usr/bin/env python3
"""Check the results in results/*.csv.

  python3 check.py          (needs Python 3 and mpmath)

1. Evaluates every exact result to 50 digits from its rational coefficients and compares with the 40-digit value.
2. Compares with the numerical values of arXiv:2612.27160 (pull = (exact - numerical) / quoted uncertainty).
3. Checks exactly, with rational arithmetic, that the colour coefficients a_1..a_6 give c_0 at N_c = N_f = 3.
Exits with status 1 if a check fails.
"""
import csv
import os
import re
import sys
from fractions import Fraction

import mpmath as mp

mp.mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))
BASIS = ['rational', 'ln2', 'ln2^2', 'ln2^3', 'pi^2', 'pi^2*ln2', 'zeta3', 'pi^4']
L, PI, Z3 = mp.log(2), mp.pi, mp.zeta(3)
VALUES = [mp.mpf(1), L, L ** 2, L ** 3, PI ** 2, PI ** 2 * L, Z3, PI ** 4]
failed = []


def read(name):
    with open(os.path.join(HERE, 'results', name), newline='') as f:
        return list(csv.DictReader(f))


def coeffs(row):
    return [Fraction(row[b]) for b in BASIS]


def evaluate(cs):
    return sum(mp.mpf(c.numerator) / c.denominator * v for c, v in zip(cs, VALUES))


def pull(x, s):
    """Pull of x against a number with uncertainty such as '87.88332(30)'."""
    m = re.fullmatch(r'(-?\d+)\.(\d+)\((\d+)\)', s)
    if not m:
        return None
    v = mp.mpf(m.group(1) + '.' + m.group(2))
    return float((x - v) / (int(m.group(3)) * mp.mpf(10) ** -len(m.group(2))))


def check(ok, what):
    if not ok:
        failed.append(what)
        print('FAIL', what)


def report(rows, key, paper):
    """Check the value column of every row; return (|pull|, row key, pull) for rows with a numerical paper value."""
    pulls = []
    for r in rows:
        x = evaluate(coeffs(r))
        check(abs(x - mp.mpf(r['value'])) <= mp.mpf(10) ** -37 * max(1, abs(x)), '%s: value column' % r[key])
        p = pull(x, r[paper])
        if p is not None:
            pulls.append((abs(p), r[key], p))
    return pulls


# 1, 2: the 78 masters
masters = read('masters_eps0.csv')
check([int(r['n']) for r in masters] == list(range(1, 79)), 'masters: rows 1..78')
pm = report(masters, 'n', 'arXiv_2612.27160_table11')
n_closed = sum(r['arXiv_2612.27160_table11'] == 'closed form' for r in masters)
check(len(pm) + n_closed == 78, 'masters: every row has a numerical value or a closed form in the paper')
chi2 = sum(p * p for _, _, p in pm)
w = max(pm)
print('masters: 78 values reproduced to 37 digits; %d compared with Table 11 of arXiv:2612.27160:' % len(pm))
print('         largest |pull| %.2f (n = %s), chi^2 = %.1f for %d values; %d already in closed form there'
      % (w[0], w[1], chi2, len(pm), n_closed))

# 1, 2: the derived quantities
quant = read('pressure.csv')
pq = report(quant, 'name', 'arXiv_2612.27160')
print('pressure: %d values reproduced to 37 digits; largest |pull| against arXiv:2612.27160 %.2f (%s)'
      % (len(quant), max(pq)[0], max(pq)[1]))
for _, name, p in sorted(pq, key=lambda t: [r['name'] for r in quant].index(t[1])):
    print('   %-10s %+.2f' % (name, p))

# 3: c_0 = a_1 N_f + a_2 C_F^2/N_f + a_3 C_A C_F/N_f + a_4 C_A^2/N_f + a_5 C_F + a_6 C_A at N_c = N_f = 3
Q = {r['name']: coeffs(r) for r in quant}
CF, CA, NF = Fraction(4, 3), Fraction(3), Fraction(3)
weights = [NF, CF ** 2 / NF, CA * CF / NF, CA ** 2 / NF, CF, CA]
combo = [sum(w_ * Q['a%d' % (i + 1)][j] for i, w_ in enumerate(weights)) for j in range(len(BASIS))]
check(combo == Q['c0'], 'c_0 from a_1..a_6 at N_c = N_f = 3')
c0 = evaluate(Q['c0'])
print('c_0 = %s   (a_1..a_6 at N_c = N_f = 3 give exactly this)' % mp.nstr(c0, 25))
# Eq. (6.3): 5.1342(48) + 2/3 c_0
k = mp.mpf('5.1342') + mp.mpf(2) / 3 * c0
print('Eq. (6.3): 5.1342(48) + 2 c_0/3 = %.4f(48)   (arXiv:2612.27160: -22.09(4))' % float(k))

print('ALL CHECKS PASSED' if not failed else '%d CHECKS FAILED' % len(failed))
sys.exit(1 if failed else 0)
