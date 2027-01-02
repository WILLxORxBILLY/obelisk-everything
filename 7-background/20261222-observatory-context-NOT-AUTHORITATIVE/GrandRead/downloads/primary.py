from downloads.exports import *
from downloads.listing import d,a
from io import BytesIO
def read(p):
 x,*y=p.split('::')
 if not y:return (H/p).read_bytes()
 z=get(x)
 for m in y[:-1]:z=zipfile.ZipFile(BytesIO(z.read(m)))
 return z.read(y[-1])
Q=[p for h,p in d.items()if re.search(r'(transcript_verbatim\.md|/transcript\.md|conversation\.md|/transcript\.txt)$',p,re.I)]
if __name__=='__main__':
 for j,p in enumerate(Q):
  b=read(p);print(j,len(b)//1000,p.split('::')[0][:22],p.split('/')[-3:-1][-1:] or '',b[:80].decode(errors='replace').replace('\n',' ')[:46])
