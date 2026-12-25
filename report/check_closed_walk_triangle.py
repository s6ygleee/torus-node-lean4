"""Exact closed-walk test against a 3x3 determinant with one phased edge."""
from fractions import Fraction as F
from itertools import product
import json
from pathlib import Path

# Unit triangle, eta=1, hence A=3I and det(A-T(s))=18-2cos(s).
# Consequently S''(0)=1/8 and S''''(0)=-11/64.
rho=F(2,3)
energy=F(2,3)
q=F(0)
fourth_abs=F(0)
rows=[]
for n in range(1,13):
    s2=s4=0
    for root in range(3):
        for choices in product((1,2), repeat=n):
            u=root
            flux=0
            for step in choices:
                v=(u+step)%3
                flux += int((u,v)==(0,1))-int((u,v)==(1,0))
                u=v
            if u==root:
                s2 += flux**2
                s4 += flux**4
    qn=F(s2,n*3**n)
    q+=qn
    fourth_abs+=F(s4,n*3**n)
    assert F(s4,n*3**n)<=n*n*qn
    bound=rho**n*((n+1)-n*rho)/(1-rho)**2*energy
    assert 0<=F(1,8)-q<=bound
    assert 0<=F(11,64)-fourth_abs
    rows.append({'N':n,'hessian_partial':str(q),
                 'hessian_exact_error':str(F(1,8)-q),
                 'fourth_derivative_partial':str(-fourth_abs)})
assert rows[2]['hessian_partial']==str(F(2,27))
out={'scope':'finite triangle independent coefficient check; not Poisson theorem verification',
     'status':'PASS','hessian_exact':'1/8','fourth_derivative_exact':'-11/64','rows':rows}
Path(__file__).with_suffix('.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'PASS','lengths_checked':12,'hessian_exact':'1/8',
                  'fourth_derivative_exact':'-11/64'}))
