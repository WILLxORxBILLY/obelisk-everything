import sys,re,html
t=sys.stdin.read()
out=[]
for m in re.finditer(r"<h([1-4])[^>]*>(.*?)</h\1>",t,re.S):
    h=re.sub(r"<[^>]+>"," ",m.group(2)); h=html.unescape(" ".join(h.split()))
    after=re.sub(r"<[^>]+>"," ",t[m.end():m.end()+600]); after=html.unescape(" ".join(after.split()))[:110]
    out.append(h+"  ||  "+after)
print("\n".join(out))
