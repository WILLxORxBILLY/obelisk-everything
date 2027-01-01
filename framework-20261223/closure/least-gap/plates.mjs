// Writes the four plates and data.json from the run files. node plates.mjs
import fs from 'node:fs';
const P={surface:'#ffffff',ink:'#191919',soft:'#666666',grid:'#e4e4e4',s:['#257de0','#f47230','#00b894','#f2a600'],ramp:['#84b9f3','#519ced','#2370cd','#1757ac','#0e3d7e']};
const rows=fs.readdirSync('runs').filter(f=>/^run/.test(f)).flatMap(f=>fs.readFileSync('runs/'+f,'utf8').trim().split('\n').filter(l=>l.startsWith('q ')).map(l=>{const t=l.split(/\s+/);return{key:f.replace('run3_','run_')+' '+t[2],J:+t[1],v:t.slice(3).map(Number)}}));
const by={};for(const r of rows)(by[r.key]??={})[r.J]=r.v;
const names=['fewest acts','least energy','acts × beat²','acts × beat³','acts × beat⁴','least gap'];
const table=(keys,top)=>names.map((name,n)=>({name,price:[...Array(top+1)].map((_,J)=>{const x=keys.map(k=>by[k][0][n]/by[k][J][n]);const g=Math.exp(x.reduce((a,b)=>a+Math.log(b),0)/x.length);return{J,mean:+g.toFixed(3),lo:+Math.min(...x).toFixed(3),hi:+Math.max(...x).toFixed(3)}})}));
const all3=Object.keys(by).filter(k=>by[k][3]),all2=Object.keys(by).filter(k=>by[k][2]);
const data={waves3:all3.length,waves2:all2.length,net3:table(all3,3),net2:table(all2,2),reply:fs.readFileSync('runs/reply.txt','utf8').trim().split('\n').slice(1).map(l=>l.split(' ').map(Number))};
fs.writeFileSync('data.json',JSON.stringify(data,null,1)+'\n');
const esc=s=>String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;');
const T=(x,y,s,o={})=>`<text x="${x}" y="${y}" font-size="${o.size||13}" fill="${o.fill||P.ink}" text-anchor="${o.a||'start'}" font-weight="${o.w||400}">${esc(s)}</text>`;
const svg=(w,h,title,body)=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" width="${w}" height="${h}" font-family="system-ui, -apple-system, Segoe UI, sans-serif" role="img" aria-label="${esc(title)}"><rect width="${w}" height="${h}" fill="${P.surface}"/>${body}</svg>\n`;
const line=(pts,c)=>`<polyline fill="none" stroke="${c}" stroke-width="2" stroke-linejoin="round" stroke-linecap="round" points="${pts.map(p=>p.map(v=>v.toFixed(1)).join(',')).join(' ')}"/>`+pts.map(p=>`<circle cx="${p[0].toFixed(1)}" cy="${p[1].toFixed(1)}" r="4" fill="${c}" stroke="${P.surface}" stroke-width="2"/>`).join('');
// plate 1: the price on the net of lengths
{const w=760,h=440,L=64,R=170,top=86,B=52,ph=h-top-B,pw=w-L-R,X=J=>L+pw*J/3,Y=v=>top+ph*(1-v/1.8);let b=T(L-40,32,'With the least gap a told length keeps its hold. With the least energy it is lost.',{size:17,w:600})+T(L-40,54,`Price of shifting a told length, no cut = 1. Net of lengths, mean of the same ${data.waves3} told waves`,{fill:P.soft});
for(const v of[0,.5,1,1.5])b+=`<line x1="${L}" x2="${L+pw}" y1="${Y(v)}" y2="${Y(v)}" stroke="${P.grid}"/>`+T(L-10,Y(v)+4,v.toFixed(1),{a:'end',fill:P.soft,size:12});
for(let J=0;J<4;J++)b+=T(X(J),h-B+22,J,{a:'middle',fill:P.soft,size:12});b+=T(L+pw/2,h-10,'cuts (each link in three)',{a:'middle',fill:P.soft,size:12});
[[5,0],[1,1],[0,2],[2,3]].forEach(([n,c])=>{const p=data.net3[n].price;b+=line(p.map(q=>[X(q.J),Y(q.mean)]),P.s[c])+T(X(3)+12,Y(p[3].mean)+4,`${names[n]} ${p[3].mean.toFixed(2)}`)});
fs.writeFileSync('PLATE-1-price.svg',svg(w,h,'Price of shifting a told length after cuts',b));}
// plate 2: what a told length says to its surroundings
{const w=760,h=430,D=[0,1/3,2/3,1,2],lab=['0','⅓','⅔','1','2'];let b=T(24,32,'With the least energy a told length falls silent: each cut leaves less of it',{size:17,w:600})+T(24,54,'How far the places beside a told link follow, when it is shifted by 1. Two directions across; after 1 to 5 cuts',{fill:P.soft});
[[1,'least energy',64],[3,'least gap',424]].forEach(([n,name,L])=>{const pw=250,top=100,ph=250,X=d=>L+pw*d/2,Y=v=>top+ph*(1-v);b+=T(L,84,name,{w:600});for(const v of[0,.5,1])b+=`<line x1="${L}" x2="${L+pw}" y1="${Y(v)}" y2="${Y(v)}" stroke="${P.grid}"/>`+T(L-8,Y(v)+4,v.toFixed(1),{a:'end',fill:P.soft,size:12});D.forEach((d,i)=>b+=T(X(d),top+ph+20,lab[i],{a:'middle',fill:P.soft,size:12}));b+=T(L+pw/2,top+ph+42,'distance from the told link, in links',{a:'middle',fill:P.soft,size:12});
const rs=data.reply.filter(r=>r[0]===n);rs.forEach((r,i)=>{b+=line(D.map((d,k)=>[X(d),Y(k?r[1+k]:1)]),P.ramp[i])});
if(n===1){b+=T(X(1/3)+8,Y(rs[0][2])-8,'1 cut',{size:12})+T(X(1/3)-4,Y(rs[4][2])+20,'5 cuts',{size:12,a:'middle'})}else b+=T(X(1)+10,Y(rs[4][4])-8,'1 to 5 cuts: the same',{size:12})});
b+=[1,2,3,4,5].map((k,i)=>`<rect x="${500+i*26}" y="${h-26}" width="24" height="8" rx="2" fill="${P.ramp[i]}"/>`).join('')+T(492,h-18,'cuts: 1',{a:'end',size:12,fill:P.soft})+T(500+5*26+4,h-18,'5',{size:12,fill:P.soft});
fs.writeFileSync('PLATE-2-reply.svg',svg(w,h,'What a told length says to the places beside it',b));}
// plate 3: lengths, moves, gaps
{const w=760,h=230;let b=T(24,32,'What can be read of lengths, place by place: only the gaps',{size:17,w:600})+T(24,54,'For each pair of places, at one moment. 3,000 waves by chance on the net of lengths',{fill:P.soft});
const u=56,x0=24,y=100;for(let i=0;i<12;i++)b+=`<rect x="${x0+i*u}" y="${y}" width="${u-2}" height="28" rx="4" fill="${i<6?'#c9c9c9':P.s[0]}"/>`;b+=T(x0,y-12,'12 lengths',{w:600});b+=T(x0,y+52,'6 come from moving the places. No gap sees them.')+T(x0+6*u,y+52,'6 are left. The gaps see all 6,')+T(x0+6*u,y+70,'and nothing else.');b+=T(x0,h-18,'Greatest gap made by moving the places: below 0.000001. Independent gaps: 6, each time.',{fill:P.soft,size:12});
fs.writeFileSync('PLATE-3-gaps.svg',svg(w,h,'12 lengths: 6 moves of the places and 6 gaps',b));}
// plate 4: the makers
{const w=760,h=330;let b=T(24,32,'The same two actors, made in three ways: the sign is in the makers',{size:17,w:600})+T(24,54,'Rank 8, real form. Actors 32 and 64. Filled cell: the two makers are other to each other',{fill:P.soft});
[['4, 68',[1,1,1,1],'sign −1','each of the four passes with −1'],['5, 69',[0,0,0,0],'sign +1','each of the four passes with +1'],['6, 70',[0,0,1,1],'no one sign','two pass with +1, two with −1']].forEach(([m,c,s,t],i)=>{const x=70+i*236,y=112,a=56;b+=T(x,y-22,`64 made of ${m}`,{w:600});m.split(', ').forEach((v,k)=>b+=T(x+k*a+a/2-1,y-5,v,{a:'middle',fill:P.soft,size:12}));['3','35'].forEach((v,k)=>b+=T(x-8,y+k*a+a/2+4,v,{a:'end',fill:P.soft,size:12}));c.forEach((v,k)=>b+=`<rect x="${x+(k%2)*a}" y="${y+(k>>1)*a}" width="${a-2}" height="${a-2}" rx="4" fill="${v?P.s[0]:'#ededed'}"/>`);b+=T(x,y+2*a+26,s,{w:600,size:15})+T(x,y+2*a+46,t,{fill:P.soft,size:12})});
b+=T(24,h-20,'In all three cases every reading of what was made, and of both orders of the two acts, is the same.',{fill:P.soft,size:12});
fs.writeFileSync('PLATE-4-makers.svg',svg(w,h,'The same two actors by three pairs of makers',b));}
console.log(`waves with three cuts: ${data.waves3}; with two: ${data.waves2}`);
