;(()=>{
const a=D.eight, id=x=>document.getElementById(x+'8'), val=x=>id(x).value, num=x=>+val(x), idx=x=>id(x).selectedIndex, set=(x,t)=>id(x).textContent=t
const I='#102c3d',G='#00786e',R='#b8441e',B='#315eb0',P='#eaf2ef',W='#fff',Y='#ffe1a5',L='#c0d3d0',F='#4b6571'
const tx=(x,y,t,c=I,r=14,anc='middle',bold=450)=>'<text x="'+x+'" y="'+y+'" text-anchor="'+anc+'" fill="'+c+'" style="fill:'+c+';font:'+bold+' '+r+'px system-ui">'+t+'</text>'
const path=(x,y,X,Y,c=L,w=2,d='')=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+w+'" stroke-dasharray="'+d+'"/>'
const point=(x,y,r,c=G,st=W)=>'<circle cx="'+x+'" cy="'+y+'" r="'+r+'" fill="'+c+'" stroke="'+st+'" stroke-width="1.5"/>'
const box=(x,y,w,h,c=P)=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" rx="6" fill="'+c+'"/>'
const label=(x,y,w,t,c=I)=>box(x,y,w,38,c)+tx(x+w/2,y+24,t,c===Y||c===P?I:W,14,'middle',600)
const draw=(x,h,s)=>svg(x+'8',510,h,s,id(x).closest('article').querySelector('h3').textContent)
const pick=(k,v,t)=>id(k).add(new Option(t,v)),bind=(xs,f)=>{xs.split(' ').forEach(k=>id(k).oninput=f);f()}
const rat=t=>t.split('/').map(Number).reduce((x,y)=>x/y), fmt=x=>x.toLocaleString('en-US')
bind('stage',()=>{
 const i=idx('stage'),pos=[[174,5],[22,77],[326,77],[174,149],[22,221],[326,221],[174,293]]
 let s=''
 for(let [k,j] of [[0,1],[0,2],[1,3],[2,3],[3,4],[3,5],[4,6],[5,6]]){
  let [x,y]=pos[k],[u,v]=pos[j],c=i===k||i===j?G:L
  s+=path(x+81,y+38,u+81,v,c,2.5)+point(u+81,v,4,c,c)
 }
 pos.forEach(([x,y],j)=>{s+=label(x,y,162,id('stage').options[j].textContent,j===i?G:P)})
 draw('flow',342,s)
 set('stageText',['Declare each legal continuation, including actual undo and refusal tests.','A nonempty singleton answer is forced. A missing case gives no default answer.','Specify who can score which joint cell. A restricted score can hide a collision.','Use one lottery over plans for every opponent and private case. Dual events witness its exact loss.','Cover by feasible subsets. Each minimal failure forbids a monochromatic repair.','Check simultaneous transport, common decoding and the full cost of every hidden coordinate.','For a real release, retain correlations across the actual undo. Test the entire cylinder.'][i])
})
bind('repair',()=>{
 const k=num('repair')
 let s=tx(69,37,'Case',F)+tx(246,37,'Available actions',F)+tx(452,37,'Win',F)
 for(let j=0;j<3;j++){
   s+=tx(165+82*j,64,j)
   let y=79+76*j
   let chosen=k===2?(j===2?0:2):0
   s+=label(29,y+7,78,k===2?j+' → '+(j===2?1:0):j,I)
   for(let l=0;l<3;l++){
     let on=k===1||l===chosen
     s+=box(130+l*82,y,70,52,on?(l===j?R:G):P)+tx(165+l*82,y+31,l===j?'Lose':'Win',on?W:F)
   }
   s+=tx(452,y+31,k===1?'⅔':chosen!==j?'1':'0',k===1||chosen!==j?G:R,20,'middle',650)
 }
 s+=tx(255,328,['Pure action 0 · one failed case','One shared distribution · equal weights','Case → message · two pure policies'][k],F)
 draw('triple',342,s)
 set('tripleText',['Worst-case success 0. Every fixed choice loses on its own index.','Worst-case success ⅔. No random policy can beat the uniform average.','Worst-case success 1. Cases 0 and 1 choose action 2. Case 2 chooses 0.'][k])
})
a.dictionary.forEach(e=>pick('word',e.index,String(e.index).padStart(2,'0')+'  '+e.token))
id('word').value=25
bind('word',()=>{let e=a.dictionary[idx('word')];set('definition',e.signature);set('rule',e.deterministic_rule);set('kind','Dictionary flag '+e.paid_change_cost+'   ·   '+e.lean_anchor)})
a.games.plans.forEach((p,j)=>pick('policy',j,p.local.slice(0,2).join('')+'  /  '+p.local.slice(2).join('')))
pick('policy',16,'Shared lottery');id('policy').value=16
bind('policy',()=>{
 let k=num('policy'),p=a.games.plans,s=tx(255,24,'Private cases xy',F)
 for(let i=0;i<4;i++){
   let j=126+i*88;s+=tx(j,54,['00','01','10','11'][i],I,16,'middle',650)
   for(let q=0;q<16;q++){
     let on=k===16?a.games.mix.includes(q):q===k,ok=p[q].win[i]
     s+=box(j-38,65+q*15,76,13,on?(ok?G:R):ok?'#caddd6':'#f0d2c3')
     if(on&&!i)s+=tx(75,76+q*15,p[q].local.join(''),F,12,'end')
   }
   s+=tx(j,326,k===16?'¾':p[k].win[i],G,17,'middle',650)
 }
 draw('private',342,s)
 set('privateText',k===16?'Four equally weighted plans · worst-case win ¾':'A(0), A(1), B(0), B(1) = '+p[k].local.join(', ')+'   ·   '+p[k].win.reduce((x,y)=>x+y)+'/4 won\nRust marks a losing input.')
})
bind('mix reward',()=>{
 let m=num('mix')/100,boxMode=idx('reward'),g=boxMode?1/6:1/4
 set('mt',m.toFixed(2))
 const X=x=>50+419*x,Y0=x=>288-850*x
 let s=tx(50,28,'Loss relative to the ideal guarantee',F,14,'start')
 for(let j=0;j<6;j++)s+=path(50,Y0(j/20),469,Y0(j/20))+tx(42,Y0(j/20)+4,(j/20).toFixed(2),F,12,'end')
 for(let x of [0,.25,.5,.75,1])s+=tx(X(x),308,x,F,13)
 s+=path(X(0),Y0(0),X(1),Y0(g),B,3)+path(X(0),Y0(g),X(1),Y0(0),G,3)
 s+=path(X(m),Y0(0),X(m),Y0(g*Math.max(m,1-m)),I,2,'4 4')+point(X(m),Y0(g*Math.max(m,1-m)),6,R)+tx(250,337,'Plan 1 probability',F)
 draw('security',342,s)
 set('secureText','Worst row loss '+(g*Math.max(m,1-m)).toFixed(5)+'   ·   minimum '+(boxMode?'1/12':'1/8')+' at ½')
})
const primes=a.clocks.rows
primes.forEach((p,i)=>pick('prime',i,'n = '+p.n));id('prime').value=3
const polar=(x,y,r,t)=>[x+r*Math.cos(t),y-r*Math.sin(t)]
bind('prime ticks contract quant',()=>{
 const j=num('prime'),q=primes[j],n=q.n,k=num('ticks')%n,t=2*Math.PI/n,mask=idx('contract'),d=idx('quant')
 let pts=Array.from({length:n},(_,i)=>polar(250,153,125,Math.PI/2-t*i)),s=''
 for(let i=0;i<n;i++)for(let z=i+1;z<n;z++)if(mask||z-i===1||z-i===n-1)s+=path(...pts[i],...pts[z],L,mask?1:2.5)
 s+=path(...pts[k],...pts[(k+1)%n],R,5)
 pts.forEach(([x,y],i)=>{s+=point(x,y,n>19?10:15,k===i?R:mask?I:i===n-1?I:i%2?B:G)+tx(x,y+4,i,W,n>19?10:12)})
 draw('cycle',336,s+tx(250,326,mask?'All pairs conflict':'Highlighted challenge · '+k+' or '+((k+1)%n),F))
 set('tickText',num('ticks'));set('cycleText','Static labels '+(mask?n:3)+'   ·   closed points '+n+'   ·   quantum dimensions '+(mask?n:3)+'\nCurrent case '+k+' modulo '+n)
 const p=d===0?[0,(n-1)/2]:d===1?[0,(n-1)/2,(n+1)/2]:pts.map((_,i)=>i),c=Math.cos(Math.PI/n)
 let w=d===0?[.5,.5]:d===1?[c/(1+c),.5/(1+c),.5/(1+c)]:p.map(()=>1/n)
 let at=i=>polar(155,155,118,i*t),X=0,Y0=0
 s=point(155,155,118,P,L)+path(28,155,281,155)+path(155,29,155,281)
 for(let i=0;i<n;i++)s+=point(...at(i),4,L)
 p.forEach((i,l)=>{
    let [x,y]=at(i);X+=w[l]*x;Y0+=w[l]*y
    s+=path(x,y,...at(p[(l+1)%p.length]),G,2)+point(x,y,6,G)
 })
 s+=point(X,Y0,6,R)+tx(331,64,'Frequencies',F,14,'start')+tx(331,97,d===2?'All '+n:p.join(', '),I,17,'start',650)
 const norm=Math.hypot(X-155,Y0-155)/118
 s+=tx(331,157,'Overlap',F,14,'start')+tx(331,186,norm.toFixed(6),R,17,'start',650)+tx(240,324,'Spectral polygon · one tick',F)
 draw('circle',336,s)
 const report=d===0?'Pair error between '+q.error.map(x=>(x/1e12).toFixed(12)).join(' and '):'Pair error exactly zero.'
 set('clockText',report+'\n'+(mask&&p.length<n?'Full mask impossible at this dimension.':'Selected test uses '+p.length+' dimensions.'))
})
bind('factors',()=>{
 let k=num('factors'),ns=primes.slice(0,k).map(e=>e.n),n=ns.reduce((x,y)=>x*y),m=3**k
 let s=''
 for(let [j,v,c,t] of [[0,n,B,'Points'],[1,m,G,'Quantum']]){
   let width=320*Math.log(v)/Math.log(n)
   s+=tx(78,31+j*42,t,F,14,'end')+box(90,10+j*42,width,30,c)+tx(420,31+j*42,fmt(v),I,14,'start')
 }
 draw('product',96,s)
 set('productText',ns.join(' × ')+'   ·   widths proportional to log dimension')
})
bind('law order',()=>{
 const j=num('order'),o=a.defect[val('law')],b=o.b
 let s=tx(260,23,'bᵢ₊ⱼ   ·   signed moments',F)
 for(let i=0;i<4;i++){
  s+=tx(136+i*85,52,i,F)+tx(68,94+i*57,i,F)
  for(let k=0;k<4;k++){
   const q=rat(b[i+k])
   s+=box(96+i*85,62+k*57,80,52,q>0?G:q<0?R:P)+tx(136+i*85,93+k*57,b[i+k],q?W:I,14)
  }
 }
 draw('gram',325,s+tx(255,313,'Positive in green   ·   negative in rust',F))
 set('gramText','Named residual rank '+o.D+'   ·   forecast rank '+o.hankel+'\n'+(o.labels?'294 original names   ·   '+o.labels+' repaired labels':'b₀ = '+b[0]+'   ·   b₁ = '+b[1]))
 let X=i=>48+i*34,Y0=v=>148-v*100
 s=''
 for(let v of [-1,0,1])s+=path(45,Y0(v),465,Y0(v))+tx(37,Y0(v)+4,v,F,12,'end')
 for(let i=0;i<13;i++){
   let y=Y0(rat(o.c[i]))
   if(i<12)s+=path(X(i),y,X(i+1),Y0(rat(o.c[i+1])),G,2.5)
   s+=point(X(i),y,i===j?7:4,i===j?R:G)+tx(X(i),274,i,i===j?R:F,12)
 }
 draw('returns',325,s+tx(47,22,'cⱼ',F,16)+tx(255,306,'Order j',F))
 set('ordText',j);set('returnText','c('+j+') = '+o.c[j]+'   ·   Toeplitz rank '+o.toeplitz[j]+'\nFourth return '+o.c[4]+'   ·   1 − 8b₂')
})
bind('depth share',()=>{
 let d=num('depth')/100,u=(1-d*d)*num('share')/100,r=Math.sqrt(d*d+u),x=Math.sqrt(u),g=v=>v>=1?0:-(1-v)/2*Math.log2((1-v)/2)-(1+v)/2*Math.log2((1+v)/2)
 let s=path(34,176,205,176,I)+path(34,176,34,12,I)+tx(108,201,'√U',F)+tx(19,26,'d',F)
 for(let i=0;i<90;i++){
    let f=t=>polar(34,176,150,t*Math.PI/180);s+=path(...f(i),...f(i+1),G,2)
 }
 s+=point(34+150*x,176-150*d,6,R)
 for(let [j,k,v,c] of [[0,'Spectral',g(r),B],[1,'Axial',g(d),I],[2,'Conditional',g(Math.sqrt(Math.max(0,1-u))),G]]){
   s+=tx(242,28+56*j,k,F,13,'start')+box(242,36+56*j,192,16,P)+box(242,36+56*j,192*v,16,c)+tx(445,50+56*j,v.toFixed(3),I,13,'start')
 }
 draw('disk',210,s)
 set('diskText','d = '+d.toFixed(2)+'   ·   U = '+u.toFixed(4)+'   ·   r = '+r.toFixed(4)+'   ·   bits')
})
const ps=a.paths.powers.filter(([i,n])=>n<=12).sort((a,b)=>a[0]/a[1]-b[0]/b[1])
ps.forEach(([i,n],k)=>pick('alpha',k,i+'/'+n))
id('alpha').selectedIndex=ps.findIndex(([i,n])=>i===2&&n===5)
bind('alpha h',()=>{
 let [m,n,w,v]=ps[num('alpha')],a0=m/n,t=num('h'),x=1,y=0,s=label(172,12,166,'Reset · 1',I)
 let h=330
 for(let j=0;j<w.length;j++){
   const q=w[j],y0=72+Math.floor(j/3)*67,x0=17+164*((Math.floor(j/3)%2)?2-j%3:j%3)
   if(q==='F')y+=x;else x+=y
   s+=label(x0,y0,147,(j+1)+'   '+q+'   →   '+x+'/'+(x+y),q==='F'?G:B)
 }
 s+=tx(255,Math.max(180,82+Math.ceil(w.length/3)*67),'F · filter      J · restart',F)
 draw('path',Math.max(218,112+Math.ceil(w.length/3)*67),s)
 set('pathText',w.split('').join(' → ')+'   ·   α = '+m+'/'+n+'\n'+fmt(+v)+' vertices allocated before pruning')
 let X=i=>42+5.4*i,Y0=i=>269-2.95*i
 s=tx(42,19,'log₂ Tᵅ',F,14,'start')
 for(let j=0;j<=80;j+=20)s+=path(42,Y0(j),474,Y0(j))+tx(31,Y0(j)+4,j,F,12,'end')+tx(X(j),289,j,F,12)
 for(let q of [.2,1/3,.5,2/3,.8,1,a0])s+=path(42,269,X(80),Y0(80*q),q===a0?G:L,q===a0?4:1.3)
 s+=path(X(t),269,X(t),Y0(t*a0),R,1.5,'4 4')+point(X(t),Y0(t*a0),5,R)
 draw('slope',326,s+tx(250,316,'log₂ T',F))
 set('hor',t);set('slopeText','α = '+a0.toFixed(5)+'   ·   Tᵅ = 2^'+(a0*t).toFixed(3))
})
bind('menu delay',()=>{
 const j=num('delay'),m=idx('menu'),gap=j?(1+j)%4+12-1:0
 const bad=m&&j===1
 let s=''
 for(const [i,t,b,n,v] of [[0,'Requested dates',5,5+j,j],[1,'Compressed residues',1,(1+j)%4,j],[2,'Lifted dates',37,37+gap,gap]]){
  let y=42+103*i
  s+=tx(255,y-13,t,F)+label(26,y,92,b,I)+label(392,y,92,n,G)+path(118,y+19,392,y+19,L,3)+label(165,y,180,i===1?'mod 4':'delay '+v,bad&&i===2?R:Y)
 }
 draw('lift',313,s);set('dt',j)
 set('liftText',bad?'Delay one became '+gap+'. The class changed, so the lift cannot certify this row.':'Delay '+j+' maps to '+gap+' in the same class. Both lifted dates match modulo 3.')
 const words=m?['One exceptional positive delay','Period search can certify YES','All finite horizons may pass','No computable size cutoff']:['Every positive gap repeats','Finite array length l','Reachable row span + LP','Minimum carrier by bounded search']
 s=''
 for(let i=0;i<4;i++){
   s+=label(67,21+77*i,376,words[i],i===3?(m?R:G):i===0?I:P)
   if(i<3)s+=path(255,59+77*i,255,98+77*i,I,2)+point(255,92+77*i,4,I)
 }
 draw('front',313,s)
 set('frontText',m?'RE-complete class with two fair releases. Individual instances may still be decidable.':'Exact finite test for rational recognizable targets, including adaptive repetitions.')
})
})()
