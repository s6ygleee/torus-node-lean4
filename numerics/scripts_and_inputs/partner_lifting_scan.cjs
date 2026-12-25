// Descriptive scan of partner lifting in the IMR wrapping family.
// This is the 13-point-per-shape, one-loop matching scan (3,016 rows),
// distinct from the more filtered 76-row two-loop vacuum catalogue.
// The modulus choice tests whether bc remains tachyonic while bc* can be lifted.
'use strict';
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const VALID = require('./cycle_valid.cjs');
const I2=(x,y)=>x[0]*y[1]-x[1]*y[0], img=v=>[v[0],-v[1]], N={a:3,b:2,c:1,d:1}, cY={a:1/6,b:0,c:-1/2,d:1/2};
const aem=1/127.95,s2Z=0.23122,as=0.1179,inv0=[(1-s2Z)/aem,s2Z/aem,1/as],bb=[41/6,-19/6,-7];
const TAB=[];for(let t=0;t<=45;t+=0.002){const a=inv0.map((x,i)=>x-bb[i]/(2*Math.PI)*t);if(a[2]<=0)break;TAB.push([t,a[1]/a[2],a[0]/a[1]]);}
const match=(r32,kY)=>{let lo=0,hi=TAB.length-1;if(r32>TAB[0][1]||r32<TAB[hi][1])return null;while(hi-lo>1){const m=(lo+hi)>>1;if(TAB[m][1]>r32)lo=m;else hi=m;}return{e:Math.abs(TAB[lo][2]/kY-1),mu:91.19*Math.exp(TAB[lo][0])};};
const chis=[0.2,0.3,0.45,0.6,0.8,1,1.25,1.6,2,2.5,3.2,4,5],ang=(v,c)=>Math.atan2(c*v[1],v[0])/Math.PI;
const masses=t=>[(-t[0]+t[1]+t[2])/2,(t[0]-t[1]+t[2])/2,(t[0]+t[1]-t[2])/2,1-(t[0]+t[1]+t[2])/2];
const S=['a','b','c','d'];
const chiral=[['a','b',0],['a','b',1],['a','c',0],['a','c',1],['b','d',1],['c','d',0],['c','d',1]];
let liftable=0,notLift=0,maxNeed=0,sameTorus=0,matched=0;
for(const e of[1,-1])for(const b1 of[1,0.5])for(const b2 of[1,0.5])for(const r of[1,1/3])for(let na2=-3;na2<=3;na2++)for(let nb1=-3;nb1<=3;nb1++)for(let nc1=-3;nc1<=3;nc1++)for(let nd2=-3;nd2<=3;nd2++){
 const W={a:[[1/b1,0],[na2,e*b2],[1/r,0.5]],b:[[nb1,-e*b1],[1/b2,0],[1,1.5*r]],c:[[nc1,3*r*e*b1],[1/b2,0],[0,1]],d:[[1/b1,0],[nd2,-b2*e/r],[1,1.5*r]]};
 const I=(x,y,s)=>W[x].reduce((p,v,i)=>p*I2(v,s?img(W[y][i]):W[y][i]),1);
 if(!VALID(W,b1,b2))continue; if(['a','b'].some(x=>Math.abs(I(x,x,1))>1e-9))continue;
 for(const c1 of chis)for(const c2 of chis)for(const c3 of chis){const cs=[c1,c2,c3];
  const th=(x,y,s)=>[0,1,2].map(i=>{let d=Math.abs(ang(s?img(W[y][i]):W[y][i],cs[i])-ang(W[x][i],cs[i]));if(d>1)d=2-d;return d;});
  if(chiral.some(([x,y,s])=>Math.min(...masses(th(x,y,s)))<-1e-12))continue;
  const V={};for(const x of S)V[x]=W[x].reduce((p,v,i)=>p*Math.hypot(v[0],cs[i]*v[1]),1);
  const gYinv=S.reduce((s,x)=>s+cY[x]**2*2*N[x]*V[x],0),m=match(V.b/V.a,gYinv/V.b);
  if(!m||m.e>0.02||m.mu<1e3||m.mu>1.22e19)continue; matched++;
  const tbc=th('b','c',0), tbcs=th('b','c',1);
  const mbc=Math.min(...masses(tbc)), mbcs=Math.min(...masses(tbcs));
  const parS=[0,1,2].filter(i=>tbcs[i]<1e-12), parB=[0,1,2].filter(i=>tbc[i]<1e-12);
  // Choose x_b = x_c = s on a torus k where bc* is parallel:
  // delta_bc = 0 and delta_bc* = 2s. If bc is also parallel on k,
  // its separation stays 0; bb* and cc* gain +(2s)^2 >= 0 only.
  const ok = mbc < -1e-12 && parS.length > 0;
  const need = Math.max(0, -mbc - mbcs); // (2s)^2 > |m_bc| - m_bc*
  if(ok) liftable++; else notLift++;
  maxNeed=Math.max(maxNeed,need); if(parS.length&&parB.some(i=>parS.includes(i))) sameTorus++;
  } }
const output = JSON.stringify({matched,bc_tachyonic_and_bcstar_has_parallel_torus:liftable,fail:notLift,max_required_4s2_string_units:maxNeed,vacua_where_bc_and_bcstar_share_a_parallel_torus:sameTorus},null,1) + '\n';
const logPath = path.resolve(__dirname, '..', 'outputs_and_logs', 'partner_lifting_scan.log');
fs.mkdirSync(path.dirname(logPath), {recursive: true});
fs.writeFileSync(logPath, output);
const sha256 = file => crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex');
const cyclePath = path.join(__dirname, 'cycle_valid.cjs');
const base = path.resolve(__dirname, '..', '..');
const checksum = [cyclePath, __filename, logPath].map(file =>
  sha256(file) + '  ' + path.relative(base, file).replaceAll('\\', '/')).join('\n') + '\n';
fs.writeFileSync(path.resolve(__dirname, '..', 'outputs_and_logs', 'partner_lifting_scan.sha256'), checksum);
console.log(output.trimEnd());
