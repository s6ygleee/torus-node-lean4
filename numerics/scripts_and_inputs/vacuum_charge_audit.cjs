'use strict';

const assert = require('assert');
const crypto = require('crypto');
const fs = require('fs');
const Module = require('module');
const path = require('path');

const directory = __dirname;
const cataloguePath = path.join(directory, 'vacuum_catalogue.cjs');
const cyclePath = path.join(directory, 'cycle_valid.cjs');
const source = fs.readFileSync(cataloguePath, 'utf8');
const catalogue = new Module(cataloguePath, module);
catalogue.filename = cataloguePath;
catalogue.paths = Module._nodeModulePaths(directory);

const captured = [];
const previousLog = console.log;
try {
  console.log = (...parts) => captured.push(parts.join(' '));
  catalogue._compile(source + '\nmodule.exports = { matchedRows: surv };\n', cataloguePath);
} finally {
  console.log = previousLog;
}

const matchedRows = catalogue.exports.matchedRows;
assert.strictEqual(matchedRows.length, 76, 'unexpected matching-scan row count');

function inverseInteger(value, name) {
  const result = Math.round(1 / value);
  assert.ok(Math.abs(1 / value - result) < 1e-9, name + ' is not an inverse integer');
  return result;
}

const rows = matchedRows.map((selected, index) => {
  const p = selected.v.p;
  const B1 = inverseInteger(p.b1, 'b1');
  const B2 = inverseInteger(p.b2, 'b2');
  const R = inverseInteger(p.r, 'r');
  const Q0 = 3 * p.na2 * B1 * R + 2 * p.nb1 * B2 + p.nd2 * B1;
  const horizontalUnit = 2 * B1 * B2;
  const units = (16 - Q0) / horizontalUnit;
  const completable = Number.isInteger(units) && units >= 0;
  const W = selected.v.W;
  const N = { a: 3, b: 2, c: 1, d: 1 };
  const names = ['a', 'b', 'c', 'd'];
  const direct = [0, 1, 2, 3].map(component =>
    names.reduce((sum, name) => {
      const w = W[name];
      const factors = [
        [w[0][0], w[1][0], w[2][0]],
        [w[0][0], w[1][1], w[2][1]],
        [w[0][1], w[1][0], w[2][1]],
        [w[0][1], w[1][1], w[2][0]]
      ][component];
      return sum + N[name] * factors[0] * factors[1] * factors[2];
    }, 0)
  );
  assert.ok(Math.abs(direct[0] - Q0) < 1e-8, 'first charge mismatch at row ' + (index + 1));
  for (let j = 1; j < 4; j++)
    assert.ok(Math.abs(direct[j]) < 1e-8, 'nonzero even-cycle charge at row ' + (index + 1));

  return {
    row: index + 1,
    parameters: { e: p.e, b1: p.b1, b2: p.b2, rInverse: R,
      na2: p.na2, nb1: p.nb1, nc1: p.nc1, nd2: p.nd2 },
    shapes: selected.v.cs,
    firstCharge: Q0,
    otherCharges: [0, 0, 0],
    horizontalUnit,
    requiredHorizontalUnits: completable ? units : null,
    chargeCompletable: completable,
    numericalOutput: {
      matchingScale: selected.m.mu,
      inverseAlpha2: selected.m.a2inv,
      inverseAlpha3: selected.m.a3inv,
      yukawaRanks: selected.rk,
      axionRatio: selected.EN === undefined ? null : selected.EN
    }
  };
});

const complete = rows.filter(row => row.chargeCompletable);
const excluded = rows.filter(row => !row.chargeCompletable);
assert.strictEqual(complete.length, 74, 'unexpected charge-completion count');
assert.deepStrictEqual(excluded.map(row => row.row), [34, 72]);
assert.ok(excluded.every(row => row.firstCharge === 24));
const outputKey = row => JSON.stringify(row.numericalOutput);
const allClasses = new Set(rows.map(outputKey));
const completeClasses = new Set(complete.map(outputKey));
assert.strictEqual(allClasses.size, 16, 'unexpected matching output class count');
assert.strictEqual(completeClasses.size, 16, 'charge audit lost an output class');
const lowRank = row => {
  const rank = row.numericalOutput.yukawaRanks;
  return rank.ru === 2 && rank.rd === 2 && rank.re === 1 && rank.rn === 1;
};
const lowRankAll = rows.filter(lowRank).length;
const lowRankComplete = complete.filter(lowRank).length;
const axionAll = rows.filter(row => row.numericalOutput.axionRatio !== null).length;
const axionComplete = complete.filter(row => row.numericalOutput.axionRatio !== null).length;
assert.deepStrictEqual(
  [lowRankAll, lowRankComplete, axionAll, axionComplete],
  [52, 52, 60, 58]
);

const outputDirectory = path.resolve(directory, '..', 'outputs_and_logs');
fs.mkdirSync(outputDirectory, { recursive: true });
const sha256 = bytes => crypto.createHash('sha256').update(bytes).digest('hex');
const result = {
  title: 'Even-cycle charge audit of the bounded matching catalogue',
  selection: '76 coupling-matched rows before even-cycle charge completion',
  chargeConvention: 'visible stacks counted once; background first charge 16',
  firstChargeFormula: '3*na2*B1*R + 2*nb1*B2 + nd2*B1',
  parameterDefinitions: 'B1=1/b1, B2=1/b2, R=1/r',
  horizontalUnitFormula: '2*B1*B2',
  matchedCandidateCount: rows.length,
  chargeCompletableCount: complete.length,
  numericalOutputClassCount: completeClasses.size,
  lowRankCandidateCount: lowRankAll,
  lowRankChargeCompletableCount: lowRankComplete,
  axionCandidateCount: axionAll,
  axionChargeCompletableCount: axionComplete,
  excludedRows: excluded.map(row => row.row),
  catalogueSourceSha256: sha256(fs.readFileSync(cataloguePath)),
  cycleInputSha256: sha256(fs.readFileSync(cyclePath)),
  capturedCatalogueLogSha256: sha256(captured.join('\n') + '\n'),
  rows
};
const jsonPath = path.join(outputDirectory, 'vacuum_charge_audit.json');
const logPath = path.join(outputDirectory, 'vacuum_charge_audit.log');
fs.writeFileSync(jsonPath, JSON.stringify(result, null, 2) + '\n');
const summary = 'matched candidates: 76\ncharge-completable: 74\nnumerical output classes: 16\nlow-rank rows: 52 of 76 candidates and 52 of 74 charge-completable\naxion-bearing rows: 60 of 76 candidates and 58 of 74 charge-completable\nexcluded rows: 34, 72\nexcluded first charge: 24 > 16\n';
fs.writeFileSync(logPath, summary);
const files = [cataloguePath, cyclePath, __filename, jsonPath, logPath];
const checksums = files.map(file => sha256(fs.readFileSync(file)) + '  ' + path.relative(path.resolve(directory, '..', '..'), file).replaceAll('\\', '/'));
fs.writeFileSync(path.join(outputDirectory, 'vacuum_charge_audit.sha256'), checksums.join('\n') + '\n');
process.stdout.write(summary);