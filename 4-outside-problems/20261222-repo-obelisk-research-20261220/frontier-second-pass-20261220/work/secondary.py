import urllib.parse as u,json,subprocess,csv,time,os
from pathlib import Path as P
qs={
'Authors':['creators.name:"Kornstein, Maximilian"'],
'S1':['"channel resolvability" AND quantum','"2306.12416"','"resolvability" AND "capacity" AND "quantum"'],
'S2':['"sandwiched" AND "reference" AND "Renyi"','"nonadditivity" AND "Rényi"','"pinching" AND "Schatten"'],
'01':['"Wyner" AND "parity"','"Wyner" AND "common information"'],
'02':['"linear constraint systems" AND ("Pauli" OR "operator")','"Pauli" AND "dimension gap"','"nonlocal game" AND "Pauli"'],
'03':['"phase retrieval" AND "quadratic" AND "real"'],
'04':['"spectral diameter" AND "Fisher"','"Fisher information" AND "commutator" AND "Gaussian"'],
'05-14':['"quadrics" AND "Pauli"','"syzygetic" AND "tetrads"'],
'06':['"anticommuting" AND "shift" AND "dimension"'],
'07':['"four messages" AND "feedback"','"noisy queries" AND "adaptive"'],
'08':['"Hadamard" AND "simplex" AND "cube"'],
'09':['"binary symplectic" AND "blocking"','"supersaturation" AND "quadric"','"parity" AND "bipartite" AND "margins"'],
'10':['"lumping" AND "affine" AND "observability"'],
'11':['"reversible" AND "automaton" AND "prediction"'],
'12':['"higher-order interactions" AND "identifiability"'],
'13':['"GHZ" AND "communication" AND "simulation"','"GHZ" AND "reuse"'],
'15':['"hemispherical transform"'],
'16':['"Clifford" AND "hypercontractivity"','"fermionic" AND "Harper"','"Hamiltonian cycle" AND "multiplicative complexity"'],
'S3':['"Majorana" AND "compression" AND "memory"'],
'S4':['"quadratic" AND "Bell sampling"'],
'S6':['"multi-entropy" AND "fermionic"','"genuine multi-entropy"','"Gaussian" AND "multi-entropy"'],
'S7':['"dimension witness" AND "classical memory"'],
'S8':['"Sibson" AND "chain rule"','"2405.08352"','"Sibson" AND "mutual information"'],
'S9':['"UDP" AND "UDA" AND "Pauli"'],
'S10':['"fermionic magic"','"fermionic" AND "convolution" AND "Gaussian"'],
'S11':['"anticommutation graph"','"commutation index" AND "Pauli"','"Hastings" AND "Lovász" AND "theta"'],
'S12':['"stabilizer" AND "readout" AND "affine"'],
'S13':['"quantum walk" AND "confinement" AND "monitored"'],
'S14':['"2609.19250"','"self-dual CSS"'],
'M02':['"Borromean" AND "gauging"'],
'M10':['"24-cell" AND "contextuality"'],
'M11':['"C4" AND "Helix" AND "Pauli"'],
'M13':['"twisted" AND "gauging" AND "fusion"'],
'M15':['"zesting" AND "crossed"'],
'Extra':['"primitive" AND "KMS" AND "regularity"','"phantom codes" AND "CSS"','"four anticommuting" AND "self-testing"']}
def get(url):
 r=subprocess.run(['curl','-LsS','--max-time','19','-w','\n%{http_code}',url],capture_output=True)
 t,c=r.stdout.decode(errors='replace').rsplit('\n',1)
 try:return json.loads(t),int(c)
 except:return {},int(c)
with open('Deposits.csv','w') as fp, open('DepositQueries.csv','w') as fq:
 w=csv.writer(fp);v=csv.writer(fq);w.writerow(['route','query','doi','registered','authors','title','description']);v.writerow(['route','query','url','http','matching records','read'])
 for k,queries in qs.items():
  for q in queries:
   url='https://api.datacite.org/dois?'+u.urlencode({'query':q,'page[size]':100,'sort':'-created'})
   obj,code=get(url);data=obj.get('data',[]);v.writerow([k,q,url,code,obj.get('meta',{}).get('total'),len(data)]);fq.flush()
   print(k,code,len(data),q,flush=True)
   for y in data:
    a=y['attributes'];w.writerow([k,q,'https://doi.org/'+y['id'],a.get('registered'),' and '.join(z['name'] for z in a['creators'][:5]),a['titles'][0]['title'],' '.join(z['description'] for z in a['descriptions'])[:3500]])
   fp.flush();time.sleep(.38)
   if code==429:break
