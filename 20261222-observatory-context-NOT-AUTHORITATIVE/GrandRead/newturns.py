from inventory import *
from downloads.primary import Q,read,claudes,numbered
records={}
def save(k,name,s):
 s=protect(s)
 assert not sensitive.search(s)
 P('history/'+k).write_text(s)
 records[k]=[name,len(s),sha(s)]
for i in [4,5,6,7,8,9,10,11,12,13,14,15,18,19,20,21,24,30,31,34]:
 save('D'+str(i),Q[i],read(Q[i]).decode())
for j,a,m in claudes():
 if not any('obelisk'in x[1].lower()for x in m):continue
 save('C'+str(j),a['name'],'\n'.join(f'{n} {r} {s}'for n,(r,s)in enumerate(m,1)))
for i,n in enumerate(['session-export-1794528621215.zip','session-export-1796623683070.zip'],1):
 save('E'+str(i),n,'\n'.join(f'{j} {r} {s}'for j,r,s in numbered(n)))
P('downloads/extra.json').write_text(json.dumps(records,indent=1))
p=P.home()/'Developer/turn-master-1/history/STEERING_SESSION/record/transcript_verbatim.md'
save('D35',str(p),p.read_text())
P('downloads/extra.json').write_text(json.dumps(records,indent=1))
