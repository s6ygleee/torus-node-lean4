'use strict';
const VALID = require('./cycle_valid.cjs');
const I2 = (x, y) => x[0] * y[1] - x[1] * y[0], img = (v) => [v[0], -v[1]], N = {a: 3, b: 2, c: 1, d: 1}, cY = {a: 1 / 6, b: 0, c: -1 / 2, d: 1 / 2}, S = ['a', 'b', 'c', 'd'];
const aem = 1 / 127.95, s2Z = 0.23122, as = 0.1179, inv0 = [(1 - s2Z) / aem, s2Z / aem, 1 / as], bb = [41 / 6, -19 / 6, -7];
const TAB = []; for (let t = 0; t <= 45; t += 0.002) { const a = inv0.map((x, i) => x - bb[i] / (2 * Math.PI) * t); if (a[2] <= 0) break; TAB.push([t, a[1] / a[2], a[0] / a[1]]); }
const match = (r32, kY) => { let lo = 0, hi = TAB.length - 1; if (r32 > TAB[0][1] || r32 < TAB[hi][1]) return null; while (hi - lo > 1) { const m = (lo + hi) >> 1; if (TAB[m][1] > r32) lo = m; else hi = m; } return {e: Math.abs(TAB[lo][2] / kY - 1), mu: 91.19 * Math.exp(TAB[lo][0])}; };
const ang = (v, c) => Math.atan2(c * v[1], v[0]) / Math.PI, masses = (t) => [(-t[0] + t[1] + t[2]) / 2, (t[0] - t[1] + t[2]) / 2, (t[0] + t[1] - t[2]) / 2, 1 - (t[0] + t[1] + t[2]) / 2];
const BF = (W) => [ S.map(x => N[x] * W[x][0][1] * W[x][1][1] * W[x][2][1]), S.map(x => N[x] * W[x][0][1] * W[x][1][0] * W[x][2][0]), S.map(x => N[x] * W[x][0][0] * W[x][1][1] * W[x][2][0]), S.map(x => N[x] * W[x][0][0] * W[x][1][0] * W[x][2][1]) ];
const rank = (M) => { const A = M.map(r => r.slice()); let rk = 0; for (let c = 0; c < 4; c++) { let p = -1; for (let i = rk; i < A.length; i++) if (Math.abs(A[i][c]) > 1e-9 && (p < 0 || Math.abs(A[i][c]) > Math.abs(A[p][c]))) p = i; if (p < 0) continue; [A[p], A[rk]] = [A[rk], A[p]]; for (let i = 0; i < A.length; i++) if (i !== rk) { const f = A[i][c] / A[rk][c]; for (let j = 0; j < 4; j++) A[i][j] -= f * A[rk][j]; } rk++; } return rk; };
const chiral = [['a', 'b', 0], ['a', 'b', 1], ['a', 'c', 0], ['a', 'c', 1], ['b', 'd', 1], ['c', 'd', 0], ['c', 'd', 1]];
function scan(nR, chiSets) { const out = [];
  for (const e of [1, -1]) for (const b1 of [1, 0.5]) for (const b2 of [1, 0.5]) for (const r of [1, 1 / 3]) for (let na2 = -nR; na2 <= nR; na2++) for (let nb1 = -nR; nb1 <= nR; nb1++) for (let nc1 = -nR; nc1 <= nR; nc1++) for (let nd2 = -nR; nd2 <= nR; nd2++) {
    const W = { a: [[1 / b1, 0], [na2, e * b2], [1 / r, 0.5]], b: [[nb1, -e * b1], [1 / b2, 0], [1, 1.5 * r]], c: [[nc1, 3 * r * e * b1], [1 / b2, 0], [0, 1]], d: [[1 / b1, 0], [nd2, -b2 * e / r], [1, 1.5 * r]] };
    if (!VALID(W, b1, b2)) continue;
    const I = (x, y, s) => W[x].reduce((p, v, i) => p * I2(v, s ? img(W[y][i]) : W[y][i]), 1);
    if (['a', 'b'].some(x => Math.abs(I(x, x, 1)) > 1e-9)) continue;
    const M = BF(W); if (!M.every(row => Math.abs(S.reduce((s, x, j) => s + cY[x] * row[j], 0)) < 1e-9)) continue;   // massless hypercharge
    const ker = 4 - rank(M);
    for (const cs of chiSets(b1, b2)) {
      const th = (x, y, s) => [0, 1, 2].map(i => { let d = Math.abs(ang(s ? img(W[y][i]) : W[y][i], cs[i]) - ang(W[x][i], cs[i])); if (d > 1) d = 2 - d; return d; });
      if (chiral.some(([x, y, s]) => Math.min(...masses(th(x, y, s))) < -1e-12)) continue;
      const V = {}; for (const x of S) V[x] = W[x].reduce((p, v, i) => p * Math.hypot(v[0], cs[i] * v[1]), 1);
      const m = match(V.b / V.a, S.reduce((s, x) => s + cY[x] ** 2 * 2 * N[x] * V[x], 0) / V.b);
      if (!m || m.e > 0.02 || m.mu < 1e3 || m.mu > 1.22e19) continue;
      const hb = [['b', 'c', 0], ['b', 'c', 1]].map(([x, y, s]) => Math.min(...masses(th(x, y, s))));
      const col = [['a', 'd', 0], ['a', 'd', 1]].map(([x, y, s]) => ({m: Math.min(...masses(th(x, y, s))), par: th(x, y, s).some(t => t < 1e-12), I: I(x, y, s)}));
      out.push({W, cs, p: {e, b1, b2, r, na2, nb1, nc1, nd2}, err: m.e, mu: m.mu, ker, higgsTach: hb.some(v => v < -1e-12), colOK: col.every(c => c.m >= -1e-12 || (c.I === 0 && c.par))}); } }
  return out; }
const chis = [0.2, 0.3, 0.45, 0.6, 0.8, 1, 1.25, 1.6, 2, 2.5, 3.2, 4, 5];
const G = scan(3, () => { const o = []; for (const a of chis) for (const b of chis) for (const c of chis) o.push([a, b, c]); return o; });
const H = G.filter(v => v.higgsTach && v.colOK), H1 = H.filter(v => v.ker === 1);
console.log(`(1)-(2) coupling-matched vacua with massless hypercharge: ${G.length}; geometric EWSB (Higgs tachyon) with colour safe: ${H.length}; and no extra massless U(1): ${H1.length}`);

const bv = [41 / 10, -19 / 6, -7], Bm = [[199 / 50, 27 / 10, 44 / 5], [9 / 10, 35 / 6, 12], [11 / 10, 9 / 2, -26]], cy = [17 / 10, 3 / 2, 2];
const a0 = [(3 / 5) * (1 - 0.23122) * 127.95, 0.23122 * 127.95, 1 / 0.1179];
let g2 = a0.map(x => 4 * Math.PI / x), yt = 0.94; const TAB2 = [], dt = 0.002;
for (let t = 0; t <= 45; t += dt) { const ai = g2.map(x => 4 * Math.PI / x); if (ai.some(x => x <= 0)) break; TAB2.push([t, ai[1] / ai[2], (5 / 3) * ai[0] / ai[1], ai[1], ai[2]]);
  const k = 1 / (16 * Math.PI ** 2), dg = g2.map((G, i) => 2 * G * (k * G * bv[i] + k * k * G * (Bm[i].reduce((q, b, j) => q + b * g2[j], 0) - cy[i] * yt * yt)));
  const dy = yt * k * (4.5 * yt * yt - (17 / 20) * g2[0] - (9 / 4) * g2[1] - 8 * g2[2]); g2 = g2.map((G, i) => G + dg[i] * dt); yt += dy * dt; }
const match2 = (r32, kY) => { let lo = 0, hi = TAB2.length - 1; if (r32 > TAB2[0][1] || r32 < TAB2[hi][1]) return null; while (hi - lo > 1) { const m = (lo + hi) >> 1; if (TAB2[m][1] > r32) lo = m; else hi = m; } return {e: Math.abs(TAB2[lo][2] / kY - 1), mu: 91.19 * Math.exp(TAB2[lo][0]), a2inv: TAB2[lo][3], a3inv: TAB2[lo][4]}; };
let ok2 = 0; const errs = [], surv = [];
for (const v of H1) { const Vx = {}; for (const x of S) Vx[x] = v.W[x].reduce((p, w, i) => p * Math.hypot(w[0], v.cs[i] * w[1]), 1);
  const kY = S.reduce((t, x) => t + cY[x] ** 2 * 2 * N[x] * Vx[x], 0) / Vx.b, m = match2(Vx.b / Vx.a, kY);
  if (m) { errs.push(m.e); if (m.e < 0.02 && m.mu > 1e3 && m.mu < 1.22e19) { ok2++; surv.push({v, m}); } } }
errs.sort((a, b) => a - b);

const selectedRows=surv.map(({v})=>{
  const p=v.p;
  return {e:p.e,b1:p.b1===1?'1':'1/2',b2:p.b2===1?'1':'1/2',
          r:p.r===1?'1':'1/3',na2:p.na2,nb1:p.nb1,nc1:p.nc1,nd2:p.nd2};
});
require('fs').writeFileSync(__dirname+'/selected_wrapping_parameters.json',
                            JSON.stringify(selectedRows,null,2));
console.log('selected_rows='+selectedRows.length);
