from build import *
import sys,shutil,os
def control():
    s=top('C','One control changes the reachable permutations','All four machines distinguish 1,848 packets. The allowed transformations and static costs differ.')
    s+=text(48,200,'01  /  ORDINARY INCREMENT, RETURN AND ONE MORE REQUEST MAP',17,teal,1)
    for x,label in zip([48,529,691,842,1008],['Phase components','Maps','Block size','Rank','Products']):
        s+=text(x,249,label,18,ink,1)
    palette=[teal,gold,'#2e5593','#80548b','#316432','#853b48','#1e4150','#6c4d09']
    for row,(d,m) in enumerate([(8,8),(4,56),(2,1088),(1,39168)]):
        y=270+row*61
        for i in range(8):
            x=48+i*55
            s+=rect(x,y,50,44,palette[i%d],6)+text(x+25,y+29,i,18,'white',1,'middle')
        for x,v in zip([529,691,842,1008],[m,1848//d,1848-d,1830+row]):s+=text(x,y+30,f'{v:,}',22,ink,1)
    s+=text(48,543,'Equal colors form one block. Rank counts linear success directions. Products exclude XOR and readout.',18,gray)
    s+=text(48,599,'02  /  A CLOSED PATH FROM EIGHT ROOTS',17,teal,1)
    for i,(label,main,sub) in enumerate([('RAW RELATION','8,192 rows','64 bits each'),('CORE CLOSURE','231 keys','17 initial classes'),('LIVE PACKET','13 pins','11 bits packed'),('F18 RETURN','99,607 E','143,819 U'),('SUCCESS XOR','14,465 E','20,893 U')]):
        x=48+235*i
        s+=rect(x,624,208,124,pale,9)+text(x+14,657,label,15,teal,1)+text(x+14,695,main,22,ink,1)+text(x+14,724,sub,17,ink)
        if i<4:s+=text(x+211,695,'→',20,teal,1)
    s+=text(48,789,'Forward turns per fixed word. The success meter is XOR-written, leaving all work rails clean.',18,ink)
    s+=text(48,817,'Increment costs 25 E or 35 U. The phase-breaking shear adds 9 E or 13 U. Reverse in the opposite order.',18,ink)
    return s+footer('Each step requires an issued word. No request lookup or hidden history is used at runtime.')
def verify():
    from playwright.sync_api import sync_playwright
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        page=b.new_page();page.set_default_timeout(60000)
        page.set_content(control())
        assert page.evaluate('Array.from(document.querySelectorAll("text")).every(t=>t.getBBox().x+t.getBBox().width<=1240)')
        page.set_content((home/'mixer.html').read_text())
        for w in (320,768,1280):
            page.set_viewport_size(dict(width=w,height=900))
            for j,d in enumerate([8,4,2,1]):
                page.locator('#presets button').nth(j).click()
                assert page.locator('#outputs b').all_text_contents()==list(map(str,[d,1848//d,1848-d,1830+j]))
            assert page.evaluate("document.documentElement.scrollWidth<=innerWidth")
            page.locator('#pins button').nth(2).click();page.locator('#pins button').nth(3).click()
            assert page.locator('#pins b').all_text_contents()==list("01234576")
        assert page.evaluate('''()=>{const a={};function rec(s,v){if(!v.length){let d=grade(s);a[d]=(a[d]||0)+1;return}
           for(let x of v)rec([...s,x],v.filter(y=>x!==y))}rec([],seq);return a}''')=={'8':8,'4':56,'2':1088,'1':39168}
        b.close()
    print('Mixed controls verified 40320, 3 widths, native shear presets and two-tile exchange')
if __name__=='__main__':
    if '--emit' in sys.argv:(home/'control.svg').write_text(control())
    assert (home/'control.svg').read_text()==control()
    if '--browser' in sys.argv:verify()
