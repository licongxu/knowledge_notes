"""Exact symbolic check (sympy):  G^a_{munu} Gtilde^{a mu nu} = 2 d_mu K^mu.

Convention (Peskin-style):
    D_mu = partial_mu + i g A^a_mu T^a,   [D_mu, D_nu] = i g G_{mu nu}
    =>  G^a_{mu nu} = d_mu A^a_nu - d_nu A^a_mu - g f^{abc} A^b_mu A^c_nu
    Gtilde^{a mu nu} = (1/2) eps^{mu nu rho sigma} G^a_{rho sigma},  eps^{0123} = +1
    (identity is metric-independent; no metric enters)
Ansatz for the Chern-Simons current:
    K^mu = eps^{mu nu rho sigma} ( c1 A^a_nu d_rho A^a_sigma
                                    + c2 f^{abc} A^a_nu A^b_rho A^c_sigma )
Colors 1,2,3 only, with f^{123} = F kept symbolic, so the result is generic in
the structure constants. The quartic (4-gluon) sector of Q must vanish on its
own (no A^4 piece in K); this is the non-trivial part, enforced by the Jacobi
identity.

Expected output:  c1 = 2,  c2 = -2*g/3,  residual == 0,  A^4 sector == 0.
Run:  python3 check-gtilde-identity.py   (needs sympy)
"""
import sympy as sp
from sympy import Rational


def eps4(a, b, c, d):
    v = (a, b, c, d)
    if len(set(v)) != 4 or min(v) < 0 or max(v) > 3:
        return 0
    lst = list(v)
    inv = sum(1 for i in range(4) for j in range(i + 1, 4) if lst[i] > lst[j])
    return 1 if inv % 2 == 0 else -1


g, F, c1, c2 = sp.symbols('g F c1 c2', real=True)
colors = (1, 2, 3)


def f3(a, b, c):
    if sorted((a, b, c)) != [1, 2, 3]:
        return sp.S.Zero
    lst = list((a, b, c))
    inv = sum(1 for i in range(3) for j in range(i + 1, 3) if lst[i] > lst[j])
    return F if inv % 2 == 0 else -F


A   = {(a, n): sp.symbols(f'A{a}_{n}')         for a in colors for n in range(4)}
dA  = {(m, a, n): sp.symbols(f'dA{m}A{a}_{n}') for m in range(4) for a in colors for n in range(4)}

# PLUS = +1: G = X + g f A A ;  MINUS = -1: G = X - g f A A  (this file: MINUS)
SIGN = -1


def G(a, mu, nu):
    if mu == nu:
        return sp.S.Zero
    out = dA[(mu, a, nu)] - dA[(nu, a, mu)]
    for b in colors:
        for cc in colors:
            out += SIGN * g * f3(a, b, cc) * A[(b, mu)] * A[(cc, nu)]
    return out


Q = sp.S.Zero  # Q = (1/2) eps^{mu nu rho sigma} G^a_{mu nu} G^a_{rho sigma} = G Gtilde
for a in colors:
    for mu in range(4):
        for nu in range(4):
            for rho in range(4):
                for sig in range(4):
                    e = eps4(mu, nu, rho, sig)
                    if e:
                        Q += Rational(1, 2) * e * G(a, mu, nu) * G(a, rho, sig)
Q = sp.expand(Q)

dK = sp.S.Zero  # dK = d_mu K^mu with the ansatz above
for mu in range(4):
    for nu in range(4):
        for rho in range(4):
            for sig in range(4):
                e = eps4(mu, nu, rho, sig)
                if not e:
                    continue
                for a in colors:
                    dK += e * (
                        c1 * dA[(mu, a, nu)] * dA[(rho, a, sig)]
                        + c2 * sp.Add(*[
                            f3(a, b, cc) * (
                                dA[(mu, a, nu)] * A[(b, rho)] * A[(cc, sig)]
                              + A[(a, nu)] * dA[(mu, b, rho)] * A[(cc, sig)]
                              + A[(a, nu)] * A[(b, rho)] * dA[(mu, cc, sig)]
                            ) for b in colors for cc in colors if f3(a, b, cc) != 0])
                    )
dK = sp.expand(dK)

A_zero  = {s: sp.S.Zero for s in A.values()}
dA_zero = {s: sp.S.Zero for s in dA.values()}

print('A^4 sector of Q vanishes (Jacobi):', sp.expand(Q.subs(dA_zero)) == 0)

# c1 from the dA^2 sector, c2 from the dA*A^2 sector (both read off from Q)
dK1 = sp.expand(dK.coeff(c1))   # dK with c1 = 1
dK2 = sp.expand(dK.coeff(c2))   # dK with c2 = 1
m1 = dA[(0, 1, 1)] * dA[(2, 1, 3)]
p1 = sp.expand(Q.subs(A_zero)).coeff(m1)          # Q, dA^2 sector only
q1 = sp.expand(dK1.subs(A_zero)).coeff(m1)        # dK, dA^2 sector only
val_c1 = sp.cancel(p1 / q1)                       # Q - dK = 0 => c1 = p1/q1

m2 = dA[(0, 1, 1)] * A[(2, 2)] * A[(3, 3)]
p2 = Q.coeff(m2)                                  # mixed sector of Q
q2 = dK2.coeff(m2)                                # mixed sector of dK
val_c2 = sp.cancel(p2 / q2)

print(f'c1 = {val_c1}   (Q coeff {p1}, dK coeff {q1})')
print(f'c2 = {val_c2}   (Q coeff {p2}, dK coeff {q2})')

R = sp.expand((Q - dK).subs({c1: val_c1, c2: val_c2}))
print('FULL RESIDUAL  Q - d_mu K^mu  == 0 :', R == 0)
