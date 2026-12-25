"""Rational Taylor enclosures; no floating-point transcendental evaluation."""
from fractions import Fraction as Q
from pathlib import Path
import json

rows = []
for m in (Q(1, 2), Q(1), Q(2)):
    for flux in (Q(1, 2), Q(1), Q(2)):
        target = flux**2 / (9*m**2)
        previous_width = None
        for a in (Q(1, 10), Q(1, 100), Q(1, 1000)):
            t = a*a*flux
            denominator = a*a*m*m*(3+a*a*m*m)**2
            # t^2-t^4/12 <= 2(1-cos(t)) <= t^2.
            zlo = (t*t-t**4/12)/denominator
            zhi = t*t/denominator
            assert 0 <= zlo <= zhi
            # z-z^2/2 <= log(1+z) <= z for z>=0.
            lower = (zlo-zhi*zhi/2)/(a*a)
            upper = zhi/(a*a)
            assert 0 < lower <= upper <= target
            error = target-lower
            assert error <= a*a*(2*flux**2/27 + flux**4/(162*m**4)
                                  + flux**4*a*a/(108*m*m))
            if previous_width is not None:
                assert error < previous_width
            previous_width = error
            rows.append(dict(m=str(m), flux=str(flux), a=str(a),
                             lower=str(lower), upper=str(upper),
                             limit=str(target), error_bound=str(error)))
result = dict(status='PASS', cases=len(rows),
              scope='exact rational enclosures for single-triangle scaling; '
                    'Poisson and continuum arguments are analytic, not checked here',
              rows=rows)
Path(__file__).with_suffix('.json').write_text(json.dumps(result, indent=2)+'\n', encoding='utf-8')
print(json.dumps({k:v for k,v in result.items() if k != 'rows'}))
