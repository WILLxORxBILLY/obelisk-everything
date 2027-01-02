def pc(x): return bin(x).count('1')
def mk(n,mask,pairs):
    adj=[0]*n
    for k,(i,j) in enumerate(pairs):
        if mask>>k&1: adj[i]|=1<<j; adj[j]|=1<<i
    N=1<<n; img=[0]*N
    for u in range(1,N):
        l=u&-u; img[u]=img[u^l]^adj[l.bit_length()-1]
    return img
def act(img,w,y):
    for i in w:
        if pc(img[1<<i]&y)&1: y^=1<<i
    return y
