from pathlib import Path
import json,base64,struct,math
home=Path(__file__).resolve().parent
g=home.parent/'generated'
def data():
    j=lambda name:json.loads((g/(name+'.json')).read_text())
    d=j('arithmetic')
    Y=struct.unpack('<8192Q',(g/'derived.bin').read_bytes())
    d.update(f=j('sender'),keys=[k for k in range(1024) if any(z!=k<<48 for z in Y[8*k:8*k+8])],roots=j('grammar')['roots'],B=j('grammar')['form'],net=j('Packet'),routes=j('../context/routes'),scale=[list(map(int,r.split(','))) for r in (g/'scale.csv').read_text().splitlines()[1:]])
    for b in 'EU':d[b]=base64.b64encode((g/('program'+b+'.bin')).read_bytes()).decode()
    return d
ink='#15354b';teal='#00786c';red='#bb4526'
def t(x,y,s,n=22,c=ink):
    return f'<text x="{x}" y="{y}" font-size="{n}" fill="{c}">{s}</text>'
def head(label,title):
    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1240 900" width="1240" height="900" style="max-width:100%;height:auto" font-family="DejaVu Sans,sans-serif"><rect width="1240" height="900" fill="#faf8f1"/>'+t(50,58,'OBELISK    /    BLUEPRINT 33      +      '+label,20,teal)+t(50,120,title,42)
def charts():
    d=data()
    s=head('02    •    REUSE','The memory price of reversible correction')
    s+=t(50,163,'Exposed handoff bits  /  log₂ scales  •  1,848 live packets  •  at most one new flip per round')
    for y in range(4,17,3):
        a=434-(y-3)*27
        s+=f'<path d="M90 {a} h1080" stroke="#b7c6c1"/>'+t(5,a+5,str(2**y),17)
    # Move header above graph by translating the plot.
    start=s.index('<path')
    s=s[:start]+'<g transform="translate(0,105)">'+s[start:]
    for col,c,w in [(1,ink,7),(2,teal,3)]:
        dots=' '.join(f'{90+90*math.log2(r[0]):.2f},{434-27*math.log2(r[col]/8):.2f}' for r in d['scale'])
        s+=f'<polyline points="{dots}" stroke="{c}" fill="none" stroke-width="{w}"/>'
    for x in range(0,13,2):s+=t(80+x*90,458,str(2**x),20)
    s+='<circle id="cursor" cx="232.65" cy="389.62" r="10" fill="#bb4526"/></g>'
    s+=t(90,610,'Handoff number',19)+t(410,610,'Thick line  /  packing floor',19)+t(806,610,'Thin line  /  sufficient width',19,teal)
    for i,k in enumerate([1,2,3,10,100,1000,4096]):
        x=60+163*i
        _,l,h,gap,*_=d['scale'][k-1]
        s+=t(x,690,'Round '+str(k),19)+t(x,738,f'{l}–{h}' if gap else str(l),22,teal)+t(x,782,'Gap '+str(gap),18,red)
    s+=t(60,859,'Each stored bit is exposed again. A separate protected history would change the cost model.',20)+'</svg>'
    d['plot']=s
    p=head('01    •    TRANSPORT','A reversible handoff keeps its own error')
    p+=t(50,175,'Root key 5  →  label 184  +  request 0  →  15 scalar reads  •  position 0 flipped')
    for row,(name,w) in enumerate([('Received',16569),('Returned',9560),('Reversed',16569)]):
        y=258+110*row;p+=t(50,y,name,24)
        for i in range(15):
            x=214+i*55
            c=red if not i else (teal if i>=11 else ink)
            p+=f'<rect x="{x}" y="{y-35}" width="48" height="50" rx="7" fill="{c}"/>'+t(x+16,y,str(w>>i&1),24,'white')
        p+=t(1070,y,str(w),28)
    p+=t(54,540,'Fault retained',20,red)+t(280,540,'Data 0–10   •   least significant first',20)+t(819,540,'Checks 11–14',20,teal)
    p+=t(50,620,'Return request 5 brings the supplied C3 triple into play',30)
    for i,b in enumerate('EU'):
        row=d['routes'][b][5];x=55+575*i
        p+=t(x,677,b+'    /    '+'  ·  '.join(map(str,row['grades']))+'    →    '+'  ·  '.join(('−' if s else '+')+str(z) for s,z in zip(row['signs'],row['local'])),26,teal)
        p+=t(x,737,f'{(len(base64.b64decode(d[b]))-36)//4:,} turns each way    /    1,922 slots',21)
    p+=t(50,842,'Signed rails require an ordered reference. The packet alone cannot authenticate the supplied triple.',20)+'</svg>'
    return {'index.html':(home/'page.html').read_text().replace('DATA',json.dumps(d,separators=(',',':'))),'return.svg':p,'memory.svg':s}
if __name__=='__main__':
    for f,s in charts().items():(home/f).write_text(s)
