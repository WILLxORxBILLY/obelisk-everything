;(()=>{
const A=D.nine, el=k=>document.getElementById(k+'9'), num=k=>Number(el(k).value), idx=k=>el(k).selectedIndex
const set=(k,v)=>el(k).textContent=v, add=(k,t,v)=>el(k).add(new Option(t,v))
const bind=(ks,f)=>{ks.split(' ').forEach(k=>el(k).oninput=f);f()}
const I='#102c3d',G='#00786e',R='#b8441e',B='#355eb0',P='#edf4f1',Y='#ffdfa1',F='#476374',W='#ffffff',L='#bdcfcb'
const txt=(x,y,t,c=I,s=15,a='middle',b=480)=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'" style="font:'+b+' '+s+'px system-ui;fill:'+c+'">'+t+'</text>'
const line=(x,y,u,v,c=L,w=1,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+u+'" y2="'+v+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'
const rect=(x,y,w,h,c=P,r=6)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="'+r+'" fill="'+c+'"/>'
const point=(x,y,r,c=G,bg=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+bg+'" stroke-width="1.8"/>'
const poly=(p,c,w=3)=>'<polyline points="'+p.map(z=>z.join(',')).join(' ')+'" stroke="'+c+'" stroke-linejoin="round" stroke-width="'+w+'" fill="none"/>'
const draw=(k,h,s)=>svg(k+'9',510,h,s,el(k).closest('article').querySelector('h3').textContent)
const fmt=n=>BigInt(n).toLocaleString('en-US'), Q=s=>{let [n,d='1']=s.split('/');return Number(BigInt(n)*100000000000000n/BigInt(d))/1e14}
const decimal=x=>x.toFixed(6), per=x=>(100*x).toFixed(3)+'%', flag=(x,y,w,label,bg=P,c=I)=>rect(x,y,w,36,bg)+txt(x+w/2,y+23,label,c,15,'middle',600)
const diag=(x,y,label,c)=>point(x,y-5,5,c)+txt(x+10,y,label,F,13,'start')
const J=A.bridges.mini
J.words.forEach((h,i)=>add('pick',h.join(''),i))
bind('eye pick',()=>{
 const j=num('pick'),w=J.words[j],i=idx('eye'),x=k=>50+102*k
 let y=2,s=''
 for(let t=0;t<5;t++){
  if(t>0){s+=line(x(t-1)+20,65,x(t)-20,65,I,1.8)+txt(x(t)-51,52,w[t-1],R,18,'middle',670);y^=w[t-1]}
  const sel=i===1?t===3:i===0?t===4:true
  s+=point(x(t),65,22,sel?G:I)+txt(x(t),71,y,W,18)+txt(x(t),111,t?'After '+t:'Input',F,13)
 }
 s+=txt(50,147,'Start',F)+txt(230,147,'After 3 calls',F)+txt(413,147,'After 4 calls',F)
 for(let k=0;k<3;k++){
  let yy=162+k*43
  s+=flag(13,yy,74,k+1)+flag(163,yy,134,J.prior[j][k]||'fails',i===1?Y:P)+flag(345,yy,134,J.map[k]||'fails',i===0?Y:P)
 }
 draw('trace',306,s)
 let key=k=>i===0?'a':i===1?J.prior[k].join(''):k
 let same=J.words.filter((_,k)=>key(k)===key(j))
 set('route',same.length+' compatible '+(same.length===1?'history':'histories')+' with this observation\n'+same.map(h=>h.join('')).join('   ·   '))
 const loc=[[99,133],[373,45],[373,207],[373,268],[373,106]]
 s=txt(98,20,'Slot A',F)+txt(373,20,'Slot B',F)
 for(let [u,v] of J.edges)s+=line(...loc[u],...loc[v],R,3)
 loc.forEach(([a,b],k)=>{
   if(j===k)s+=rect(a-62,b-24,124,48,Y)
   s+=flag(a-55,b-18,110,J.words[k].join(''),k===0?I:G,W)
 })
 s+=txt(184,226,'Common last call 2',R,14)+txt(184,251,'Pull back to call 3',I,14)
 draw('conflict',306,s)
 set('edge',J.edges.some(z=>z.includes(j))?'This history has a common-suffix conflict. Reversibility preserves the earlier distinction.':'No forced edge at this stop. A different last call need not preserve the comparison.')
})
bind('step',()=>{
 let j=idx('step'),p=[[8,23],[180,23],[352,23],[352,117],[180,117],[8,117]],s=''
 for(let [l,r] of [[0,1],[1,2],[2,3],[2,4],[1,4],[4,5]]){
   let [x,y]=p[l],[u,v]=p[r],c=[l,r].includes(j)?G:L
   s+=line(x+75,y+18,u+75,v+18,c,3)
 }
 p.forEach(([x,y],k)=>s+=flag(x,y,150,el('step').options[k].textContent,j===k?G:P,j===k?W:I))
 draw('logic',177,s)
 set('rule',['A successful call takes x to x XOR a when B(x,a) = 1.','Every successful starting point and every miss belong to the complete map.','Only a declared observation can distinguish a spelling from its peers.','A single code must answer every permitted challenge.','Strip a common final letter. If the earlier states had to differ, they still must.','At a binary fork of mass split p, the local squared loss is 4p(1−p).'][j])
})
const kinds=['same','hit','silent'],labels=['Return','Hit','Other silent']
let last=0
bind('rank t kind',()=>{
 const n=num('rank'),v=A['rank'+n].layers
 if(last!==n){el('t').min=n+2;el('t').max=v.length;el('t').value=n===4?8:10;last=n}
 let t=num('t'),row=v[t-1],q=el('kind').value,N=row.endpoints[q],mx=Math.max(...Object.values(row.endpoints)),s=''
 set('date',t);set('mult',fmt(N));set('numTag','Rank '+n+'   ·   '+t+' calls   ·   '+labels[kinds.indexOf(q)])
 set('bits',Math.ceil(Math.log2(N))+' bits')
 set('peak',fmt(row.private)+' slots  ·  '+Math.ceil(Math.log2(row.private))+' bits')
 kinds.forEach((k,i)=>{
  let y=27+83*i,b=row.endpoints[k]
  s+=txt(12,y,labels[i],I,16,'start',600)+txt(495,y,fmt(b),I,16,'end')+rect(12,y+13,483,25,P)+rect(12,y+13,483*b/mx,25,k===q?G:B)
 })
 draw('ends',258,s)
 set('endmsg',(Math.log2(N)).toFixed(6)+' bits under uniform conditional weights.\nFixed width rounds up and uses no prior.')
 let full=1n,series=v.map(r=>{full+=BigInt(r.words);return [Math.log2(Number(full)),Math.log2(r.dated),Math.log2(r.width)]})
 let top=Math.ceil(series.at(-1)[0]/10)*10,X=i=>48+i*441/(v.length-1),Y=y=>278-218*y/top
 s=diag(49,19,'All histories',I)+diag(205,19,'Dated effect',R)+diag(363,19,'Effect alone',G)
 for(let j=0;j<=top;j+=top/4)s+=line(47,Y(j),491,Y(j))+txt(38,Y(j)+5,j,F,13,'end')
 s+=line(X(t-1),41,X(t-1),278,B,1.7,'4,4')
 for(let j=0;j<3;j++){
  let c=[I,R,G][j]
  s+=poly(series.map((r,i)=>[X(i),Y(r[j])]),c,j===1?5:2.5)+point(X(t-1),Y(series[t-1][j]),5,c)
 }
 for(let i=0;i<v.length;i++)if(i===0||(i+1)%Math.ceil(v.length/6)===0)s+=txt(X(i),298,i+1,F,13)
 draw('trend',327,s+txt(270,321,'Calls',F,13))
 set('trendmsg','All prefixes    '+fmt(v.slice(0,t).reduce((x,r)=>x+BigInt(r.words),1n))+'\nEffect and duration    '+fmt(row.dated)+'\nEffect alone    '+fmt(row.width))
 set('byrank',row.by_rank.map(k=>'Span rank '+k.rank+'   ·   '+fmt(k.words)+' words\n'+Object.entries(k.counts).map(([a,b])=>fmt(b)+' effects × '+fmt(a)).join('\n')).join('\n\n'))
})
A.minimax.forEach((r,i)=>add('panel',r.rank+'D · '+labels[kinds.indexOf(r.kind)]+' · '+fmt(r.m)+' messages',i))
el('panel').value=5
function showPlan(){
 const g=A.minimax[num('panel')], r=g.shape[num('shape')],s=['1','3','4','5'].map((z,i)=>z+'-cells   '+fmt(r[i])).join('     ·     ')
 set('shapeMsg',s+'\nProbability of this plan   '+per(Q(r[4])))
}
el('shape').oninput=showPlan
bind('panel',()=>{
 const g=A.minimax[num('panel')],e=Q(g.error),v=Q(g.value)
 let s=''
 ;[['Question known before encoding',0,I],['Late bit · private classical coins',.5,R],['Late bit · common random code',e,G],['Whole history · private coins',.5,I],['Whole history · quantum or shared',1-g.m/g.n,B]].forEach(([k,p,c],i)=>{
 let y=23+60*i;s+=txt(10,y,k,I,15,'start',580)+txt(500,y,per(p),c,16,'end',650)+rect(10,y+10,490,16,P)+rect(10,y+10,980*p,16,c)
 })
 draw('prices',308,s)
 set('score',fmt(g.n)+' histories · '+fmt(g.m)+' messages\nShared late-bit error  '+(Number(g.floor)/1e12).toFixed(12)+'  (rounded down)')
 let x=i=>44+32.7*i,Y=y=>254-208*(y-.38)/.08
 s=txt(47,23,'Per-merge cost',F,14,'start')+txt(496,23,'Optimum '+v.toFixed(6),G,14,'end',650)
 for(let t of [.38,.4,.42,.44,.46])s+=line(41,Y(t),502,Y(t))+txt(34,Y(t)+4,t.toFixed(2),F,12,'end')
 for(let [i,z] of g.bound.entries()){
  const y=Y(Q(z))
  s+=rect(x(i)+3,y,23,254-y,i>=1&&i<=3?G:B,3)+txt(x(i)+14,275,i+2,I,13)
 }
 draw('lower',308,s+line(42,Y(v),503,Y(v),R,2,'5,4')+txt(270,302,'Cell size',F,13))
 set('odds','Adversarial positive counts\n'+g.j.map((k,i)=>fmt(k)+' at '+['1','3/2','2'][i]+' odds').join('   ·   '))
 el('shape').replaceChildren()
 g.shape.forEach((r,i)=>add('shape','Plan '+(i+1)+'  ·  '+per(Q(r.at(-1))),i))
 showPlan()
 s=txt(11,22,'Share of merges by group size',F,15,'start')
 g.w.forEach((w,i)=>{let y=43+40*i;s+=txt(12,y+16,(i+3)+'',I,16,'start',650)+rect(45,y,354,21,P)+rect(45,y,354*Q(w),21,[G,B,R][i])+txt(487,y+16,per(Q(w)),I,15,'end')})
 draw('weights',169,s)
 set('rational',JSON.stringify(g,null,2))
})
let flips=[0,0]
function sphere(){
 const k=idx('basis'),b=flips[k],X=x=>172+119*x,Z=z=>162-119*z
 let s=point(172,162,119,P,L)+line(26,162,319,162,F,1.2)+line(172,16,172,305,F,1.2)
 s+=txt(326,167,'X')+txt(169,13,'Z')
 let z=Math.SQRT1_2
 s+=line(X(-z),Z(-z),X(z),Z(z),B,3,'6,4')+point(X(z),Z(z),6,B)
 let y=k?0:(b?-1:1),v=k?(b?-1:1):0
 s+=line(X(0),Z(0),X(y),Z(v),G,5)+point(X(y),Z(v),9,G)
 s+=txt(418,63,'Working bit',F)+txt(418,108,b,I,35,'middle',700)+line(351,131,485,131)
 s+=txt(418,169,'Expectation',F)+txt(418,198,b?'−1/√2':'+1/√2',G,22,'middle',650)
 s+=txt(418,244,'Correct',F)+txt(418,272,'85.355%',I,20)
 draw('sphere',346,s+diag(26,337,'State',G)+diag(159,337,'Common readout axis',B))
 set('state','First parity '+flips[0]+'   ·   second parity '+flips[1]+'\nThe selected history responds only to its own toggle.')
}
el('first').onclick=()=>{flips[0]^=1;sphere()}
el('second').onclick=()=>{flips[1]^=1;sphere()}
el('clear').onclick=()=>{flips=[0,0];sphere()}
bind('basis',sphere)
bind('cases err',()=>{
 let n=num('cases'),j=num('err'),X=i=>45+449*i/50,Y=y=>286-212*(y/n-.85)/1.22
 function widths(k){
    let b=(100-2*k)**2
    return [Math.max(2*Math.ceil(n/2),Math.ceil(2*n*b/10000)),b<=5000?2*Math.ceil(n/2):n+Math.ceil(n*b/10000)]
 }
 let s=diag(42,19,'Lower',G)+diag(168,19,'Construction',B)+diag(340,19,'Classical',R)
 s+=txt(45,49,'Dimensions',F,13,'start')
 for(let y of [n,Math.round(1.5*n),2*n])s+=line(45,Y(y),493,Y(y))+txt(34,Y(y)+5,y,F,14,'end')
 s+=line(45,Y(2*n),493,Y(2*n),R,5)
 let curves=[[],[]]
 for(let k=0;k<50;k++){
  let [l,h]=widths(k)
  if(h>l)s+=rect(X(k),Y(h),9.1,Y(l)-Y(h),'#dce7f7',0)
  for(let u=0;u<2;u++)curves[u].push([X(k),Y(u?h:l)],[X(k+1),Y(u?h:l)])
 }
 s+=poly(curves[1],B,2.8)+poly(curves[0],G,2.5)
 for(let i=0;i<=50;i+=10)s+=txt(X(i),306,i+'%',F,13)
 const [l,h]=widths(j)
 s+=line(X(j),52,X(j),285,I,1.5,'3,3')+point(X(j),Y(h),5,B)+point(X(j),Y(l),5,G)
 draw('bands',346,s+txt(267,337,'Error sampled at whole percentages below 50%',F,13))
 set('casesV',n);set('errV',j+'%')
 set('toggleMsg','Classical   '+2*n+'    ·    Quantum   '+(l===h?l+' exactly':l+' to '+h)+'\n'+(l===h?'The upper and lower certificates agree.':'A gap remains for this tolerance.'))
})
const entropy=p=>p<=0||p>=1?0:-p*Math.log2(p)-(1-p)*Math.log2(1-p)
bind('mass ask',()=>{
 let p=num('mass')/100,k=idx('ask'),X=i=>50+4.32*i,Y=y=>243-175*y
 let s=diag(49,17,'Squared loss',G)+diag(212,17,'Entropy',B)+diag(348,17,'Guess error',R)
 for(let u of [0,.25,.5,.75,1])s+=line(48,Y(u),482,Y(u))+txt(39,Y(u)+5,u,F,13,'end')+txt(X(100*u),265,u,F,13)
 for(let [f,c] of [[p=>4*p*(1-p),G],[entropy,B],[p=>Math.min(p,1-p),R]]){
   s+=poly(Array.from({length:101},(_,i)=>[X(i),Y(k?0:f(i/100))]),c,2.8)
   s+=point(X(p*100),Y(k?0:f(p)),5,c)
 }
 s+=line(X(100*p),49,X(100*p),244,I,1.5,'4,3')
 draw('loss',301,s+txt(263,292,'Mass of 1112',F,14))
 set('massV',p.toFixed(2))
 const m=k?-1:2*p-1,u=1-m*m
 set('residual','m = '+m.toFixed(2)+'   ·   b₀ = '+u.toFixed(4)+'   ·   b₁ = '+(m*u).toFixed(4)+'\nFourth return '+(1-8*u*m*m).toFixed(5)+'   ·   Bayes sign '+(m===0?'tie':m>0?'+1':'−1'))
})
bind('lag',()=>{
 let t=num('lag'),w=A.bridges.cycle,s='',bits=(w+w).slice(t,t+9)
 for(let i=0;i<512;i++){
   let k=(i-t+512)%512, x=17+15*i%480,y=9+13*Math.floor(i/32)
   s+=rect(x,y,13,11,k<9?k===0?R:Y:w[i]==='1'?G:P,1)
 }
 s+=txt(17,240,'Nine signs at the chosen phase',F,14,'start')
 for(let i=0;i<9;i++)s+=flag(17+i*53,252,46,bits[i],i?Y:R,i?I:W)
 draw('phase',301,s)
 set('lagV',t);set('lagMsg',bits+'   ·   phase '+t+' of 512\nThe joint window occurs exactly once per orbit.')
})
bind('data pos',()=>{
 let b=num('data'),t=num('pos'),w=[...A.bridges.header,...A.bridges.loops[b]]
 let s='',x=1,x0=1
 for(let r=0;r<2;r++){
  let y=33+146*r
  s+=txt(12,y,r?'Data block '+b:'Header',I,16,'start',600)
  for(let j=0;j<6;j++){
    let i=r*6+j,a=w[i],X=84+70*j
    x^=a
    if(i<t)x0=x
    s+=flag(X,y+12,57,a,i===t-1?R:i<t?I:P,i<t?W:I)
    s+=flag(X,y+53,57,x,i===t-1?Y:i<t?G:P,i<t&&i!==t-1?W:I)
  }
  s+=txt(9,y+35,'Actor',F,14,'start')+txt(9,y+76,'Target',F,14,'start')
 }
 draw('letters',297,s);set('posV',t)
 set('actorMsg','Input 1   →   current target '+x0+'\n'+(t>=6?'Only start 1 remains feasible.':'The header is still being formed.'))
})
bind('block',()=>{
 let n=num('block'),X=i=>51+i*1.71,Y=y=>240-y*.73
 function sparse(n){
   if(n<2)return n
   let a=1,k=1
   while(4*a<=n){a*=4;k*=3}
   return k+Math.floor((n-a)*2*k/(3*a))
 }
 let s=diag(52,22,'All blocks free',I)+diag(234,22,'Sparse permission',G)
 for(let j of [0,64,128,192,256])s+=line(50,Y(j),490,Y(j))+txt(39,Y(j)+5,j,F,13,'end')+txt(X(j),261,j,F,13)
 s+=line(X(n),41,X(n),241,B,1.5,'4,3')+line(X(0),Y(0),X(256),Y(256),I,3)
 s+=poly(Array.from({length:257},(_,i)=>[X(i),Y(sparse(i))]),G,3)
 draw('stages',297,s+point(X(n),Y(sparse(n)),6,G)+point(X(n),Y(n),6,I)+txt(260,287,'Completed blocks',F))
 set('blocksV',n)
 set('growth','At '+(6*n+6)+' calls the two bit counts are '+n+' and '+sparse(n)+'.\nSparse schedule exponent   log₄ 3 ≈ 0.79248.')
})
})()
