from page import *
k,n,h=sys.argv[1:];n=int(n);a=pages(k);s=a[n-1]
print(s[:len(s)//2]if h=='1'else s[len(s)//2:]);print(f'END {n}/{len(a)} half {h} {digest(s)}')
Path('reads/'+k+'-'+str(n)+'-'+h).write_text(digest(s))
