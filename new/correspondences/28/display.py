import json
def render(rows):
    S=['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1120 505" role="img" aria-label="Ten cut ranks and forbidden probability">','<rect width="1120" height="505" fill="#fcfaf4"/>']
    def txt(x,y,t,size=17,c='#183344',anchor='start'):
        S.append(f'<text x="{x}" y="{y}" font-family="Arial,sans-serif" font-size="{size}" fill="{c}" text-anchor="{anchor}">{t}</text>')
    txt(40,42,'OBELISK     /     28       •       EXACT CONTROL     /     010',15)
    txt(39,88,'Rank finds the pair. Phase decides whether it works.',35)
    for i,s in enumerate('xy xz xo xi yz yo yi zo zi oi'.split()):
        txt(240+62*i,147,s,18,'#46596e','middle')
    txt(865,147,'Forbidden weight')
    for j,(name,ranks,p,v) in enumerate(rows):
        y=196+76*j
        txt(40,y+6,name,20)
        for i,r in enumerate(ranks):
            x=240+62*i
            S.append(f'<rect x="{x-27}" y="{y-26}" width="54" height="52" rx="4" fill="{("#007267" if r==3 else "#e2ebf0")}"/>')
            txt(x,y+7,r,21,'white' if r==3 else '#183344','middle')
        txt(865,y+6,f'{v:.4%}',21,'#b74129' if v else '#007267')
        S.append(f'<rect x="865" y="{y+15}" width="{390*v}" height="6" fill="#b74129"/>')
    txt(40,433,'Each column groups the indicated two indices against the remaining three. The hidden output and input are o and i.')
    txt(40,467,'The two green entries coincide. Only the first row annihilates the required signed vector (1, −1, −1, 1).',18)
    S.append('</svg>')
    svg=''.join(S)
    html='''<!doctype html><html lang=en><meta charset=utf-8><title>Obelisk • Rank audit</title>
<style>body{margin:4vw auto;max-width:1120px;background:#eeeae1;color:#153249;font:18px/1.6 system-ui}svg{display:block;width:100%}section{padding:20px;background:white}select,input{font:inherit;accent-color:#007267}label{display:inline-block;margin-right:30px}</style>'''+svg+'''<section>
<label>Operation <select id="op"><option>Replay</option><option>Reverse pair</option><option>Flip x phase</option></select></label>
<label>Independent tensor copies <input id="n" type="range" min="1" max="12" value="4"></label>
<p id="out" aria-live="polite"></p><p>Exact local linear maps across the xz cut cannot increase rank. Phase changes rotate its kernel. The numbers describe the branch tensor, without a claim about laboratory resources.</p></section>
<script>const rows='''+json.dumps(rows)+''';const op=document.querySelector('#op'),n=document.querySelector('#n');function update(){let r=rows[op.selectedIndex],m=+n.value;document.querySelector('#out').textContent=m+' copies   •   xz rank '+r[1][1]**m+' of '+4**m+'   •   single-copy forbidden weight '+r[2]}op.oninput=n.oninput=update;update()</script></html>'''
    return {'Cuts.svg':svg,'Atlas.html':html}
