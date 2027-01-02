// writes the plate and the page from ways.js and kept.log: node page.mjs
import fs from 'node:fs';
const src=fs.readFileSync('ways.js','utf8'),ways=new Function(src+';return ways')();
const rows=fs.readFileSync('kept.log','utf8').trim().split('\n').map(l=>[/cut (\d+)/,/: (\d+) new/,/newest act: (\d+)/,/there act: (\d+)/].map(r=>+l.match(r)[1]));
// the page's own count must be the program's
for(const[n,L,a,b]of rows.slice(0,4)){const R=ways(n);if(R.L!==L||R.now.length-1!==a||R.kept.length-1!==b)throw new Error('page and program differ at cut '+n)}
fs.writeFileSync('atlas.html',fs.readFileSync('atlas.src.html','utf8').replace('/*WAYS*/',()=>src.trim()).replace('/*DATA*/',JSON.stringify(rows)));
const T=(x,y,t,o={})=>`<text x="${x}" y="${y}" font-size="${o.size||13}" fill="${o.fill||'#191919'}" text-anchor="${o.a||'start'}" font-weight="${o.w||400}">${t}</text>`;
const n=3,R=ways(n),W=760,H=400,l=80,r=24,X=t=>l+(W-l-r)*t.i/3**t.c,Y=t=>100+t.c*72;let b=T(24,32,'If what once stood at a place still acts, five acts cross any distance',{size:17,w:600})+T(24,54,'One link, cut three times. The way of news from the newest place on the right to the newest on the left',{fill:'#666'});
const ln=(a,c,s)=>{const p=R.things[a],q=R.things[c],x=X(p).toFixed(1),z=X(q).toFixed(1);return Math.abs(p.c-q.c)>1&&x===z?`<path d="M${x} ${Y(p)}q${X(p)<W/2?18:-18} ${(Y(q)-Y(p))/2} 0 ${Y(q)-Y(p)}" fill="none" ${s}/>`:`<line x1="${x}" x2="${z}" y1="${Y(p)}" y2="${Y(q)}" ${s}/>`};
R.links.forEach(([a,c])=>b+=ln(a,c,'stroke="#cfcfcf"'));for(let i=1;i<R.kept.length;i++)b+=ln(R.kept[i-1],R.kept[i],'stroke="#f47230" stroke-width="3"');
const on=new Set(R.kept);R.things.forEach((t,i)=>b+=`<circle cx="${X(t).toFixed(1)}" cy="${Y(t)}" r="${on.has(i)?5:3.5}" fill="${on.has(i)?'#f47230':'#191919'}"/>`);['start','1 cut','2 cuts','3 cuts'].forEach((t,c)=>b+=T(24,104+c*72,t,{fill:'#666',size:12}));
b+=T(24,H-28,`All that ever stood there acts: ${R.kept.length-1} acts, after 3 cuts and after 7.`,{w:600})+T(24,H-10,`Only what stands there now acts (the lowest row): ${R.now.length-1} acts after 3 cuts, ${rows[6][2].toLocaleString('en')} after 7.`);
fs.writeFileSync('PLATE-8-links.svg',`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="Old places make short ways"><rect width="${W}" height="${H}" fill="#fff"/>${b}</svg>\n`);
