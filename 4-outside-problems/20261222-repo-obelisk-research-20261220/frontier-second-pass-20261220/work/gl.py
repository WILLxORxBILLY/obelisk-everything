from scans import *
rows=list(map(json.loads,open('work/gitlab.jsonl')));seen={x['sha'] for x in table(old/'gitlab.csv')};seen|={x['sha'] for x in table(old/'remote.csv')};seen|={x['sha'] for x in table(old/'branch-delta.csv')}
f,w=rowsout=open('GitLab.csv','w'),None
w=csv.writer(f);w.writerow(['branch','commit','entries','screened','new blobs']);g,v=open('GitLabDelta.csv','w'),None
v=csv.writer(g);v.writerow(['branch','commit','path','sha'])
for b,z,n,a in rows:
 new=0
 for k,p in a:
  if k not in seen:v.writerow([b,z,p,k]);new+=1;seen.add(k)
 w.writerow([b,z,n,len(a),new])
