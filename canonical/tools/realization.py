"""Evaluate Core LI as a full real matrix, keeping the scalar of every signed word."""
import json,subprocess as sp
from acquisition import linear, parity
from joint import forms, CORE, require

def run(chart,entry):
    table=forms[chart]
    z,word=entry['z'],entry['word']
    # J(a,b) sends basis t to t+b with sign B(a,t).
    steps=[]
    for axis in word:
        a,b=axis&255,axis>>8
        f=linear(table,a)
        require(parity(f&b)==1,'uncharged quarter')
        steps.append([(i^b,-1 if parity(f&i) else 1) for i in range(256)])
    require(len(word)%2==0,'expected even length')
    scale=1<<(len(word)//2)
    inv={linear(forms['E'],i):i for i in range(256)}
    def target(x):
        return x if chart=='E' else inv[linear(forms['U'],x)]
    for i in range(8):
        for j in range(8):
            a,b=1<<i,1<<j
            require(parity(linear(table,target(a))&target(b))==parity(linear(table,a)&b),
                    'permutation does not preserve pairing')
    require({target(t) for t in range(256)}==set(range(256)),'not invertible')
    columns=[]
    for x in range(256):
        y=[0]*256
        y[x]=1
        for step in steps:
            out=y.copy()
            for k,(j,s) in enumerate(step):
                out[j]+=s*y[k]
            y=out
        nz=[(j,n) for j,n in enumerate(y) if n]
        require(len(nz)==1 and abs(nz[0][1])==scale,'nonmonomial')
        j,n=nz[0]
        columns.append((j^target(x),n//scale))
    require(columns==[(0,1)]*256,'permutation or scalar mismatch')
    print(z,chart,len(steps),'positive quarters, 256 exact columns, scalar +1')

if __name__=='__main__':
    data=json.loads(sp.check_output(['node','--permission','--disable-proto=throw',CORE/'core51-signed-selector.js']))
    require([(d['z'],len(d['word'])) for d in data]==[(15,120),(63,86)],'words')
    for entry in data:
        for chart in 'EU':
            run(chart,entry)
