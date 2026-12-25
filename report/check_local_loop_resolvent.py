"""Exact finite matrix tests for the local loop-resolvent identities."""
from fractions import Fraction as F
from pathlib import Path
import json

def eye(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]

def multiply(a,b):
    return [[sum(a[i][k]*b[k][j] for k in range(len(b)))
             for j in range(len(b[0]))] for i in range(len(a))]

def inverse(a):
    n=len(a)
    aug=[row[:] + ident for row,ident in zip(a,eye(n))]
    for j in range(n):
        pivot=next(i for i in range(j,n) if aug[i][j])
        aug[j],aug[pivot]=aug[pivot],aug[j]
        divisor=aug[j][j]
        aug[j]=[x/divisor for x in aug[j]]
        for i in range(n):
            if i != j:
                c=aug[i][j]
                aug[i]=[x-c*y for x,y in zip(aug[i],aug[j])]
    return [row[n:] for row in aug]

graphs={
    'triangle': (3,[(0,1,1),(1,2,1),(2,0,1)]),
    'weighted_star': (5,[(0,1,1),(0,2,2),(0,3,3),(0,4,5)]),
    'two_triangles': (4,[(0,1,1),(1,2,2),(2,0,1),(0,3,3),(3,2,1)]),
}
records=[]
for name,(n,edges) in graphs.items():
    weights=[[F(0) for _ in range(n)] for _ in range(n)]
    for u,v,t in edges:
        weights[u][v]=weights[v][u]=F(t)
    for eta in (F(1,10),F(1),F(3)):
        for grounding in (F(0),F(2)):
            degree=[sum(row)+grounding for row in weights]
            diag=[eta+d for d in degree]
            p=[[weights[i][j]/diag[i] for j in range(n)] for i in range(n)]
            matrix=[[F(i==j)*diag[i]-weights[i][j] for j in range(n)]
                    for i in range(n)]
            res=inverse(matrix)
            green=inverse([[F(i==j)-p[i][j] for j in range(n)] for i in range(n)])
            assert multiply(matrix,res)==eye(n)
            for i in range(n):
                for j in range(n):
                    assert green[i][j]==res[i][j]*diag[j]
                    assert 0<=res[i][j]<=1/eta
            selected=[(0,j) for j in range(n) if weights[0][j]]
            oriented=selected+[(v,u) for u,v in selected]
            total=sum(weights[u][v]*res[v][u] for u,v in oriented)
            assert total<=sum(weights[u][v] for u,v in oriented)/eta
            power=eye(n)
            partial=F(0)
            tails=[]
            for length in range(1,13):
                partial+=sum(p[u][v]*power[v][u] for u,v in oriented)
                assert 0<=partial<=total
                tails.append(total-partial)
                power=multiply(power,p)
            assert all(x>=y for x,y in zip(tails,tails[1:]))
            records.append(dict(graph=name,eta=str(eta),grounding=str(grounding),
                                marked_loop_sum=str(total),tail_after_12=str(tails[-1])))
output=dict(status='PASS',cases=len(records),lengths_per_case=12,
            scope='finite rational identities and bounds; not a formal DLR proof',
            records=records)
Path(__file__).with_suffix('.json').write_text(json.dumps(output,indent=2)+'\n',encoding='utf-8')
print(json.dumps({k:v for k,v in output.items() if k!='records'}))
