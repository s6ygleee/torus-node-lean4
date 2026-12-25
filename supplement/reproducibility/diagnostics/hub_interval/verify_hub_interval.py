"""Outward-interval upper bound for the N60x90 two-step hub quadrature."""
import argparse, hashlib, json, math, platform, sys
from pathlib import Path
import numpy as np
from flint import arb, ctx

ctx.prec = 192
def dn(x): return np.nextafter(x, -np.inf)
def up(x): return np.nextafter(x, np.inf)
def pt(x):
    x=np.asarray(x,dtype=np.float64)
    return (x,x)
def ab(x):
    l=math.nextafter(float(x.lower()),-math.inf)
    h=math.nextafter(float(x.upper()),math.inf)
    if not (arb(l)<=x.lower() and arb(h)>=x.upper()):
        raise ArithmeticError("Arb endpoint conversion")
    return (np.float64(l),np.float64(h))
def rat(n,d=1): return ab(arb(n)/arb(d))
def add(a,b): return (dn(a[0]+b[0]),up(a[1]+b[1]))
def sub(a,b): return (dn(a[0]-b[1]),up(a[1]-b[0]))
def mul(a,b):
    x=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1])
    return (dn(np.minimum.reduce(x)),up(np.maximum.reduce(x)))
def div(a,b):
    if np.any((b[0]<=0)&(b[1]>=0)): raise ArithmeticError("zero in divisor")
    x=(a[0]/b[0],a[0]/b[1],a[1]/b[0],a[1]/b[1])
    return (dn(np.minimum.reduce(x)),up(np.maximum.reduce(x)))
def sq(a):
    p,q=a[0]*a[0],a[1]*a[1]
    l=np.where((a[0]<=0)&(a[1]>=0),0.0,dn(np.minimum(p,q)))
    return (np.maximum(l,0.0),up(np.maximum(p,q)))
def root(a):
    return (np.maximum(dn(np.sqrt(np.maximum(a[0],0.0))),0.0),
            up(np.sqrt(np.maximum(a[1],0.0))))
def iabs(a):
    l=np.where((a[0]<=0)&(a[1]>=0),0.0,np.minimum(abs(a[0]),abs(a[1])))
    return (l,np.maximum(abs(a[0]),abs(a[1])))

def lens_lower(a,b,c,pi,fourthirds):
    """Monotonicity: a,b are lower radii, c is upper centre distance."""
    aa,bb,cc=pt(a),pt(b),pt(c)
    sm=add(aa,bb); df=iabs(sub(aa,bb))
    result=np.zeros(np.broadcast_shapes(np.shape(a),np.shape(b),np.shape(c)))
    full=(df[0]>=c)&(sm[1]>c)
    small=np.minimum(a,b)
    sphere=mul(mul(fourthirds,pi),mul(sq(pt(small)),pt(small)))[0]
    result=np.where(full,np.maximum(sphere,0.0),result)
    partial=(sm[0]>c)&(df[1]<=c)&(c>0)
    if np.any(partial):
        x=sub(sm,cc)
        q=sub(add(sq(cc),mul(pt(2.0),mul(cc,sm))),
              mul(pt(3.0),sq(sub(aa,bb))))
        numerator=mul(pi,mul(sq(x),q))
        safe_c=np.where(partial,c,1.0)
        lower=div(numerator,mul(pt(12.0),pt(safe_c)))[0]
        result=np.where(partial,np.maximum(lower,0.0),result)
    return result

def slice_bound(d,me,mp,ra,rb,rh,ns,u,pi,fourthirds):
    half=mul(d,pt(0.5)); lo=sub(half,rb); hi=sub(ra,half)
    good=hi[0]>lo[1]
    result=np.zeros(len(good))
    if not np.any(good): return result
    idx=np.flatnonzero(good)
    select=lambda x:(np.broadcast_to(x[0],(len(good),))[idx],np.broadcast_to(x[1],(len(good),))[idx])
    lo,hi=select(lo),select(hi)
    d,me,mp,rb,half=map(select,(d,me,mp,rb,half))
    step=sub(hi,lo)
    s=add((lo[0][:,None],lo[1][:,None]),
          mul((step[0][:,None],step[1][:,None]),
              (u[0][None,:],u[1][None,:])))
    da=(half[0][:,None],half[1][:,None])
    mm=(me[0][:,None],me[1][:,None])
    a=root(sub(sq(ra),sq(add(s,da))))
    b=root(sub(sq((rb[0][:,None],rb[1][:,None])),sq(sub(s,da))))
    h=root(sub(sq(rh),sq(add(s,mm))))
    radius=np.minimum.reduce((a[0][:,:-1],a[0][:,1:],
                              b[0][:,:-1],b[0][:,1:]))
    hubradius=np.minimum(h[0][:,:-1],h[0][:,1:])
    lens=lens_lower(radius,hubradius,mp[1][:,None],pi,fourthirds)
    summed=np.zeros(len(idx))
    for k in range(ns):
        summed=np.maximum(dn(summed+lens[:,k]),0.0)
    ds=div(step,pt(float(ns)))[0]
    result[idx]=np.maximum(dn(ds*summed),0.0)
    return result

def calculate(nr=60,nt=90,ns=240,progress=False):
    pi=arb.pi(); pi_i=ab(pi)
    edge=[rat(i,nr) for i in range(nr+1)]
    mid=[rat(2*i+1,2*nr) for i in range(nr)]
    mass=[(arb(i+1)**4-arb(i)**4)/(4*arb(nr)**4) for i in range(nr)]
    ur=[rat(k,ns) for k in range(ns+1)]
    u=(np.array([x[0] for x in ur]),np.array([x[1] for x in ur]))
    sin_t=[];cos_t=[];theta_mass=[]
    for k in range(nt):
        t=pi*arb(2*k+1)/(2*nt)
        sin_t.append(ab(t.sin()));cos_t.append(ab(t.cos()))
        ta,tb=pi*arb(k)/nt,pi*arb(k+1)/nt
        theta_mass.append((tb-ta)/2-((2*tb).sin()-(2*ta).sin())/4)
    sn=(np.array([x[0] for x in sin_t]),np.array([x[1] for x in sin_t]))
    cs=(np.array([x[0] for x in cos_t]),np.array([x[1] for x in cos_t]))
    half_width=div(pi_i,pt(float(2*nt)))
    dx=rat(1,2*nr); edge_radius=rat(3,2)
    rh=rat(8,5);fourthirds=rat(4,3)
    total=arb(0);kept=0;positive=0
    for i in range(nr):
        x=mid[i];x2=sq(x)
        for j in range(nr):
            y=mid[j];y2=sq(y)
            u1=sub(mul(y,cs),x);u2=mul(y,sn)
            d=root(add(sq(u1),sq(u2)))
            if np.any(d[0]<=0):raise ArithmeticError("zero centre distance")
            dy=add(dx,mul(edge[j+1],half_width))
            possible=add(add(d,dx),dy)[1]>edge_radius[0]
            if not np.any(possible):continue
            ix=np.flatnonzero(possible);kept+=len(ix)
            sel=lambda v:(np.asarray(v[0])[ix],np.asarray(v[1])[ix])
            dd=sel(d)
            me=div(sub(y2,x2),mul(pt(2.0),dd))
            mp=div(mul(mul(x,y),sel(sn)),dd)
            ra=sub(edge_radius,dx);rb=sub(edge_radius,dy)
            vv=slice_bound(dd,me,mp,ra,rb,rh,ns,u,pi_i,fourthirds)
            positive+=int(np.count_nonzero(vv>0))
            pair=mass[i]*mass[j]
            for k,v in zip(ix,vv):
                total+=pair*theta_mass[int(k)]*(-arb(float(v))).exp()
        if progress:print(f"radial row {i+1}/{nr}, kept={kept}",flush=True)
    ball=4*pi**3*total
    upper=math.nextafter(float(ball.upper()),math.inf)
    if not arb(upper)>=ball.upper():raise ArithmeticError("final upper conversion")
    return dict(grid=dict(radial=nr,angle=nt,slices=ns),kept_cells=kept,
                positive_slice_cells=positive,quadrature_ball=str(ball),
                upper_binary64=repr(upper),
                interpretation="Actual expected bad unordered hub pairs lies in [0, upper_binary64].",
                environment=dict(python=sys.version.split()[0],numpy=np.__version__,
                                 python_flint=__import__('flint').__version__,
                                 arb_bits=ctx.prec,platform=platform.platform()))

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--radial',type=int,default=60)
    p.add_argument('--angle',type=int,default=90)
    p.add_argument('--slices',type=int,default=240)
    p.add_argument('--output',type=Path)
    p.add_argument('--progress',action='store_true')
    a=p.parse_args()
    if min(a.radial,a.angle,a.slices)<1:p.error('positive grid sizes required')
    ans=calculate(a.radial,a.angle,a.slices,a.progress)
    ans['script_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    blob=json.dumps(ans,indent=2,sort_keys=True)+'\n'
    if a.output:a.output.write_text(blob,encoding='utf-8')
    print(blob,end='')

if __name__=='__main__':main()
