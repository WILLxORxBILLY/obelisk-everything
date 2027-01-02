from roots import *
r=sorted(int(v) for v,t in json.load(open('../discovery-37/routes.json')).items() if not t[1])
def walk(w):
    R=[(v,0) for v in r]
    for i in w:
        a=1<<int(i)
        R=[(T(a,v),s^(B(a,v)&coc(a,v))) for v,s in R]
    return tuple(R)
base=walk('')
def search():
    n=0
    for w in open('evidence/tour16').read().splitlines():
        for a in range(8):
            for i in range(len(w)+1):
                n+=1
                z=w[:i]+str(a)*2+w[i:]
                if walk(z)==base:return z,n
    raise AssertionError
if __name__=='__main__':
    z,n=search()
    print(z)
    print('trials',n,file=sys.stderr)
