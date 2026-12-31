"""Deterministic static plates and offline interaction checks, adapted from 12."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys
root=Path(__file__).resolve().parent
fig=root/'figures'
write='--write' in sys.argv
if write:fig.mkdir(exist_ok=True)
errors=[]
def check():
    assert not errors,errors
    bad=page.evaluate("""[...document.querySelectorAll('body,.box,button,.stat,td,th,select,.bits,.matrix')].filter(x=>x.scrollWidth>x.clientWidth+1).map(x=>[x.tagName,x.textContent.slice(0,35),x.scrollWidth,x.clientWidth])""")
    assert not bad,bad
def tab(i):
    page.locator('nav button').nth(i).click()
    check()
    assert page.evaluate('section')==i
def select(name,v):
    page.locator('#'+name).select_option(str(v))
    check()
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    page=browser.new_page(viewport=dict(width=1200,height=800))
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_default_timeout(4500)
    page.set_content((root/'atlas.html').read_text())
    page.evaluate('document.fonts.ready')
    check()
    for i,name in enumerate(["transport","paid","join","feedback","phase","leak","force","cycles","order"]):
        tab(i)
        assert page.evaluate("() => [...document.querySelectorAll('select')].every(x=>Number(x.value)===st[x.id])")
        page.evaluate('document.activeElement.blur();scrollTo(0,0)')
        page.mouse.move(1,1)
        png=page.screenshot(full_page=True,animations='disabled')
        path=fig/(name+'.png')
        if write:path.write_bytes(png)
        assert path.read_bytes()==png,name
        print(name,len(png),'bytes')

    result=page.evaluate("""() => {
      const check=(x,m)=>{if(!x)throw Error(m)}
      for(let i=0;i<512;i++){
        let x=P[i],y=walk(x),r=walk(y[5],[...A].reverse())
        check(y[5]===S.d[x]+64*T[x]&&r[5]===x&&h(x)===N.mask[i],"transport")
        let r0=y.slice(1).map((v,j)=>v^y[j]).filter(Boolean),k=r0.length,delta=r0.reduce((a,b)=>a^b,0);
        let pack=k?(k%2?[delta]:[r0[0],delta^r0[0]]):[];
        check(walk(y[5],pack).at(-1)===x&&dot(delta,576)===h(x)&&pack.length===D.clock.rows[k].reverse,"untimed inverse")
        check(y.slice(0,5).reduce((v,z,j)=>v+((z!==y[j+1])<<j),0)===N.trace[i],"hits")
        check(+(walk(S.d[x])[5]===x)===N.accepted[i],"erasure")
        const [t,q]=privateStep(T[x],N.key[i],N.reply[i])
        check(q===N.nextKey[i]&&t===T[S.d[x]]&&q===Q[S.d[x]],"private step")
        for(let {id,labels,next,future} of R){
          let c=D.circuits[id],s=x|64
          c.gates.forEach(([a,b],j)=>s|=dot(s,a)*dot(s,b)<<(j+7))
          check(c.out.reduce((v,k,j)=>v+(dot(k,s)<<j),0)===labels[x]&&labels[S.d[x]]===next[labels[x]],"circuit")
        }
      }
      for(let r of R){
        let seq=P.map(x=>r.labels[x]), words=P.map(()=>'')
        r.future.forEach((n,j)=>{
          words=words.map((w,i)=>w+seq[(i+j)%512])
          check(new Set(words).size===n,'history')
        })
        for(let b of R)
          check(collapse(P.map(x=>r.labels[x]+''+b.labels[x])).ok===r.compat.includes(b.id),'compatibility')
      }
      for(let a of S.determining)check(collapse(P.map(x=>a.map(k=>R[k-1].labels[x]).join(''))).known,'mask')
      let n=0
      for(let k=0;k<16;k++)for(let z=0;z<4;z++){
        let {edges,q,conflict,cycles}=graphCheck(k,z)
        check(edges.length===95&&cycles.length===11,"edges")
        if(conflict){
           n++;check(z!==0&&conflict.reduce((p,e)=>p^e[2],0)===1,"parity")
           check(conflict.every((e,i)=>e[1]===conflict[(i+1)%conflict.length][0]),"walk")
        }else check(edges.every(([x,y,t])=>(q[x]^q[y])===t),"colouring")
      }
      return n
    }""")
    print('PASS 512 phases, 8704 circuit rows, every history width, pairwise menus, 12 mask decoders')
    print('64 edge systems, odd closed walks',result)
    tab(0)
    select('phase',511)
    page.get_by_text('Erase tag',exact=True).click()
    page.get_by_text('Replace by E',exact=True).click()
    tab(1)
    for i in range(17):select('rec',i)
    tab(2)
    for item in ['All','Clear','Safe four','Reveal']:
        page.get_by_text(item,exact=True).click()
        check()
    page.get_by_text('9',exact=True).first.click()
    tab(3)
    for j in range(3):select('hint',j)
    for j in range(16):select('tag',j)
    tab(4)
    for j in [0,1,12,31,44]:select('history',j)
    tab(5)
    for j in range(6):select('actor',j)
    select('visit',2)
    for j in range(6):page.evaluate("v=>pick('bill',v)",j);check()
    tab(6)
    page.get_by_text('Healthy service',exact=True).click()
    tab(7)
    for i in range(16):select('edge',i)
    for j in range(4):select('flip',j)
    tab(8)
    for j in range(6):page.evaluate("v=>pick('phase',N.trace.findIndex(x=>pop(x)===v))",j);check()
    for width in [390,320,850]:
        page.set_viewport_size(dict(width=width,height=780))
        for i in range(9):tab(i)
    print('PASS browser actions, offline layout at 1200, 390, 320 and 850 px')
    browser.close()
