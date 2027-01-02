"""Build and verify the standalone Blueprint 35 reader and two vector plates."""
import argparse, os, shutil, json, html
from pathlib import Path
root=Path(__file__).resolve().parent
data={'B':[22,41,73,134,97,146,148,104],'E':[1<<i for i in range(8)],'U':[14,13,11,7,16,32,64,128]}
def b(x,y):
    return sum((y&row).bit_count() for i,row in enumerate(data['B']) if (x>>i)&1)%2
def turn(x,y):return y^x if b(x,y) else y
def plot(star):
    bg='#f7f6f0';ink='#102e41';sea='#066957';fire='#a0371c';teal='#81e6c6';grey='#496371';st='#b6c9c2';blue='#315a9a'
    title='How many cross contacts suffice?' if star else 'Can a delayed copy leave a trace?'
    a=['<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900" role="img"><title>'+title+'</title>']
    def txt(x,y,s,z=21,c=ink,anchor='start',font='sans-serif',w=400):
        a.append(f'<text x="{x}" y="{y}" font-family="{font}" font-weight="{w}" font-size="{z}" fill="{c}" text-anchor="{anchor}">{html.escape(str(s))}</text>')
    def rect(x,y,w,h,c,r=0):a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{c}"/>')
    def line(x,y,u,v,c=st,z=1):a.append(f'<path d="M{x} {y} L{u} {v}" stroke="{c}" stroke-width="{z}"/>')
    def dot(x,y,c,s):
        a.append(f'<circle cx="{x}" cy="{y}" r="29" fill="{c}"/>')
        txt(x,y+8,s,24,'white','middle','monospace',700)
    rect(0,0,1240,900,bg)
    txt(54,49,'OBELISK  /  BLUEPRINT 35    ·    '+('02    MULTIPLE ROLES' if star else '01    F18 CONTACT'),19,sea,w=700)
    line(54,71,1186,71);txt(54,129,title,50,font='serif')
    if not star:
        txt(54,171,'Original E grades 1 and 2 compare positively. Their product has grade 3. A pulse by 3 swaps 1 and 2.',22)
        rect(54,203,1132,139,ink,11)
        txt(83,245,'AT THE CROSS',17,teal,w=600)
        txt(83,290,'Tᵤ(v) = v ⊕ B(u,v)u',29,'white',font='monospace')
        txt(541,245,'EQUAL VIEWS',17,teal,w=600)
        txt(541,290,'T₂(2) = 2',29,'white',font='monospace')
        txt(856,245,'DIFFERENT VIEWS',17,teal,w=600)
        txt(856,290,'T₂(1) = 3',29,'white',font='monospace')
        txt(83,322,'The left value acts on the right. Each pair below gives the two grades visible at a cut.',19,'white')
        for x,s in [(54,'Installation'),(386,'Start'),(590,'Before cross'),(795,'After cross'),(986,'Finish'),(1134,'Bit')]:
            txt(x,397,s,19,grey,'start' if x==54 else 'middle',w=600)
        for j,(s,h) in enumerate([('One shared role',[2,2]),('Copies · both pulse first',[2,2]),('Copies · left pulses first',[2,1]),('Copies · right pulses first',[1,2])]):
            u,v=h
            post=[u,turn(u,v)]
            finish=[turn(3,post[0]) if u==1 else u,turn(3,post[1]) if v==1 else post[1]]
            r=449+j*67
            line(54,r-32,1186,r-32)
            txt(54,r+8,s,21)
            for cx,(x,y) in zip((386,590,795,986),([1,1],h,post,finish)):
                txt(cx,r+9,f'{x} / {y}',25,fire if y==3 else ink,'middle','monospace',600)
            val=1^b(3,finish[1])
            rect(1107,r-22,54,44,fire if val else sea,8);txt(1134,r+8,val,24,'white','middle','monospace',700)
        line(54,688,1186,688)
        txt(54,738,'Why the trace survives',34,font='serif')
        txt(54,780,'A late pulse cannot move grade 3 because B(3,3) = 0. The final bit is 1 ⊕ B(3,right).',22)
        txt(54,819,'The first two rows still agree. A cross can expose a mismatch only when it reaches the two roles in time.',21)
        txt(54,860,'The program supplies placement and order. A second cross can clear the bit.',18,sea,w=600)
    else:
        txt(54,171,'At a stable cut the centre acts once on each leaf. The marker pattern records all differences from it.',22)
        rect(54,201,1132,279,'white',9)
        s=[2,1,2,1,2,1];v=[s[0]]+[turn(s[0],z) for z in s[1:]]
        txt(790,250,'CAPTURE AT THE LEAVES',17,sea,w=700)
        txt(790,303,' '.join(str(1^b(3,z)) for z in v[1:]),38,fire,font='monospace',w=700)
        txt(790,350,'5 directed turns',21);txt(790,383,'5 final comparisons',21)
        txt(790,419,'0 extra capture roles',21)
        for i in range(1,6):
            x=145+(i-1)*132;clr=fire if v[i]==3 else sea
            line(409,263,x,360,clr,3)
            dot(x,360,clr,s[i]);txt(x,427,str(s[i])+' → '+str(v[i]),22,clr,'middle','monospace',600)
        dot(409,263,ink,2);txt(358,247,'Centre',18,grey,'end');txt(409,459,'Input grade → written grade   ·   Original E bank',17,grey,'middle')
        txt(54,534,'Minimum number of direct pair tests',32,font='serif')
        for j in range(2,11):
            x=115+(j-2)*126;h=14*(j-1)
            rect(x-32,714-h,64,h,sea,3)
            txt(x,705-h,j-1,20,ink,'middle','monospace',700);txt(x,746,j,20,grey,'middle')
        line(54,714,1186,714)
        txt(620,774,'Number of roles at a single stable cut',18,grey,'middle')
        txt(54,813,'Fewer than n − 1 edges leave a disconnected component. Flipping just that component is invisible.',21)
        txt(54,853,'The graph bound requires access to both endpoints. No comparison forces the cut itself.',19,sea,w=600)
    return '\n'.join(a+['</svg>',''])
def generate():
    return {'index.html':(root/'page.html').read_text().replace('BANKS_JSON',json.dumps(data,separators=(',',':'))),
            'contact.svg':plot(False),'star.svg':plot(True)}

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--write',action='store_true')
    p.add_argument('--shots',type=Path)
    o=p.parse_args()
    f=generate()
    for k,v in f.items():
        if o.write:(root/k).write_text(v)
        assert (root/k).read_text()==v,k
    count=0
    for tag in ['E','U']:
        for x in data[tag]:
            for y in data[tag]:
                if not b(x,y):continue
                count+=1;a=x^y
                for u in (x,y):
                    for v in (x,y):
                        d=turn(u,v)
                        assert (1^b(a,d))==(u!=v)
                        assert turn(u,d)==v and b(a,d)==b(a,turn(a,d))
    assert count==64
    print('Matched offline atlas and 2 plates. Verified 64 ordered openings, four joint cuts each.')
    if o.browser:
        from playwright.sync_api import sync_playwright
        with sync_playwright() as ps:
            ch=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
            q=ch.new_page()
            errors=[]
            q.on('pageerror',lambda e:errors.append(str(e)))
            q.on('request',lambda r:errors.append(r.url))
            q.set_default_timeout(6000)
            q.set_content(f['index.html'])
            assert not errors,errors
            q.evaluate("""()=>{
            for(let tag of ['E','U'])for(let [i,j,u,v] of pairList(tag)){
              for(let k of Object.keys(plans)){
                let s=play(u,u^v,k==='shared',plans[k]).at(-1)
                need(marker(u^v,s[1])===+['middle','reverse'].includes(k))
                for(let op of [...plans[k]].reverse())s=apply(s,op,u^v,k==='shared')
                need(s[0]===u&&s[1]===u)
              }
              for(let n=2;n<=10;n++)for(let w=0;w<(1<<n);w++){
                let a=u^v,src=Array.from({length:n},(_,i)=>(w>>i)&1?v:u)
                let vs=star(src,a)
                for(let i=1;i<n;i++){
                  let x=marker(a,vs[i])
                  need(x===((w^(w>>i))&1)&&x===marker(a,turn(a,vs[i])))
                }
                need(star(vs,a).join()===src.join())
              }
            }}""")
            print('Passed 448 schedules including inverse and 130816 star cuts with reversal.')
            if o.shots:o.shots.mkdir(exist_ok=True,parents=True)
            for width in [320,390,768,1280]:
                q.set_viewport_size(dict(width=width,height=920));q.click('#reset')
                assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
                if o.shots and width in [390,1280]:q.screenshot(path=o.shots/f'view{width}.png',full_page=True)
                q.select_option('#bank','U');q.select_option('#pair','39')
                q.click('#pR')
                assert q.locator('#grades strong').last.inner_text()=='1'
                q.click('#pC')
                assert q.locator('#grades strong').last.inner_text()=='0'
                q.click('#home')
                assert q.evaluate('state[0]===x&&state[1]===x')
                q.click('#end');q.select_option('#order','shared')
                assert q.locator('#grades strong').last.inner_text()=='0'
                q.select_option('#n','10');q.click('#mixed');q.click('#scatter');q.click('#scatter')
                assert q.inner_text('#bits')=='101010101'
                q.click('#restore')
                assert 'Inverse verified' in q.inner_text('#return')
                q.click('#none')
                assert q.inner_text('#bits')=='000000000'
                assert q.evaluate('document.documentElement.scrollWidth<=innerWidth')
            q.set_viewport_size(dict(width=1240,height=900))
            for name in ('contact.svg','star.svg'):
                q.set_content('<style>body{margin:0}</style>'+f[name])
                if o.shots:q.screenshot(path=o.shots/(name+'.png'))
                bad=q.evaluate('''()=>Array.from(document.querySelectorAll("text")).filter(t=>{let b=t.getBoundingClientRect();return b.x<0||b.right>1240||b.y<0||b.bottom>900}).map(t=>t.textContent)''')
                assert not bad,bad
            assert not errors,errors
            ch.close()
            print('Four viewports, inverse, overwritten marker, star pulse controls and offline plates passed.')
