from archive import *
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt
from playwright.sync_api import sync_playwright
out=Path(sys.argv[1])
def table(s):
    return [{k:(v if k=='run' else int(v)) for k,v in r.items()} for r in csv.DictReader((out/s).open())]
rows=table('quarter.csv')
full=table('sweep.csv')
ink='#122d43'
blue='#007c78'
red='#b23822'
grey='#567184'
mpl.rcParams.update({'svg.fonttype':'none','svg.hashsalt':'quarter','font.family':'DejaVu Sans','text.color':ink,'axes.labelcolor':ink,'xtick.color':grey,'ytick.color':ink,'font.size':10})
f=plt.figure(figsize=(13.6,8.5),facecolor='#fafaf6')
f.text(.055,.934,'One gate gave the opposite sign. Two looked close to ideal.',size=21,weight='bold')
f.text(.055,.886,'IBM records from 14 October 2026   /   θ-Aware archive   /   Classical control prepared in 0 or 1   /   Separate from the S4 pilot',size=11,color=grey)
l,r=f.subplots(1,2,gridspec_kw={'width_ratios':[1.52,1]})
f.subplots_adjust(left=.174,right=.947,wspace=.26,top=.79,bottom=.15)
for ax in (l,r):
    ax.set_facecolor('#fafaf6')
    ax.spines[:].set_visible(False)
    ax.grid(axis='x',color='#d5dfdf',zorder=0)
    ax.tick_params(length=0,pad=6)
l.set_title('One RZZ(π/4)   ·   signed score S',loc='left',fontsize=14,pad=15,weight='bold')
l.axvspan(-1.08,1.08,color='#e8efee')
l.axvline(math.sqrt(2),ls=':',color=blue)
ys=[i+i//8*.8 for i in range(24)]
for y,row in zip(ys,rows):
    s=row['S_milli']/1000
    color=red if s< -1.08-debit else blue if s>1.08+debit else grey
    l.errorbar(s,y,xerr=debit,color=color,fmt='o',ms=5,lw=1.5,capsize=2)
l.set_yticks(ys,[f"{dict(M1='Marrakesh 1',M2='Marrakesh 2',K='Kingston')[d['run']]}   {d['A']} / {d['B']}" for d in rows],fontsize=9)
l.set_ylim(25.25,-.65)
l.set_xlim(-1.61,1.61)
l.set_xticks([-1.4,-1,-.5,0,.5,1,1.4])
l.set_xlabel('Shading marks the stabilizer interval with 2% TV per setting',labelpad=10)
r.set_title('Marrakesh   ·   pair 10 / 11',loc='left',fontsize=14,pad=15,weight='bold')
r.set_xlim(-1.18,1.18)
r.set_ylim(-.6,5.3)
r.axvline(1,color=blue,ls=':')
r.axvline(0,color=grey,lw=.9)
for j,row in enumerate(d for d in rows if d['A']==10):
    for i,(v,se,c) in enumerate([(row['S_milli']/1000/math.sqrt(2),debit/math.sqrt(2),red),(row['D2_milli']/1000,debit2,blue)]):
        y=4.25-2.7*j-i
        r.errorbar(v,y,xerr=se,color=c,fmt='o',ms=9,capsize=3,lw=2.2)
        r.text(0,y+.29,f"{'One gate    S / √2' if i==0 else 'Two gates    D₂'}    {v:+.3f}",ha='center',fontsize=11,color=c,weight='bold')
    r.text(-1.15,5.03-2.7*j,'JOB '+str(j+1),fontsize=9,weight='bold',color=grey)
r.set_yticks([])
r.set_xticks([-1,-.5,0,.5,1])
r.set_xlabel('Normalized response   ·   both ideal values are +1',labelpad=10)
f.text(.055,.045,'Bars show simultaneous sampling bounds under independent shots. Eight pairs share each shot. No readout mitigation or filtering.',size=10,color=grey)
for ext in ('svg','png'):f.savefig(out/('sign.'+ext),dpi=155,metadata={'Date':None} if ext=='svg' else {})
page=Path('explorer.in').read_text().replace('@@QUARTER@@',json.dumps(rows)).replace('@@FULL@@',json.dumps(full))
(out/'explorer.html').write_text(page)
with sync_playwright() as p:
    b=p.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    for width in [390,1200]:
        t=b.new_page(viewport={'width':width,'height':930})
        errors=[]
        t.on('pageerror',lambda e:errors.append(str(e)))
        t.set_content(page)
        assert '-1.341' in t.locator('#s').inner_text()
        t.select_option('#pair','16')
        assert '-1.340' in t.locator('#s').inner_text()
        t.select_option('#pair','15')
        assert '1.414' in t.locator('#s').inner_text()
        t.fill('#bias','0')
        assert t.locator('#num').inner_text()=='19'
        assert t.evaluate('document.documentElement.scrollWidth<=innerWidth') and not errors
    b.close()
print('explorer verified at 390 and 1200 px')
