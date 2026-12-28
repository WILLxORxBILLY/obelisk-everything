from proof import *
p=root.parent/'open-probs-filed/P02-c4-helix-paulis-ext/CarbonHelixProbe.lean'
s=p.read_text().splitlines(True)
for i,(l,r) in enumerate([(0,909),(909,1843),(1843,2474),(2474,9382),(9382,len(s))]):
 q=root/('Large'+str(i)+'.lean')
 b=('import Large'+str(i-1)+'\n'+''.join(s[2:4]+s[33:36])) if i else ''
 e='\nend CarbonHelixStudy\n' if i<4 else ''
 if i<int(sys.argv[1]):continue
 q.write_text(b+''.join(s[l:r])+e)
 if run('Big',q,900):break
