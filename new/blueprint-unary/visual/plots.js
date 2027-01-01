const ink='#112e40',mut='#496578', mint='#00675f',lil='#534599',rust='#ab3b15', pale='#e6f2ee', light='#f1eff9', hot='#fcece3';
const fmt=n=>BigInt(n).toLocaleString('en-US'),frac=(a,p)=>Number(BigInt(a)%BigInt(p));
function fact(k){let v=1n;for(let i=2n;i<=k;i++)v*=i;return v}
function choose(n,k){return Number(fact(n)/(fact(k)*fact(n-k)))}
const R=v=>v.q.length/3,finalSample=v=>v.p*R(v);
const rem=(x,p)=>((x%p)+p)%p;
function sample(v,m){
 let a=m-v.q.reduce((s,x)=>s+(x+1)/2,0),b=a+v.q.length,c=BigInt(v.C[m]),live=a>=0&&b>=0;
 let f=live?fact(a)*fact(b):0n,t=c*f;
 return {m,a,b,c,f,t,live,u:frac(t,v.p),w:frac(c,v.p)}
}
function cells(v){
 let r=R(v),p=v.p;
 return v.res.map((z,j)=>{let h=sample(v,j*p),k=(-1)**(r-j)*choose(r,j);
 return {...h,k,contribution:rem(k*z,p)}});
}
function partition(v){
 let z=[];function go(xs,g){if(!xs.length){z.push(g);return}
 for(let j=1;j<xs.length;j++)for(let k=j+1;k<xs.length;k++){
 let a=[xs[0],xs[j],xs[k]];if(a.reduce((n,i)=>n+v.q[i],0)==v.p+2)go(xs.filter(i=>!a.includes(i)),[...g,a])
 }}
 go(v.q.map((_,i)=>i),[]);return z
}
function svg(h,label){
 let code='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1100 '+h+'" role="img" aria-label="'+label+'" font-family="system-ui,sans-serif"><title>'+label+'</title>';
 const box=(x,y,w,h,c='#fff',r=10)=>code+='<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>';
 const t=(x,y,v,size=18,c=ink,b=500,a='start')=>code+='<text x="'+x+'" y="'+y+'" fill="'+c+'" font-size="'+size+'" font-weight="'+b+'" text-anchor="'+a+'">'+v+'</text>';
 const line=(a,b,c,d,color='#a7c1c0')=>code+='<line x1="'+a+'" y1="'+b+'" x2="'+c+'" y2="'+d+'" stroke="'+color+'" stroke-width="2"/>';
 box(0,0,1100,h,'#f4f7f6',0);
 return {box,t,line,done:()=>code+'</svg>'}
}
function collision(D){
 let {box,t,line,done}=svg(555,'Two positive word totals vanish modulo 19, yet their normalized counts differ.');
 t(32,37,'BLUEPRINT 29     /     01      •      TWO BLOCKS     /     p = 19',15,mint,750);
 t(32,80,'The same residue hides two distinct answers',32,ink,700);
 t(32,111,'Each labelled bank asks for 42 payments. Fill 38 alternating pairs with the bank and 34 fresh singletons.',18,mut);
 for(let [x,s] of [[32,'ACTOR QUOTAS'],[340,'T MOD 19'],[505,'EXACT DIVISION'],[745,'C₃₈ MOD 19'],[945,'PARTITIONS']])t(x,161,s,15,mut,700);
 [D.yes,D.no].forEach((v,i)=>{
   let y=176+112*i,z=sample(v,38);box(24,y,1052,102);
   v.q.forEach((q,j)=>{let x=38+j*44;box(x,y+15,39,40,q==5?pale:q==7?light:hot,6);t(x+19,y+42,q,22,q==5?mint:q==7?lil:rust,700,'middle');t(x+19,y+78,'ABCDEF'[j],14,mut,700,'middle')});
   t(385,y+61,z.u,34,rust,750,'middle');line(461,y+13,461,y+89);
   box(496,y+18,177,64,pale);t(584,y+57,'T ÷ (14! · 20!)',21,mint,700,'middle');line(698,y+49,733,y+49);t(725,y+55,'›',24,mut);
   t(790,y+61,z.w,34,mint,750,'middle');t(883,y+44,'× 3',17,lil,700);t(871,y+65,'mod 19',14,lil,600);
   t(995,y+61,v.count,34,lil,750,'middle');
 });
 box(24,420,1052,111,ink);
 t(44,454,'20! contains 19.  Divide the integer T before reducing modulo the prime.',21,'#fff',650);
 t(44,488,'C₀ and C₁₉ are both zero by capacity. Thus the order-38 difference has residue C₃₈ mod 19.',17,'#d8ebe8');
 t(44,514,'The inverse of 2! · (3/4)² is 3 mod 19. The last column uses a separate enumeration of labelled triples.',17,'#d8ebe8');
 return done()
}
function difference(v){
 let p=v.p,r=R(v),{box,t,line,done}=svg(558,'Finite difference and recovery of the partition residue.');
 let xs=cells(v),raw=xs.reduce((z,a)=>z+a.k*a.w,0),inv=1;
 while(rem(inv*Number(fact(r))*3**r-4**r,p))inv++;
 t(31,36,'BLUEPRINT 29     /     02      •      '+r+' BLOCK'+(r===1?'':'S')+'     /     p = '+p,15,mint,750);
 t(31,80,'Which samples survive the finite difference?',32,ink,700);
 t(31,113,'Only m = jp survives modulo p. Each retained sample has weight (−1)ʳ⁻ʲ times the binomial coefficient choose(r, j).',17,mut);
 let step=1020/xs.length;
 xs.forEach((z,j)=>{
   let x=40+j*step,c=x+(step-12)/2;box(x,145,step-12,174,z.w?pale:'#e2eaee');
   t(c,179,'m = '+z.m,20,z.w?mint:mut,700,'middle');
   t(c,224,z.k+' × '+z.w,30,ink,700,'middle');
   t(c,258,'coefficient × residue',16,mut,500,'middle');
   t(c,296,'≡ '+z.contribution+'   mod '+p,20,mint,730,'middle');
   line(c,319,c,340);if(j)line(c-step,340,c,340);
 });
 line(544,340,544,360);
 box(28,358,1044,108,ink);
 t(55,391,'DIFFERENCE',14,'#b4e2db',740);t(55,437,raw+' ≡ '+v.z+'   mod '+p,26,'#fff',700);
 t(433,391,'INVERSE FACTOR',14,'#b4e2db',740);t(433,437,'× '+inv,26,'#fff',700);
 t(735,391,'PARTITION RESIDUE',14,'#b4e2db',740);t(735,437,v.z+' × '+inv+' ≡ '+v.count%p+'   mod '+p,26,'#fff',700);
 t(34,505,'Independent labelled count   '+v.count+'     •     '+v.count+' mod '+p+' = '+v.count%p,23,lil,700);
 t(34,536,'One prime returns a remainder. The full proof combines enough different primes to cover the integer bound.',17,mut);
 return done()
}
if(typeof module!=='undefined')module.exports={collision,difference,cells,sample,partition};
