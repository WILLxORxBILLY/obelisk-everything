import sys
from pathlib import Path
n=sys.argv[1];s=Path('src/'+n).read_text()
i=int(sys.argv[2]) if len(sys.argv)>2 else 0
print(n,i,'of',(len(s)+39999)//40000,'zero based',len(s))
print(s[i*40000:(i+1)*40000])
print('End of chunk',i)
