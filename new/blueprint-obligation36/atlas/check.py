"""Build and independently test the Blueprint 36 command explorer."""
from pathlib import Path
import os, argparse, shutil, json, html, itertools

root = Path(__file__).resolve().parent
rows = [22,41,73,134,97,146,148,104]
edges = ['AL','LA','AR','RA','LR','RL']

def eta(u,v):
    return sum((v & (1<<i | (row & ((1<<i)-1)))).bit_count() for i,row in enumerate(rows) if (u>>i)&1)%2

def b(u,v):
    return sum((row & v).bit_count() for i,row in enumerate(rows) if (u>>i)&1)%2

def step(state,command,inverse=False):
    assert command in edges
    u,v = [1 if x=='R' and len(state)==2 else 'ALR'.index(x) for x in command]
    a,o = state[u], state[v]
    hit = b(abs(a),abs(o))
    assert eta(abs(a),abs(a)) == 1
    z = o
    if hit:
        s = (a<0) ^ (o<0) ^ eta(abs(a),abs(o)) ^ int(inverse)
        z = (abs(a) ^ abs(o)) * (-1 if s else 1)
    return state[:v]+(z,)+state[v+1:],(a,o,hit,z)

def launch(tag):
    g = dict(E=1,U=14)[tag]
    return ((3,g),(3,g,g))

def run(tag,w):
    state = launch(tag)
    table = []
    for i,c in enumerate(w):
        pairs = [step(q,c) for q in state]
        new,obs = zip(*pairs)
        assert tuple(step(q,c,True)[0] for q in new)==state
        table.append((new,obs))
        state = new
    return table
def plate(cycle):
    t=run('E',cycle)
    ink='#102d40'; sea='#006556'; pale='#d8eee6'; orange='#9d3317'
    stroke='#c7d6d2'; mute='#49606c'
    a=['<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900" role="img"><title>A fourteen-turn return in bank E</title>']
    def text(x,y,s,k=22,c=ink,mid=False,f='sans-serif',w=400):
        a.append(f'<text x="{x}" y="{y}" text-anchor="{"middle" if mid else "start"}" font-size="{k}" font-family="{f}" font-weight="{w}" fill="{c}">{html.escape(str(s))}</text>')
    def rect(x,y,w,h,c,r=0):
        a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
    rect(0,0,1240,900,'#f7f6f0')
    text(50,51,'OBELISK   /   BLUEPRINT 36    ·    SIGNED CONTACTS IN BANK E',19,sea,w=700)
    rect(50,73,1140,2,stroke)
    text(50,137,'Every direction occurs. No reply reveals the split.',46,ink,f='serif')
    text(50,181,'In both installations A starts at +3. L and R start at +1, either sharing one resident or held separately.',21)
    rect(50,212,1140,102,ink,11)
    for j,(head,num) in enumerate([('COMMANDS',14),('EFFECTIVE TURNS',12),('HIDDEN GAPS',8),('UNMATCHED REPLIES',0)]):
        x=82+j*272
        text(x,248,head,16,'#8fe3ca',w=700)
        text(x,292,num,34,'white',f='monospace',w=600)
    for i,l in enumerate(['Turn','Command','Shared L = R','Split L','Split R','Replies']):
        text(55,364+i*47,l,19,mute,w=600 if i<2 else 400)
    for i,((s,q),obs) in enumerate(t):
        x=263+i*67
        text(x,364,i+1,18,mute,True)
        text(x,411,cycle[i],23,ink,True,'monospace',600)
        for j,v in enumerate([s[1],q[1],q[2]]):
            diff=v!=s[1];y=458+j*47
            rect(x-29,y-27,58,37,'#ffddc6' if diff else 'white',5)
            text(x,y,f'{v:+d}',20,orange if diff else ink,True,'monospace',600)
        rect(x-29,572,58,37,pale,5)
        text(x,599,'=' if obs[0]==obs[1] else '≠',23,sea,True,'monospace',700)
    text(54,646,'Amber marks a private difference after the command. Both signed states return at turns 6, 12 and 14.',21)
    rect(50,677,1140,175,'white',13)
    text(76,716,'Move LR immediately after AL',27,ink,f='serif')
    text(76,751,'L then addresses R before the return.',20)
    text(76,782,'The hit and the signed row now differ.',20,orange)
    text(76,820,'AL means A acts on L.',18,mute)
    for i,(h,l) in enumerate([('',''),('Actor',''),('Old',''),('Hit',''),('New','')]):
        if i:text(603+i*119,722,h,18,mute,True)
    for j,row in enumerate(run('E',['AL','LR'])[-1][1]):
        y=766+49*j
        text(522,y,['Shared','Split'][j],21,ink,w=600)
        for i,n in enumerate(row):
            text(722+i*119,y,n if i==2 else f'{n:+d}',23,orange if i else ink,True,'monospace',600)
    return '\n'.join(a+['</svg>',''])

def browser(files,cycle,shots):
    from playwright.sync_api import sync_playwright
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        q=b.new_page()
        errors=[]
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda r:errors.append(r.url))
        q.set_default_timeout(10000)
        q.set_content(files['index.html'])
        for tag in 'EU':
            words=list(itertools.product(edges,repeat=4))+[cycle,cycle*2]
            actual=json.loads(q.evaluate("""([tag,words])=>JSON.stringify(words.map(w=>{
                let T=simulate(tag,w),x=T.at(-1).state
                for(let i=w.length-1;i>=0;i--){
                    x=x.map(z=>apply(z,w[i],true).state)
                    if(!same(x,T[i].state))throw Error('incorrect inverse')
                }
                return T.slice(1).map(d=>[d.state,d.row])
            }))""",[tag,words]))
            expected=[run(tag,w) for w in words]
            assert actual==json.loads(json.dumps(expected)),tag
        if shots:shots.mkdir(exist_ok=True,parents=True)
        for width in (320,390,768,1280):
            q.set_viewport_size(dict(width=width,height=960))
            q.select_option('#bank','E')
            q.click('#cycle')
            assert 'differs at R' in q.inner_text('#status')
            if shots and width in [390,1280]:q.screenshot(path=shots/f'view{width}.png',full_page=True)
            q.click('#finish')
            assert 'cycle can repeat' in q.inner_text('#status')
            assert q.locator('#stats b').all_text_contents()==['6 / 6','8','12 / 12','0']
            q.click('#rewind')
            assert 'Inverse verified for 14' in q.inner_text('#status')
            q.select_option('#bank','U')
            q.click('#next')
            assert '−13' in q.inner_text('#s')
            q.click('#expose')
            assert 'visible difference at turn 2' in q.inner_text('#status')
            q.click('#undo')
            assert 'differs at R' in q.inner_text('#status')
            q.click('#double');q.click('#finish')
            assert q.locator('#stats b').all_text_contents()==['6 / 6','16','24 / 24','0']
            q.fill('#edit','LL');q.click('#manual button')
            assert 'unchanged' in q.inner_text('#err')
            q.fill('#edit','ar, rl');q.click('#manual button')
            q.click('#finish');q.click('#ledger summary')
            assert 'visible difference at turn 2' in q.inner_text('#status')
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),width
        q.set_viewport_size(dict(width=1240,height=900))
        q.set_content('<style>body{margin:0}</style>'+files['return.svg'])
        assert q.evaluate('''()=>Array.from(document.querySelectorAll("text")).every(t=>{let r=t.getBoundingClientRect();return r.x>=0&&r.right<=1240&&r.bottom<=900})''')
        if shots:q.screenshot(path=shots/'plate.png')
        assert not errors,errors
        b.close()
        print('Two banks, 2596 signed traces and inverses, four widths and vector plate passed.')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--write',action='store_true')
    p.add_argument('--shots',type=Path)
    opts=p.parse_args()
    cycle=json.loads((root/'../generated/lasso.json').read_text())['cycle']
    assert len(cycle)==14 and set(cycle)==set(edges)
    assert all(cycle[i]!=cycle[i-1] for i in range(len(cycle)))
    for tag in 'EU':
        data=run(tag,cycle)
        assert all(l==r for _,(l,r) in data)
        assert [data[k][0] for k in (5,11,13)]==[launch(tag)]*3
        assert sum(z[0][2] for _,z in data)==12
        assert sum(int((s[0],s[1],s[1])!=r) for (s,r),_ in data)==8
        d=run(tag,['AL','LR'])
        assert [x[2] for x in d[-1][1]]==[0,1]
    src=(root/'page.html').read_text()
    files={'index.html':src.replace('DATA_JSON',json.dumps(dict(rows=rows,cycle=cycle),separators=(',',':'))),
           'return.svg':plate(cycle)}
    for k,v in files.items():
        if opts.write:(root/k).write_text(v)
        assert (root/k).read_text()==v,k
    print('Matched command explorer and return plate for E and U.')
    if opts.browser:browser(files,cycle,opts.shots)
