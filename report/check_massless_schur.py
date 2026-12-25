"""Exact triangle check of the nonlinear Schur ratio and small-mass Hessian."""
from fractions import Fraction as F
from pathlib import Path
import json

rows=[]
for eta in (F(1),F(1,10),F(1,100),F(1,1000)):
    a=eta+2
    diag=a/(a*a-1)
    off=1/(a*a-1)
    denominator=a-2*(diag+off)
    unphased=a**3-3*a-2
    phased=a**3-3*a+2  # flux pi
    assert unphased==eta*(eta+3)**2
    assert phased/unphased==1+4*off/denominator
    hessian=2*off/denominator
    assert hessian==2/(eta*(eta+3)**2)
    rows.append({'eta':str(eta),'det_ratio_at_pi':str(phased/unphased),
                 'hessian':str(hessian),'eta_times_hessian':str(eta*hessian)})
result={'status':'PASS','scope':'finite exact arithmetic only; no transience or continuum verification','rows':rows}
Path(__file__).with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result))
