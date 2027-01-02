"""Check one complete power-up UART capture. Never invent missing events."""
import json,re,sys
from pathlib import Path
def word(n,d,h):
    return sum(b<<k for k,b in enumerate([n,d,n^d,h^n,h^d,h^n^d,h]))
live={word(n,d,0) for n in range(2) for d in range(2)}
pending={word(0,0,1),word(1,1,1)}
empty=word(0,1,1)
legal=live|pending|{empty}
def require(test,reason):
    if not test:raise ValueError(reason)
def inspect(lines):
    pulses=[];state=[];correct=[];factory=None;rep=None
    for line in lines:
        if line.startswith('P'):
            require(re.fullmatch('P[0-9A-F]{22}',line),line)
            addr=int(line[1:3],16)
            low,high,vmin,vmax,off=[int(line[i:i+4],16) for i in range(3,23,4)]
            require(addr<14 and 26<=low<=high<=43 and 955<=vmin<=vmax<=975 and off<=4,line)
            pulses.append((addr,low,high,vmin,vmax,off))
            continue
        require(re.fullmatch('[BCVNSRX][0-9A-F]{2}',line),'fault or unknown event '+line)
        tag,v=line[0],int(line[1:],16)
        if tag=='B':
            if v==0:
                require(factory is None and not state,line);factory=[]
            else:
                require(v==1 and factory is not None and factory==[(word(int(u>=6),int(u>=6)^(u&1),0)) for u in range(8)],line)
                require(correct==[1<<k for k in range(7)],'incomplete challenge')
                factory=True
        if tag=='C':
            require(v in [1<<k for k in range(7)] and rep is None,line)
            rep=v
        if tag=='V':
            require(rep is not None and v in legal,line)
            correct.append(rep);rep=None
        if tag=='N':require(v in pending,line)
        if tag=='R':
            require(v in live,line)
            if isinstance(factory,list):factory.append(v)
        if tag=='S':require(v in legal,line)
        if tag=='X':require(v==0,line)
        state.append(line)
    require(rep is None and not isinstance(factory,list) and state and state[-1][0] in 'SXNV','incomplete')
    require(lines[-1]==state[-1],'trailing pulse')
    return dict(pulses=len(pulses),addresses=sorted({p[0] for p in pulses}),repairs=len(correct),
       commissioned=bool(factory),last=state[-1],current_range_counts=[min(p[1] for p in pulses),max(p[2] for p in pulses)] if pulses else [])
if __name__=='__main__':
    print(json.dumps(inspect(Path(sys.argv[1]).read_text().splitlines()),indent=2))
