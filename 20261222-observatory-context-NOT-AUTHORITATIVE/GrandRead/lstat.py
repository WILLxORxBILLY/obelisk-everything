from inventory import *
L=json.load(open('letta-scan.json'));allrows=[]
for k,(p,i,rows)in L.items():
 total=[sum(r[-1][a]for r in rows)for a in range(4)]
 both=[r for r in rows if sum(r[-1][:2])and r[-1][2]]
 if sum(total[:2]):allrows.append([k,i,len(rows),sum(r[3]for r in rows),*total,len(both)])
if __name__=='__main__':
 print(len(allrows),sum(1 for r in allrows if r[4]),sum(1 for r in allrows if r[8]),sum(r[3]for r in allrows))
 print('id prev n bytes lit mat idea admin both')
 for r in sorted(allrows,key=lambda r:-r[8])[:35]:print(*r)
