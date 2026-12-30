;(()=>{
const {contact:d,precision:r}=D.seven
const panel=(id,h,s,desc)=>svg(id,520,h,s,desc)
const n=id=>+$(id).value, put=(id,s)=>$(id).textContent=s, txt=(x,y,t,c='em',z=14,a='middle')=>text(x,y,t,c,z,a)
const bind=(ids,f)=>{for(const id of ids.split(' '))$(id).oninput=f;f()}
const pairs=['00','01','10','11'], names='ABCD', gold='#ffdfa4',faint='#e8f0ef'
const box=(x,y,w,h,t,c=ink,cl='white')=>rect(x-w/2,y-h/2,w,h,c,7)+txt(x,y+5,t,cl,15)
const arrow=(x,y,u,v,c,w=2)=>{
 let a=Math.atan2(v-y,u-x)
 return line(x,y,u,v,c,w)+[-1,1].map(j=>line(u,v,u-9*Math.cos(a+j*.48),v-9*Math.sin(a+j*.48),c,w)).join('')
}
bind('x7 y7 call7 mode7',()=>{
 const x=n('x7'),y=n('y7'),a=n('call7'),mode=$('mode7').value,m=2*x+y
 const z=d.contacts[4*a+m],dest=z.slice(3).join('')
 let s=rect(4,32,134,210,faint,18)+rect(382,32,134,210,faint,18)
 s+=txt(71,60,'Expression L')+txt(449,60,'Expression R')+txt(260,24,'Shared port')
 for(let i=0;i<4;i++){
   let h=65+48*i,l=Math.floor(i/2)===x,q=i%2===y
   s+=line(71,130,233,h,l?green:'#ced9d6',l?3:1)+line(287,h,449,130,q?blue:'#ced9d6',q?3:1)
   s+=box(260,h,57,35,pairs[i],i===m?gold:i===3-m?faint:ink,i===m||i===3-m?'em':'white')
 }
 s+=box(71,130,72,42,'x = '+x,green)+box(449,130,72,42,'y = '+y,blue)
 s+=txt(71,216,'u = x','cold')+txt(449,216,'v = y','em')
 s+=txt(260,267,'One intersection   ·   (u, v) = ('+x+', '+y+')')
 panel('port7',284,s,'Sovereign left and right ends with four possible contact values')
 put('portmsg7','Matched '+pairs[m]+'   →   output '+dest+'   ·   parity '+a+'\nIndividual updates at fixed match are permutations.')
 s=txt(68,25,'Inputs')+txt(258,25,'Undo data')+txt(448,25,'Outputs')
 const Y=i=>64+53*i
 let count=0
 for(let i=0;i<4;i++){
    const row=d.contacts[4*a+i],j=row[3]*2+row[4],u=Y(i),v=Y(j),ok=pairs[j]===dest&&(mode==='hide'||i===m)
    count+=+ok
    const c=ok?(i===m?green:rust):'#c8d8d4',t=mode==='bit'?'x = '+row[1]:mode==='hide'?'hidden':pairs[i]
    s+=line(100,u,219,u,c,ok?3:1,'')+line(297,u,415,v,c,ok?3:1,ok?'':'4 3')
    s+=box(68,u,68,34,pairs[i],ok?c:faint,ok?'white':'em')+box(258,u,84,31,t,ok?gold:faint,'em')
 }
 pairs.forEach((v,j)=>{s+=box(448,Y(j),68,34,v,v===dest?ink:faint,v===dest?'white':'em')})
 s+=txt(260,267,count===2?'Two inputs collide':'Unique inverse on the admitted inputs',count===2?'hot':'cold')
 panel('fibres7',284,s,'Pair images and reverse candidates given the available receipt')
 put('fibmsg7',count+' possible input'+(count===2?'s':'')+'   ·   '+(count===2?'closed collision':'resolved')+'\n'+(mode==='bit'?'Charge one external binary digit per unreversed call.':mode==='hide'?'Reversibility requires a larger carrier.':'The retained witness includes the missing digit.'))
})
bind('horizon7',()=>{
 const T=n('horizon7'),row=d.sizes[T-1]
 put('steps7',T);put('tape7',row[1]+' parity states   ·   '+row[2]+' joint states\n'+row[3]+' hidden slots per exposed pair at the last step')
 let s=txt(10,18,'Memory bits','em',13,'start')
 const X=t=>16+51*t,Y=i=>171-i*13.5
 for(let t=1;t<=9;t++){
  s+=rect(X(t)-15,Y(t+1),31,27,t===T?rust:gold,1)
  if(t>1)s+=rect(X(t)-15,Y(t-1),31,13.5*(t-1),t===T?ink:green,1)
  s+=txt(X(t),190,t,t===T?'hot':'',13)
 }
 s+=txt(240,213,'Calls','',13)+txt(145,18,'2 exposed','hot',13)+txt(313,18,'T−1 hidden','cold',13)
 panel('ledger7',218,s,'Exact memory bits for both initial endpoints')
})
bind('edgeA7 edgeB7 edgeD7 bank7 log7',()=>{
 let active=['A','B','D'].map(k=>$('edge'+k+'7').checked),b=$('bank7').selectedIndex,t=n('log7')
 let q=d.designs.find(o=>o.bank===b&&o.active.every((v,j)=>v===active[j])),k=q.d
 let best=[]
 function visit(i,h){
    if(h.includes(i)){best=[i,...h];return}
    let z=[i,...h]
    if((!best.length||new Set(best).size===best.length)&&z.length>best.length)best=z
    for(let [a,j] of q.edges)if(i===j)visit(a,z)
 }
 visit(b,[])
 let pos=[[60,107],[230,54],[230,209],[405,107]],s=''
 for(const [i,j] of q.edges){
   const [x,y]=pos[i],[u,v]=pos[j],on=best.some((a,l)=>a===i&&best[l+1]===j),c=on?(k?green:rust):gray
   let ang=Math.atan2(v-y,u-x)
   if(i===3&&j===0)s+=path('M405,83 Q228,-61 60,83',c,on?3:2)+arrow(74,72,60,83,c,2.3)
   else s+=arrow(x+25*Math.cos(ang),y+25*Math.sin(ang),u-25*Math.cos(ang),v-25*Math.sin(ang),c,on?3:1.8)
 }
 const [x,y]=pos[b],U=b===0?60:b===1?407:b===2?405:465,V=b===1?43:b===3?211:253
 let an=Math.atan2(V-y,U-x)
 s+=arrow(x+25*Math.cos(an),y+25*Math.sin(an),U-36*Math.cos(an),V-20*Math.sin(an),blue,2.5)+box(U,V,80,35,'Bank',blue)
 pos.forEach(([x,y],i)=>{s+=dot(x,y,23,best.includes(i)?(k?green:rust):ink)+txt(x,y+6,names[i],'white',17)})
 panel('arrows7',286,s,'Current guard graph including coincident overwrites')
 put('path7',(k?'Longest chain':'Feedback walk')+'   '+best.map(v=>names[v]).join(' → ')+' → bank\n'+(k?'Depth '+k+'   ·   power '+k+'/'+(k+1):'Cycle reaches the bank   ·   power 1'))
 put('logtag7',t)
 const f=k?k/(k+1):1,X=x=>48+6.85*x,Y=v=>242-3.25*v
 s=txt(46,20,'log₂ Tᵅ','em',14,'start')
 for(let l=0;l<=64;l+=16)s+=line(48,Y(l),486,Y(l),'#d7e2df')+txt(36,Y(l)+5,l,'',12,'end')+txt(X(l),263,l,'',12)
 for(let j=1;j<=5;j++){let a=j===5?1:j/(j+1);s+=line(48,Y(0),X(64),Y(a*64),a===f?green:gray,a===f?4:1.6)}
 s+=line(X(t),Y(0),X(t),Y(f*t),rust,2,'4 3')+dot(X(t),Y(f*t),6,rust,'white')+txt(258,284,'log₂ T','',13)
 panel('powers7',290,s,'Growth power highlighted for the selected contact dependencies')
 put('growth7','α = '+f.toFixed(4)+'   ·   Tᵅ = 2^'+(t*f).toFixed(2)+'\n'+(k?'Sampled watches move to strictly lower heights.':'Recurrent folding merges incompatible demands.'))
})
bind('beta7 frac7',()=>{
 let v=n('beta7')/100,c=n('frac7')/400,base=Math.log(4/3)
 put('b7',v.toFixed(2));put('ctag7',c.toFixed(4))
 const X=t=>50+438*t,Y=t=>233-186*t
 let s=txt(50,21,'Power of memory bits','em',13,'start')
 for(let j=0;j<=4;j++){
   let v=j/4
   s+=line(50,Y(v),488,Y(v),'#d7e2df')+txt(41,Y(v)+4,v,'',12,'end')+txt(X(v),252,v,'',12)
 }
 s+=line(50,Y(1),488,Y(1),rust,4)+line(50,Y(.5),X(.5),Y(.5),green,4)+line(X(.5),Y(.5),488,Y(1),green,4)
 s+=line(X(v),Y(0),X(v),Y(1),ink,1.5,'3 4')+dot(X(v),Y(Math.max(.5,v)),6,ink,'white')
 s+=txt(130,39,'Classical','hot')+txt(134,128,'Quantum','cold')+txt(268,276,'Power b of T in r = ln ln(1/ε)','',13)
 panel('precision7',286,s,'Unrestricted memory powers versus the power of the double log precision')
 put('law7','Quantum power '+Math.max(.5,v).toFixed(2)+'   ·   classical 1.00\n'+(v===1?'Exact rate ln(4/3) in natural units.':v>=.5?'Matching leading quantum equivalent.':'Power matched. Leading cost still open.'))
 const data=D.seven.rate, rows=data.rows, rate=([i,l,h])=>(l+h)/2/data.scale
 const R=x=>X(x/.15), Z=x=>Y(x/.32),cut=.1094455
 s=txt(50,21,'ln D / T   ·   natural units','em',13,'start')
 for(let k=0;k<=3;k++)s+=line(50,Z(k/10),488,Z(k/10),'#d7e2df')+txt(41,Z(k/10)+4,(k/10).toFixed(1),'',12,'end')
 for(let k=0;k<=5;k++)s+=txt(R(k*.03),252,(k*.03).toFixed(2),'',12)
 s+=line(50,Z(base),488,Z(base),rust,1.8,'4 3')+line(50,Z(0),488,Z(.15),gray,2.4,'4 4')
 s+=line(R(cut),Z(0),R(cut),Z(base),rust,2,'4 3')
 for(let i=0;i<60;i++)s+=line(R(i/400),Z(rate(rows[i])),R((i+1)/400),Z(rate(rows[i+1])),green,3.4)
 s+=txt(155,53,'ln(4/3) ≈ 0.28768','hot',13)+txt(418,112,'c* ≈ 0.10945','hot',13)
 let row=rows[n('frac7')],v0=rate(row)
 s+=line(R(c),Z(0),R(c),Z(v0),ink,1.6,'4 3')+dot(R(c),Z(v0),5,ink,'white')+txt(270,276,'c = r / T','',13)
 panel('rate7',286,s,'Matched asymptotic natural rate and the full determinant lower bound')
 put('rateMsg7',c===0?'Sublinear bits at r = o(T).\nThe rate is zero.':(c>cut?'Exact plateau · ln(4/3)':'Interior · shared slots')+'\n'+(row[1]/data.scale).toFixed(10)+' ≤ rate ≤ '+(row[2]/data.scale).toFixed(10))
})
const rational=s=>s.split('/').map(Number).reduce((x,y)=>x/y)
bind('pairIndex7',()=>{
 const i=n('pairIndex7'),z=r.gram[i-3],v=z.map(rational)
 let s=box(80,103,142,47,'h = 2^−'+i,ink)
 for(let [k,h,label,c] of [[1,34,'Reset · main',blue],[4,103,'Reset · mark',green],[2,172,'Gate',rust]]){
   s+=arrow(151,103,255,h,c,2.5)+box(380,h,240,47,label+'   '+v[k].toFixed(7),c)
 }
 panel('route7',207,s,'Separations after the three possible continuations')
 put('hTag7',i);put('gramMsg7','z = '+z[3]+'   ·   h₁ = '+z[4]+'\nSame position and legal gate Grams both match.')
})
const H=(x,y)=>!x||!y?0:x*Math.log2(1+y/x)+y*Math.log2(1+x/y)
bind('angle7 ratio7 split7',()=>{
 const deg=n('angle7'),a=deg*Math.PI/180,r=n('ratio7')/10,e=n('split7')/1000,p=(1-Math.cos(a))/2
 const entropy=H(p,1-p),val=(H(1-p,p*r)+H(p,(1-p)*r))/2
 put('angletag7',deg+'°');put('rtag7',r.toFixed(1));put('etag7',e.toFixed(3))
 let s=dot(139,130,107,'#f3f6f5',gray)
 for(let k=0;k<2;k++)for(let j=0;j<2;j++){
   let t=k*a+j*Math.PI/2,x=99*Math.cos(t),y=99*Math.sin(t),c=k?green:blue
   s+=line(139-x,130+y,139+x,130-y,c,3,j?'6 4':'')+dot(139+x,130-y,4,c)
 }
 s+=txt(279,58,'Two origin tests','em',15,'start')+txt(279,87,'Solid lines   ·   X','','13','start')+txt(279,110,'Dashed lines   ·   Y','','13','start')
 for(let j=0;j<2;j++)s+=line(280,146+j*30,313,146+j*30,j?green:blue,3)+txt(324,151+j*30,'Command '+(j+1),'em',13,'start')
 s+=txt(280,215,'p = '+p.toFixed(6),'em',14,'start')
 panel('plane7',255,s,'The two projectors in a common Jordan plane')
 put('jmsg7','Per unit X weight   ·   h₂(p) = '+entropy.toFixed(6)+'\nAmbiguity '+val.toFixed(6)+'   ≤   support '+(2.1*entropy+.043*r).toFixed(6))
 const X=x=>58+x*5400,Y=x=>232-(x-1.266)*2320,C=x=>Math.max(1.270450366546,1.270541306944+(.120920709-.043-1.6*x)/2)
 s=txt(55,15,'Bits per update','em',13,'start')
 for(let i=0;i<5;i++){let y=1.27+.02*i;s+=line(55,Y(y),491,Y(y),'#d7e2df')+txt(47,Y(y)+4,y.toFixed(2),'',12,'end')}
 for(let i=0;i<=4;i++)s+=txt(X(.02*i),253,(.02*i).toFixed(2),'',12)
 s+=line(58,Y(1.270541306944),490,Y(1.270541306944),rust,3,'6 4')+txt(406,Y(1.270541306944)-15,'Competitive ceiling','hot',13)
 for(let i=0;i<80;i++)s+=line(X(i/1000),Y(C(i/1000)),X((i+1)/1000),Y(C((i+1)/1000)),green,3)
 s+=line(X(e),38,X(e),232,ink,1,'4 4')+dot(X(e),Y(C(e)),5,ink,'white')+txt(274,275,'One row’s unused-sign information','',13)
 panel('line7',284,s,'Lower constraint as a function of the information retained in a single row')
 put('floor7','Cost floor ≈ '+C(e).toFixed(7)+' bits\n'+(e<=.0487?'Excluded at the competitive cost.':'No exclusion from this row threshold alone.'))
})
})()
