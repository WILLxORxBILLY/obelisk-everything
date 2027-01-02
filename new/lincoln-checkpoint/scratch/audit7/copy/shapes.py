import itertools, sys
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit7/copy/one.py').read().split("if __name__")[0])
prs=list(itertools.combinations(range(4),2)); cls={}
for k in range(7):
    for E in itertools.combinations(prs,k):
        if rank(frame(4,E),4)<4: continue
        key=min(tuple(sorted(tuple(sorted((p[i],p[j]))) for i,j in E)) for p in itertools.permutations(range(4))); cls.setdefault(key,[]).append(E)
shapes=sorted(cls)
if __name__=='__main__':
    if len(sys.argv)<2: print(len(shapes),[(s,len(cls[s]),'joined' if joined(4,s) else 'separate') for s in shapes]); sys.exit()
    s=shapes[int(sys.argv[1])]; r=run(4,s,int(sys.argv[2])); print(s,'tables of this shape',len(cls[s]),'joined' if joined(4,s) else 'two separate pairs','| questions',r[0],'of 32768 | acts',r[1],'| by length',r[2],'| finished' if r[3] or r[0]==32768 else '| stopped at cap')
