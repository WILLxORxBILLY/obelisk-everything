"""Independent fixed-table offline checks. No server or network required."""
from pathlib import Path
import itertools,shutil
from playwright.sync_api import sync_playwright
base=Path(__file__).resolve().parent
states=range(64)
# Operations in the order used by the page, represented by actor and paired bit.
basis={0:(1,2),1:(2,1),2:(4,8),3:(8,4),4:(16,32),5:(32,16),8:(4,8),10:(16,32)}
def apply(x,k):
    a,b=basis[k]
    return x^a if x&b else 0 if k in (8,10) else x

def check_menu(p,c,e):
    allowed=[0,1,2,3,4,5]+([8] if c else [])+([10] if e else [])
    mask=3+(12 if c else 0)+(48 if e else 0)
    groups=[x&mask if x&3 else 0 for x in states]
    expected=len(set(groups))
    assert int(p.inner_text('#count'))==expected
    assert len(p.locator('.cells button').all_text_contents())==64
    classes=p.evaluate('groups.labels')
    for x in states:
        assert p.locator(f'[data-mask="{x}"]').text_content()==str(classes[x])
    # Independent shortest lengths by backward propagation from unequal displays.
    dist={(x,y):0 for x,y in itertools.product(states,repeat=2) if (x^y)&2}
    missing=set(itertools.product(states,repeat=2))-set(dist)
    depth=0
    while True:
        reachable={pair for pair in missing if any((apply(pair[0],k),apply(pair[1],k)) in dist for k in allowed)}
        if not reachable: break
        depth+=1
        dist.update(dict.fromkeys(reachable,depth));missing-=reachable
    paths=p.evaluate('masks.map(x=>masks.map(y=>shortest(x,y,actions)))')
    for x,y in itertools.product(states,repeat=2):
        path=paths[x][y]
        assert (path is None)==(classes[x]==classes[y])==(groups[x]==groups[y])==((x,y) in missing)
        if path is None:continue
        assert len(path)==dist[x,y]
        for k in path:
            assert k in allowed
            x,y=apply(x,k),apply(y,k)
        assert (x^y)&2
    k=2*int(c)+2*int(e)
    assert int(p.inner_text('#alternatives'))==2**k
    assert int(p.inner_text('#capacity'))==k+1
    assert int(p.inner_text('#cost'))==(k+1 if k else 0)
    data={}
    for x in range(2,64,4):
        word='1'
        for a in (([8,3,8] if c else [])+([10,5,10] if e else [])):
            x=apply(x,a)
            word+=str((x>>1)&1)
        data[word]=data.get(word,0)+1
    shown=dict(zip(p.locator('.tline code').all_text_contents(),map(int,p.locator('.tline span').all_text_contents())))
    assert len(shown)==k+1 and data==shown
    values=list(map(int,p.locator('#budgets span').all_text_contents()))
    caps={0:[1]*4,2:[3,4,4,4],4:[5,11,15,16]}[k]
    assert values==[z for i,m in enumerate(caps,1) for z in [i,m,3*m+1]]
    assert p.locator('#budgets .done').count()==2*(5-max(1,k))
    return expected

with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in (360,1120):
        p=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
        p.set_content((base/'index.html').read_text())
        assert p.inner_text('#word')=='produce(c) → turn(b)'
        p.click('#reveal')
        assert p.locator('#results tr:last-child small').all_text_contents()==['Miss · erased','Hit']
        p.click('#reveal')
        assert p.locator('#results tr:last-child b').all_text_contents()==['0','1']
        assert p.is_disabled('#reveal')
        p.click('#restart')
        assert p.locator('#results tr').count()==1
        counts=[]
        for c,e in [(False,False),(True,False),(True,True),(False,True)]:
            p.set_checked('#c',c);p.set_checked('#e',e)
            counts.append(check_menu(p,c,e))
            p.click('[data-mask="63"]')
            assert 'a+b+c+d+e+f' in p.inner_text('#cellInfo')
        assert counts==[4,13,49,13]
        for a,b in [(4,32),(1,2),(1,17),(63,63),(63,47)]:
            p.select_option('#l',str(a));p.select_option('#r',str(b))
            while p.is_enabled('#reveal'):p.click('#reveal')
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not errors,errors
        print(width,'PASS. Four menus, 16,384 ordered profile pairs, class counts',counts,
              'shortest words, erasure, reset, map, optimum tapes, exact prices, adaptive capacities and layout.')
        p.close()
    browser.close()
