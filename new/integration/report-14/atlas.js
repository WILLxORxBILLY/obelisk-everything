"use strict";
const $=id=>document.getElementById(id), wr=(id,s)=>$(id).textContent=s;
const I='#102c3d',S='#456271',G='#08776d',B='#355eb0',R='#b0401c',L='#c8d7d6',P='#edf3f1',W='#fff',Y='#ffdc92';
const line=(x,y,u,v,c=L,k=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+k+'" stroke-dasharray="'+d+'"/>';
const txt=(x,y,s,c=I,size=15,w=475,a='middle')=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" font-size="'+size+'" font-weight="'+w+'" text-anchor="'+a+'">'+s+'</text>';
const rect=(x,y,w,h,c=P,r=5)=>'<rect x="'+x+'" y="'+y+'" rx="'+r+'" width="'+w+'" height="'+h+'" fill="'+c+'"/>';
const pt=(x,y,c=G,r=5,s=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+s+'" stroke-width="1.6"/>';
const draw=(id,h,s)=>$(id).innerHTML='<svg role="img" aria-label="'+$(id).closest('article').querySelector('h3').textContent+'" viewBox="0 0 500 '+h+'">'+s+'</svg>';
const curve=(a,c,k=3)=>'<polyline stroke-width="'+k+'" stroke="'+c+'" fill="none" points="'+a.map(x=>x.join(',')).join(' ')+'"/>';
$('export').href=URL.createObjectURL(new Blob([JSON.stringify(data,null,1)],{type:"application/json"}));
let m,n,norm,src,cert,st,ctx,game,p0,bias,mode,log=[],word;
const num=z=>z.toLocaleString('en-US'), val=x=>Number(x[0])/10**x[2], pct=x=>(x*100).toFixed(4)+'%', bits=x=>Math.ceil(Math.log2(x));
const choose=(b,x)=>b.setAttribute('aria-pressed',!!x);
function price(k=mode){
 mode=k;
 const p=[.5,p0,p0+1e-7,2/3,1][k]||+$('p').value/1e4, d=p<=.5?n:p<=p0?norm:p<=2/3?norm+1:2*n;
 if(k>=0)$('p').value=Math.round(p*1e4);
 [...$('stops').children].forEach((b,i)=>choose(b,i==k));
 wr('pv',k==1?'p'+(n==14?'₁₄':'₁₆'):k==2?'p* + 10⁻⁷':k==3?'⅔':p.toFixed(4));
 const l=$('law').value,a=$('event').value,ok=l!='blind'&&a!='blind';
 let mult=(l=='given'?1:ctx.count)*(a=='none'?1:2);
 wr('sectors',num(mult));wr('sectorNote',ok?'Each label remains readable':'Required labels cannot be acquired');
 for(let [j,z] of [['q',d],['c',2*n]]){
   wr(j+'dim',ok?num(z*mult):'Impossible');
   wr(j+'detail',ok?z+' per sector · '+bits(z*mult)+' binary cells':'No finite dimension suffices')
 }
 const X=x=>55+2250*(x-.49), Y0=y=>215-(y-n)*168/(2*n-n);
 let q='';
 for(const j of [n,norm,norm+1,2*n]){
   let y=Y0(j);
   q+=line(52,y,459,y)+txt(j==norm+1?17:35,y+4,j,S,14);
 }
 q+=line(55,Y0(2*n),453,Y0(2*n),B,2.5)+txt(55,33,'Classical',B,15,660,'start');
 for(let [i,j,z] of [[.49,.5,n],[.5,p0,norm],[p0,2/3,norm+1]]){
   let y=Y0(z);q+=line(X(i),y,X(j),y,G,4)+pt(X(i),y,i==.49?G:W,5,G)+pt(X(j),y,G,5)
 }
 for(let j of [.5,.55,.6,.65])q+=txt(X(j),244,j.toFixed(2),S,15);
 q+=txt(237,144,'Quantum',G,15,650)+txt(X(p0),80,'p*',R,16,680);
 if(p<1)q+=line(X(p),20,X(p),222,R,1.2,'4 4')+pt(X(p),Y0(d),R,7);
 else q+=txt(253,182,'At p = 1 both need '+d,I,16,630)
 draw('stairs',258,q);
 wr('priceNote','At p = '+(k==1?'p* ≈ '+p0.toFixed(9):p.toFixed(9))+', allow '+pct((1-Math.sqrt(p))/2)+' error. '+(d==norm?'The three-arm construction fits.':d==n?'Pauli pairs suffice.':d==2*n?'Both are exact.':'The next step needs one extra dimension.'));
 q='';
 const fields=[['01','Calibration',l=='given'?'Public paired form':l=='blind'?ctx.C+' unresolved charts':ctx.adaptive+' signed probes'],
 ['02','Law address',l=='given'?'One choice':bits(ctx.count)+' bits for '+num(ctx.count)+' pairs'],
 ['03','Occurrence',a=='none'?'No extra field':a=='paid'?'One bound status bit':'Two identical logs'],
 ['04','Input stream',st.t+' actors · '+n+' prefix pairs'],
 ['05','Service',m*m+' commands · one read']];
 fields.forEach(([id,t,s],i)=>{
    const y=22+39*i;
    if(i<4)q+=line(22,y,22,y+40,L,2);
    const c=i===0&&l==='blind'||i===2&&a==='blind'?R:G;
    q+=pt(22,y,c,16)+txt(22,y+4,id,W,12,670)+txt(51,y+5,t,I,16,600,'start')+txt(482,y+5,s,c,16,530,'end');
 });draw('ledger',201,q);
 $('access').className='note'+(ok?'':' hot');
 wr('access',!ok?[l=='blind'?'Polar probes cannot decide the chart. Best chart success is 1/'+ctx.C+'.':'',a=='blind'?'Profile twins disagree on the event. Worst success is at most ½.':''].join(' '):
 l=='learn'?num(ctx.nodes)+' acquisition nodes fit in the carrier. The fixed list needs '+ctx.fixed+' calls. The adaptive address uses only the earlier answers.':'No hidden specimen is programmed. Each actor is issued directly on its named port.');
 return [d,ok?mult:0];
}
function member(){return $('member').selectedIndex}
const parity=x=>{let t=0;while(x){x&=x-1;t^=1}return t};
function perform(){
 const i=member(),u=src.cases[i],e=src.edges[i],pair=st.pairs[i];
 word=log.reduce((w,j)=>w^st.columns[j],0);
 const psi=u.psi.map((x,j)=>x*(-1)**parity(src.masks[j]&word));
 const hubs=n/2-1,labels='ABCDEFG'.split('');
 const coords=[[250,101],[164,101],[73,101],[336,101],[427,101],[250,186]];
 if(n===16)coords.push([250,272]);
 const offsets=[[[250,29]],[[164,29]],[[64,29],[64,173]],[[336,29]],[[436,29],[436,173]],n==14?[[159,206],[341,206]]:[[335,186]],[[159,285],[341,285]]];
 for(const [v,j] of src.edges.slice(hubs-1))coords[j]=offsets[v].shift();
 let peers=st.pairs.map((x,j)=>x[1]==pair[1]?j:-1).filter(j=>j>=0),g='';
 for(let [j,[v,w]] of src.edges.entries())g+=line(...coords[v],...coords[w],i==j?'#d89717':peers.includes(j)?B:L,i==j?8:peers.includes(j)?5:3);
 coords.forEach(([x,y],j)=>{
    const s=src.slots.indexOf(j),neg=parity(word&src.masks[s]);
    if(e.includes(j))g+=pt(x,y,Y,j<hubs?32:27);
    g+=pt(x,y,neg?R:G,j<hubs?25:21)+txt(x,y+5,(j<hubs?labels[j]:src.cases[j-1].key)+(neg?'−':'+'),W,14,650)
 });
 draw('chain',n==14?250:318,g);
 wr('spell',st.words[i].join(' → '));wr('copies',num(st.sizes[i])+' legal histories begin with this pair.');
 wr('load','Gold carries row '+(i+1)+'. Its second actor '+pair[1]+' also loads blue rows '+peers.filter(j=>j!=i).map(j=>j+1).join(', ')+'. Their endpoints are disjoint, so one reversible gate serves all of them.');
 const exp=2*src.K.reduce((s,row,j)=>s+psi[j]*row.reduce((h,x,k)=>h+psi[src.A+k]*x,0),0);
 [...$('keys').children].forEach((b,j)=>{
   let hit=(st.columns[j]>>i)&1,odd=log.filter(k=>j==k).length%2;
   b.className=(hit?'hit ':'')+(odd?'used':'');b.title=(hit?'Toggles':'Preserves')+' this row · '+(odd?'odd':'even')+' uses'
 });
 wr('word',log.map(j=>'('+Math.floor(j/m)+','+j%m+')').join(' ')||'Empty word');
 wr('length',log.length+' calls · '+(word.toString(2).split('1').length-1)+' rows currently negative');
 wr('out','Required sign '+(word>>i&1?'−':'+')+'1   ·   expectation '+exp.toFixed(8)+'   ·   correct '+pct((1+Math.abs(exp))/2));
 $('undo').disabled=!log.length;
 let a=line(10,56,490,56,S,1),width=480/psi.length;
 psi.forEach((v,j)=>{a+=rect(10+j*width+1,56-Math.max(v,0)*69,width-2,Math.abs(v)*69,v<0?R:G,2)+txt(10+(j+.5)*width,123,j+1,S,11)});
 draw('amps',155,a+txt(250,150,norm+' paid slots · signed amplitudes',S,14));
 wr('raw',psi.map(x=>x.toFixed(6)).join('  '));return exp;
}
function run(w){log=w;return perform()}
function challenge(){
 const v=$('prior').value,pi=v=='expose'?game.prior.map(val):st.sizes.map(z=>v=='uniform'?1/n:z/st.restricted);
 const pairs=st.paired.slice().sort(([a,b],[c,d])=>pi[a]+pi[b]-pi[c]-pi[d]),weak=pairs.slice(0,game.weak/2).flat(),mass=weak.reduce((t,j)=>t+pi[j],0);
 const w=466/n,max=Math.max(...pi);
 let g=txt(15,19,'Peak mass '+pct(max),I,15,630,'start')+line(15,208,485,208);
 pi.forEach((u,j)=>{
   const h=149*u/max,x=17+w*j;
   g+=rect(x+2,208-h,w-4,h,weak.includes(j)?R:G,3)+txt(x+w/2,229,j+1,S,14)+txt(x+w/2,201-h,(100*u).toFixed(1),I,11,620)
 });
 draw('bars',260,g+txt(250,256,'Prefix index · percentage mass',S,14));
 const alt=1-mass*(1-1/Math.sqrt(2));
 wr('replan','With this prior known, a redesign reaches '+pct((1+alt)/2)+' average success in '+(2*n-game.weak)+' dimensions. Its weakest rows reach only '+pct((1+1/Math.sqrt(2))/2)+'.');
 wr('exposed','Under the exposing lottery, the best read succeeds on '+pct((1+bias)/2)+'. Changing the prior on the left leaves this reference experiment fixed.');
 g='';
 [['Twice decision error',2*val(game.error),G],['Squared forecast loss',val(game.b0),B],['1 − bias²',val(game.variance),S]].forEach(([t,f,c],j)=>{
   const y=24+66*j;g+=txt(12,y,t,I,16,560,'start')+txt(486,y,f.toFixed(9),c,16,680,'end')+rect(12,y+10,474,14,P)+rect(12,y+10,474*f/.4,14,c)
 });draw('risk',215,g+txt(12,209,'0',S,14,525,'start')+txt(486,209,'0.4',S,14,525,'end'));
 wr('rank','Real rank of L*L = '+(norm*norm-2*(norm-n)**2)+'  ·  physical dimension = '+norm+'.');
 wr('exact',['Squared bias','Exposing error','Squared loss','Redesign bias bound for each prior'].map((s,j)=>{
    const t=[cert.p,game.error,game.b0,game.mixedBias][j];return s+'\n('+t[0]+', '+t[1]+') × 10^−'+t[2]
 }).join('\n\n'));
 return alt
}
function load(t){
 m=t;n=t+10;norm=2*n-n/2+1;
 const r=data[m];st=r.stream;ctx=r.law;game=r.game;src=r.matrix;cert=r.bounds;p0=val(cert.p);bias=val(game.beta);
 for(let h of [4,6])choose($('rank'+h),m==h);
 wr('intro','Rank '+m+' · The effect from 1 to 4 at '+st.t+' calls has '+num(st.whole)+' histories. The promised stream keeps '+num(st.restricted)+' histories. Its future questions distinguish '+n+' prefix pairs.');
 wr('dtop','02  /  Rank '+m+'  ·  '+norm+' dimensions  ·  arms '+(m==4?'2, 2, 1':'2, 2, 2'));
 wr('gtop','03  /  Rank '+m+'  ·  commitment game');
 wr('contract','Exact spelling at a cut in the full fibre requires '+bits(st.whole)+' fixed bits. A known effect needs no additional label. A law-selected policy without an input channel is inadmissible. Ordered profile receipts can conceal a particular encounter forever.');
 $('member').replaceChildren();$('keys').replaceChildren();$('keys').style.gridTemplateColumns='repeat('+m+',1fr)';
 st.pairs.forEach(([a,j],i)=>$('member').add(new Option('('+a+', '+j+')    ·    row '+(i+1)+'    ·    '+src.cases[i].key,i)));
 st.columns.forEach((c,i)=>{
   const b=document.createElement('button');b.textContent=Math.floor(i/m)+', '+i%m;b.onclick=()=>run([...log,i]);$('keys').append(b)
 });
 run([]);price(1);challenge()
}
$('rank4').onclick=()=>load(4);$('rank6').onclick=()=>load(6);
$('member').onchange=$('clear').onclick=()=>run([]);
$('isolate').onclick=()=>run([...log,...st.singleton[member()]]);
$('undo').onclick=()=>run(log.slice(0,-1));
$('law').onchange=$('event').onchange=()=>price();
$('prior').onchange=challenge;
[...$('stops').children].forEach((b,j)=>b.onclick=()=>price(j));
$('p').oninput=()=>price(-1);load(4)
function clock(){
 const t=+$('time').value,k=Math.floor(t/6),h=+$('eta').value,z=data.clocks[k],b=+$('wraps').value;
 const d=h===4?1:h===3?z.thirdSize:k+1;
 wr('horizon',t);wr('wrap',b);
 let g=rect(43+(k-1)*37,13,34,175,'#ffecd9');
 for(let j of [1,4,7,10,13])g+=line(45,188-(j-1)*14,489,188-(j-1)*14)+txt(23,193-(j-1)*14,6*j,S,14);
 for(let j=1;j<=12;j++){
    const c=data.clocks[j],x=60+(j-1)*37;
    g+=txt(x,210,j,S,14)+pt(x,188-j*14,W,7,B)+pt(x,188-(c.thirdSize-1)*14,G,4,G);
 }
 g+=txt(254,235,'Complete returns by the horizon',S,14)+pt(72,258,W,6,B)+txt(89,263,'Error below ⅓',B,15,610,'start')+pt(296,258,G,5)+txt(310,263,'Error ⅓',G,15,610,'start');
 draw('cycles',276,g);
 wr('cprice',6*d+' classical points · '+d+' per phase. '+(h==4?'Guess completion fairly.':h==3&&z.third?'Mix periods '+z.third.join(' and ')+' equally and report unfinished with probability ⅔ on a marked point.':'Run one cycle of length '+d+' per return sector.'));
 let u='';
 for(let [i,f] of [0,1,3].entries()){
   let x=88+162*i,y=78,a=2*Math.PI*b*f/7;
   u+=pt(x,y,W,61,L);
   for(let j=0;j<7;j++)u+=pt(x+61*Math.cos(2*Math.PI*j/7),y-61*Math.sin(2*Math.PI*j/7),S,3);
   let xx=x+61*Math.cos(a),yy=y-61*Math.sin(a);
   u+=line(x,y,xx,yy,G,3)+pt(xx,yy,G,7)+txt(x,169,'Exponent '+f,I,15,600);
 }
 draw('phase',183,u);
 $('qprice').className='note'+(b==7?' hot':'');
 wr('qprice',b==7?'At 42 steps the error rises to 9/11.':'After '+6*b+' steps the probability of unfinished is '+(b?'2/11':'9/11')+'. The error is 2/11.');
 wr('clockNote',k==6&&[1,2].includes(h)?'At the selected contract the exact minima are 18 quantum dimensions and 42 classical points.':'At 36–41 steps and error from 2/11 to ¼ inclusive, the exact minima are 18 quantum dimensions and 42 classical points. The phase panel illustrates that fixed experiment.');
 return d
}
$('time').oninput=$('wraps').oninput=$('eta').onchange=clock;clock()
