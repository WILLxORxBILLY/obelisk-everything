import hashlib,sys
from pathlib import Path
def pages(k):
 s=Path('history/'+str(k)).read_text()
 a=[];size=45000 if str(k)in ("9","12","13")else 34000
 while s:
  n=min(size,len(s))
  if len(s)>n and s.rfind('\n',size-6500,n)>0:n=s.rfind('\n',size-6500,n)+1
  a.append(s[:n]);s=s[n:]
 return a
def digest(s):return hashlib.sha256(s.encode()).hexdigest()[:8]
if __name__=='__main__':
 k,n=sys.argv[1:];n=int(n);a=pages(k);s=a[n-1]
 print(f'PAGE {n}/{len(a)} — {k}')
 print(s);print(f'END {n}/{len(a)} {digest(s)}')
 Path('reads/'+k+'-'+str(n)).write_text(digest(s))
