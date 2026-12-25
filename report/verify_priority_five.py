"""Small independent arithmetic checks; no claim of full physical closure."""
from fractions import Fraction as F
from pathlib import Path
import hashlib
import json

physics = Path(__file__).resolve().parents[2]
folder = physics / 'updates/1610C_2026-12-11_S_interval_dp_checkpointed'
d = json.loads((folder / 'RESULT_interval_tube_fixed.json').read_text())
scale = int(d['scale'])
tube = F(int(d['tube_failure_upper_numerator']), int(d['tube_failure_upper_denominator']))
assert tube == 1-F(int(d['success_lower_integer']), scale)
hub = F.from_float(float(d['hub_upper_binary64']))
hubfile = physics / 'updates/1545_2026-11-30_S_hub_coarse_interval/RESULT_N60_90_240.json'
assert hub == F.from_float(float(json.loads(hubfile.read_text())['upper_binary64']))
combined = tube+2*hub
assert combined == F(int(d['combined_upper_numerator']),int(d['combined_upper_denominator']))
margin = F(1543,10000)-combined
assert margin > 0
assert margin == F(int(d['strict_margin_numerator']),int(d['strict_margin_denominator']))
hash_results = {}
for line in (folder/'SHA256SUMS.txt').read_text().splitlines():
    if not line.strip(): continue
    digest, name = line.split(' *',1)
    hash_results[name] = hashlib.sha256((folder/name).read_bytes()).hexdigest() == digest

# theta swaps two equal-weight states; an antisymmetric real observable.
q = F(1,49)*(-1)*1 + F(1,49)*1*(-1)
assert q == -F(2,49)

# Necessary correction size from s2(Y)<=||E|| and s1(Y)<=s1(Y0)+||E||.
ratio = F(6,100)  # illustrative ratio explicitly used in 1757C, not new data
relative_min = ratio/(1+ratio)
assert relative_min == F(3,53)

# Finite induced Wilson lower coefficient: both triangle orientations.
kappa, m2, degree = F(1,4), F(1), 30
coefficient = 2*kappa**3/(m2+degree)**3
assert coefficient == F(1,953312)

# log Z=2z cos(2 pi t a) has -second derivative=8 pi^2 z a^2.
# Signed activity sum is 2z a^2: coefficient is 4 pi^2, not 2 pi^2.
assert F(8,2) == 4
out = {'S_final_arithmetic':'PASS', 'S_margin':str(margin),
       'S_source_hashes':hash_results, 'full_DP_replay':False,
       'reflection_antisymmetric_witness':str(q),
       'rank1_relative_correction_necessary':str(relative_min),
       'finite_Wilson_example_coefficient':str(coefficient),
       'signed_activity_curvature_coefficient_in_pi_squared':4}
print(json.dumps(out,indent=2))
if not all(hash_results.values()): raise SystemExit(2)
