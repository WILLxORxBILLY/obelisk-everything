from source import *
import numpy as np

def repair(X):
 # Nested, saturating uniform ADC over [-1,1].
 Y=np.clip((X+2**18)//2**14,0,31)
 counts=[]
 for b in range(2,6):
  a,index,c=np.unique(Y>>(5-b),axis=0,return_inverse=True,return_counts=True)
  counts.append(len(a))
  if b==4:ix=np.where(c[index]>1)[0]
 assert counts==[53473,137242,138239,138240] and len(ix)==2
 bits=(Y[ix]%2).T.tolist()
 req=dict(op='finite',input=dict(records=[0,0],targets=[0,1],probes=bits))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==1
 k=reply['repair']['probes'][0]
 assert len(set(bits[k]))==2
 codes=np.column_stack((Y//2,Y[:,k]%2))
 assert len(np.unique(codes,axis=0))==len(X)
 (data/'adc.json').write_text(json.dumps(dict(counts=counts,ids=ix.tolist(),levels=Y[ix].tolist(),request=req,reply=reply),indent=1)+'\n')
 h=['model Repair { case 2 }','read same = [0,0]','read label = [0,1]','read extra = '+vec(bits[k])]
 checks('Repair',h,[(False,'covers([same],label)'),(True,'derive([same,extra],label)')])
 print('ADC',counts,k)
