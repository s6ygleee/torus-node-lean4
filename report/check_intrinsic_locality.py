"""Exact rational finite tests of conjugation and mixed-response bounds."""
from fractions import Fraction as F
from pathlib import Path
import json

def ident(n):
    return [[F(i==j) for j in range(n)] for i in range(n)]

def mul(a,b):
    n=len(a)
    return [[sum(a[i][k]*b[k][j] for k in range(n))
             for j in range(n)] for i in range(n)]

def inv(a):
    n=len(a)
    c=[row[:]+unit for row,unit in zip(a,ident(n))]
    for j in range(n):
        i=next(i for i in range(j,n) if c[i][j])
        c[i],c[j]=c[j],c[i]
        pivot=c[j][j]
        c[j]=[x/pivot for x in c[j]]
        for i in range(n):
            if i!=j:
                factor=c[i][j]
                c[i]=[x-factor*y for x,y in zip(c[i],c[j])]
    return [row[n:] for row in c]

graphs={
 'path6':(6,[(i,i+1,1) for i in range(5)]),
 'cycle6':(6,[(i,(i+1)%6,1+(i%2)) for i in range(6)]),
 'complete4':(4,[(i,j,1) for i in range(4) for j in range(i+1,4)]),
}
records=[]
for name,(n,edges) in graphs.items():
    degrees=[F(0) for _ in range(n)]
    dist=[[0 if i==j else n+1 for j in range(n)] for i in range(n)]
    for u,v,w in edges:
        degrees[u]+=w; degrees[v]+=w
        dist[u][v]=dist[v][u]=1
    for k in range(n):
        for i in range(n):
            for j in range(n):
                dist[i][j]=min(dist[i][j],dist[i][k]+dist[k][j])
    for eta in (F(1,10),F(1),F(3)):
        q=1+min(eta,F(1))/(2*max(degrees))
        cost=max(degrees)*(q+1/q-2)/2
        assert cost<=eta/2
        for twisted in (False,True):
            a=[[F(i==j)*(eta+degrees[i]) for j in range(n)] for i in range(n)]
            derivatives=[]
            for index,(u,v,w) in enumerate(edges):
                sign=-1 if twisted and index%3==0 else 1
                a[u][v]=a[v][u]=-w*sign
                b=[[F(0) for _ in range(n)] for _ in range(n)]
                b[u][v]=-w*sign; b[v][u]=w*sign
                derivatives.append(b)  # dM/ds=iB at this real background.
            r=inv(a)
            assert mul(a,r)==ident(n)
            for i in range(n):
                for j in range(n):
                    assert abs(r[i][j])<=2/eta*q**(-dist[i][j])
            checked=0
            for i,e in enumerate(edges):
                for j,f in enumerate(edges[:i]):
                    if set(e[:2]) & set(f[:2]):
                        continue
                    product=mul(mul(mul(r,derivatives[i]),r),derivatives[j])
                    hessian=sum(product[k][k] for k in range(n))
                    distance=min(dist[u][v] for u in e[:2] for v in f[:2])
                    bound=16*e[2]*f[2]/eta**2*q**(-2*distance)
                    assert abs(hessian)<=bound
                    checked+=1
            records.append(dict(graph=name,eta=str(eta),twisted=twisted,
                                q=str(q),conjugation_cost=str(cost),pairs=checked))
output=dict(status='PASS',cases=len(records),
            mixed_pairs=sum(row['pairs'] for row in records),
            scope='finite rational conjugation and response bounds; no random-geometry or continuum certificate',
            records=records)
Path(__file__).with_suffix('.json').write_text(json.dumps(output,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in output.items() if k!='records'}))
