from pathlib import Path
from fractions import Fraction as Q
import hashlib,json
here=Path(__file__).resolve().parent

cert=json.loads((here/"green_schwarz_rank_certificate.json").read_text(encoding="utf-8"))



manifest=json.loads((here/"source_hashes.json").read_text(encoding="utf-8"))
for filename,key in (("extract_selected_rows.cjs","extractor_sha256"),
                     ("cycle_valid.cjs","cycle_validator_sha256"),
                     ("selected_wrapping_parameters.json","selected_parameters_sha256")):
    assert hashlib.sha256((here/filename).read_bytes()).hexdigest()==manifest[key]
repository=here.parents[1]
for path_key,hash_key in (("published_scanner_path","published_scanner_sha256"),
                          ("published_cycle_validator_path","published_cycle_validator_sha256")):
    source=repository/manifest[path_key]
    if source.exists():
        assert hashlib.sha256(source.read_bytes()).hexdigest()==manifest[hash_key]
params=json.loads((here/"selected_wrapping_parameters.json").read_text(encoding="utf-8"))
assert len(params)==len(cert["rows"])==76
universal_minors=[]
for i,(p,row) in enumerate(zip(params,cert["rows"]),1):
    assert row["row"]=="V"+str(i) and row["parameters"]==p
    e=Q(int(p["e"])); b1=Q(str(p["b1"])); b2=Q(str(p["b2"]))
    r=Q(p["r"])
    na2,nb1,nc1,nd2=(Q(int(p[k])) for k in ("na2","nb1","nc1","nd2"))
    M=[
      [Q(0),Q(0),Q(0),Q(0)],
      [Q(0),-2*e*b1/b2,Q(0),Q(0)],
      [3*e*b2/(b1*r),Q(0),Q(0),-e*b2/(b1*r)],
      [3*na2/(2*b1),3*r*nb1/b2,nc1/b2,3*r*nd2/(2*b1)]
    ]
    D=Q(row["common_denominator"])
    assert [[int(D*x) for x in rr] for rr in M]==row["integer_matrix"]
    assert all(sum(x*y for x,y in zip(rr,(1,0,-3,3)))==0 for rr in row["integer_matrix"])
    assert b2*(na2+3*r*nd2)==2*b1*nc1
    assert nc1!=0
    minor=6*nc1/(r*b2)
    A=row["integer_matrix"]
    direct=A[1][1]*(-A[2][0]*A[3][2])
    assert Q(direct)==D**3*minor
    assert direct!=0
    w=row["nonzero_3x3_minor"]
    assert len(w["rows"])==len(w["columns"])==3
    sub=[[A[r][c] for c in w["columns"]] for r in w["rows"]]
    a,b,c=sub
    determinant=a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
    assert determinant==w["determinant"]!=0
    universal_minors.append(minor)
print("PASS: 76/76 rational matrices; My=0; universal minor 6 nc1/(r b2) nonzero")
print("nc1_values",sorted(set(p["nc1"] for p in params)))
print("minor_range",str(min(universal_minors)),str(max(universal_minors)))
print("certificate_sha256",hashlib.sha256((here/"green_schwarz_rank_certificate.json").read_bytes()).hexdigest())
