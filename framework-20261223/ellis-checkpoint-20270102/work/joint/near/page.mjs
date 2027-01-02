// writes data.json, the plate and the page from the run: node page.mjs
import fs from 'node:fs';
const s={};for(const l of fs.readFileSync('runs/reach_48_24','utf8').trim().split('\n')){const[,n,D,,v]=l.split(' ');((s[n]??={})[D]??=[]).push(+v)}
const names=['as the fewest acts','as the least energy','between (beat²)','the squared gaps'],Ds=[0,2,4,6,8,10,12,14];
const data=[3,1,0,2].map(n=>({name:names[n],y:Ds.map(D=>+(Math.hypot(...s[n][D])/Math.hypot(...s[n][0])).toExponential(3))}));fs.writeFileSync('data.json',JSON.stringify({D:Ds,series:data})+'\n');
const C=['#257de0','#f47230','#00b894','#f2a600'],w=760,h=440,L=70,R=180,top=84,B=54,pw=w-L-R,ph=h-top-B,X=D=>L+pw*D/14,Y=v=>top+ph*(-Math.log10(v))/9;
const T=(x,y,t,o={})=>`<text x="${x}" y="${y}" font-size="${o.size||13}" fill="${o.fill||'#191919'}" text-anchor="${o.a||'start'}" font-weight="${o.w||400}">${t}</text>`,soft={fill:'#666',size:12};
let b=T(24,32,'With the squared gaps, far places soon stop counting. With the energy they go on.',{size:17,w:600})+T(24,54,'One length is told anew. Gaps this makes in the new cells, D links away; beside the told link = 1. Each line ×1000',{fill:'#666'});
for(let k=0;k<=9;k+=3)b+=`<line x1="${L}" x2="${L+pw}" y1="${Y(10**-k)}" y2="${Y(10**-k)}" stroke="#e4e4e4"/>`+T(L-10,Y(10**-k)+4,k?`10<tspan dy="-5" font-size="9">−${k}</tspan>`:'1',{...soft,a:'end'});
Ds.forEach(D=>b+=T(X(D),h-B+22,D,{...soft,a:'middle'}));b+=T(L+pw/2,h-10,'distance D, in links',{...soft,a:'middle'});
data.forEach((q,i)=>{const p=q.y.map((v,k)=>[X(Ds[k]),Y(v)]).filter((_,k)=>!(i===0&&Ds[k]>12));b+=`<polyline fill="none" stroke="${C[i]}" stroke-width="2" stroke-linejoin="round" points="${p.map(a=>a.map(x=>x.toFixed(1)).join()).join(' ')}"/>`+p.map(a=>`<circle cx="${a[0].toFixed(1)}" cy="${a[1].toFixed(1)}" r="4" fill="${C[i]}" stroke="#fff" stroke-width="2"/>`).join('');const e=p.at(-1);b+=T(e[0]+12,e[1]+4,q.name)});
fs.writeFileSync('PLATE-5-reach.svg',`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" width="${w}" height="${h}" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="How far a told length reaches at a cut"><rect width="${w}" height="${h}" fill="#fff"/>${b}</svg>\n`);
fs.writeFileSync('atlas.html',fs.readFileSync('atlas.src.html','utf8').replace('/*DATA*/',JSON.stringify({D:Ds,series:data})));
