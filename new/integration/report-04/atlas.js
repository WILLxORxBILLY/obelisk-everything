;(()=>{
const {clocks:c,reset:r,price:p}=D.four, mid=v=>(v[0]+v[1])/(2*p.scale), rat=t=>t.split('/').reduce((a,b)=>+a/+b)
function bind(ids,f){for(let id of ids.split(' '))$(id).oninput=f; f()}
const n=id=>+$(id).value, put=(id,x)=>$(id).textContent=x
const chart=(id,h,s,desc)=>svg(id,520,h,s,desc)
const label=(x,y,z)=>text(x,y,z,'em',14,'start')
const curve=(v,x,y,col)=>path(map(v.length,i=>(i?'L':'M')+x(i)+' '+y(v[i])),col,2.5)
function orbit(){
 const index=n('plane'),pure=$('support').value==='pure',o=c.planes[index]
 const X=t=>50+4.8*t,Y=v=>245-2.15*v
 let s=label(50,20,'Minimum dimension  ·  exact error zero')
 for(let v of [0,20,40,60,80,100])s+=line(50,Y(v),485,Y(v),light)+text(40,Y(v)+5,v,'',13,'end')
 for(let {T,d} of c.planes){
   let x=X(T),y=Y(T+1)
   if(T===o.T)s+=rect(x-9,28,18,217,'#e7edf9',4)
   s+=line(x,y,x,245,gray,1)+dot(x,y,6,rust)+dot(x,pure?y:Y(d),pure?3:5)+text(x,265,T,'em',13)
 }
 chart('orbitPlot',300,s+text(260,293,'Horizon T','',14),'Exact costs at cyclic projective plane horizons')
 put('planeN','T = '+o.T)
 let q=pure?o.T+1:o.d
 put('minima',(o.T+1)+' classical states  ·  '+q+' quantum dimensions\nMinimum qubit count = '+Math.ceil(Math.log2(q)))
 $('step4').max=o.T
 let t=n('step4'),m=o.T+1
 put('time4',t)
 let xy=(z,k)=>[131+k*Math.sin(2*Math.PI*z/m),130-k*Math.cos(2*Math.PI*z/m)]
 s=dot(131,130,98,'#f5faf8',light)
 for(let k=0;k<m;k++)s+=dot(...xy(k,98),2,gray)
 for(let j of o.D)s+=line(131,130,...xy(j*t,88),blue,1.5)+dot(...xy(j*t,88),4,blue)+dot(...xy(j,98),5)
 s+=dot(131,130,3,ink)+label(264,50,'Phase indices · mod '+m)+text(264,73,o.D.join('  '),'',13,'start')
 s+=label(264,112,'Ordered differences')+text(264,138,o.d+' zeros  +  '+o.T+' singletons','',14,'start')
 s+=label(264,181,'Return probability')+text(264,208,t?o.alpha:'1','hot',20,'start')
 s+=dot(40,255,4)+text(51,260,'Generator phases','',14,'start')+dot(264,255,4,blue)+text(275,260,'At time n','',14,'start')
 chart('wheel',281,s,'Generator phases and current phases on the unit circle')
 put('state4',pure?'B − αA fails positivity. Use the full cycle.\nRequired output = '+(t?'B':'A'):'On a negative test (x, z) = ('+o.no.join(', ')+')\nShared test returns '+(t?'B':'A')+' exactly at n = '+t)
}
bind('support plane step4',orbit)
function keep(){
 let t=n('keep4'),v=c.posterior.slice(0,25).map(rat),w=v.map(a=>.5+a/8),X=i=>49+18.6*i,Y=z=>232+7.3*Math.log2(z)
 let s=label(49,18,'−log₂ yes probability')
 for(let j of [0,5,10,15,20,25])s+=line(49,Y(2**-j),496,Y(2**-j),light)+text(39,Y(2**-j)+4,j,'',13,'end')
 for(let i of [0,6,12,18,24])s+=text(X(i),254,i)
 s+=curve(v,X,Y,green)+curve(w,X,Y,blue)+line(X(t),40,X(t),232,gray,1,'4 4')+dot(X(t),Y(v[t]),5)+dot(X(t),Y(w[t]),5,blue)
 s+=text(190,76,'Posterior','em',14)+text(350,217,'Noisy response','em',14)
 chart('keepPlot',285,s+text(268,279,'Number of keeps','',13),'Comparison of terminal binary probabilities')
 put('nKeep',t)
 put('law4','Posterior = '+c.posterior[t]+'  ·  noisy = ½ + ⅛ × posterior\nCritical ε = 1/6 and 1/48 respectively')
}
bind('keep4',keep)
bind('prime4',()=>{
 let t=n('prime4'),k=0
 put('pn4',t)
 $('primeList').innerHTML=c.primes.values.map(p=>{let yes=t%p===0;k+=+yes;return '<span class="prime '+(yes?'hit':'')+'">'+p+(yes?' · A':' · B')+'</span>'}).join('')
 put('primeErr','At n = '+t+'   ·   error = '+k+'γ/5\nWorst error through T = 2γ/5')
})
function reset(){
 let m=$('policy4').value
 $('p4').disabled=m!=='noisy'
 let k=m==='noisy'?n('p4'):m==='sharp'?0:64,t=n('e4')
 const X=i=>55+i*6.8,Y=v=>230-187*v,q=r.rates.map((z,i)=>mid(r.rates[Math.min(64,k+i)]))
 let s=label(55,19,'log₂ dimension / horizon  ·  limit')
 for(let j of [0,.25,.5,.75,1])s+=line(55,Y(j),490,Y(j),light)+text(46,Y(j)+4,j,'',13,'end')
 for(let i=0;i<=64;i+=16)s+=text(X(i),252,i/128)
 s+=curve(r.rates.map(mid),X,Y,gray)+curve(q,X,Y,green)+line(X(t),37,X(t),230,blue,1,'4 4')+dot(X(t),Y(q[t]),5,green)
 s+=text(274,280,'Worst-case error ε','',14)+text(355,56,'Gray · sharp reference','',13)
 chart('ratePlot',290,s,'Worst-case reset capacity at fixed positive error including zero')
 put('p4value',m==='none'?'—':k+'/128')
 put('e4value',t+'/128')
 put('rateTag',q[t].toFixed(9)+' bits / reset  ·  both models\n'+(m==='none'?'No availability test':(k+t>=64?'Constant midpoint suffices':'Positive exponent below ε = '+(64-k)+'/128')))
}
bind('policy4 p4 e4',reset)
const shift=(x,k)=>((x<<k)|(x>>(7-k)))&127
const bits=(x,l=7)=>x.toString(2).padStart(l,'0').split('').reverse().join('')
function seed(){
 let x=n('word4'),i=n('seed4'),rot=n('shift4'),z=shift(r.leaders[i],rot),y=x^z,w=shift(y,7-rot),j=r.H[w]
 let s=map(7,k=>text(169+k*48,23,k+1,'',12))
 function row(a,b,c,col){
   return label(10,a+5,b)+map(c.length,k=>rect(150+48*k,a-17,38,34,c[k]==='1'?col:light)+text(169+48*k,a+5,c[k],'',15).replace('<text ','<text style="fill:'+(c[k]==='1'?'white':ink)+'" '))
 }
 s+=row(50,'Word',bits(x),ink)+row(94,'Leader ↻',bits(z),rust)+row(138,'Tape',bits(y),green)+row(182,'Undo shift',bits(w),green)
 s+=line(10,213,495,213,gray)+row(245,'New seed',bits(j,3),blue)+row(289,'Retained',[2,4,5,6].map(t=>(w>>t)&1).join(''),rust)
 chart('syndrome',325,s,'Binary tape, syndrome and four retained bits in chronological order')
 for(let k of ['word4','seed4','shift4'])put(k+'value',n(k))
 put('seedTag','Seed '+i+' XOR '+r.H[shift(x,7-rot)]+' → '+j+'   ·   least significant bit first\nOptimal asymptotic cost = '+mid(r.rates[16]).toFixed(9)+' bits')
}
bind('word4 seed4 shift4',seed)
function mix(){
 let point=D.three.front.points[2],a=mid(point.eta),b=mid(point.C),t=n('mix4')/100,delta=mid(p.delta),c=1+delta
 let X=x=>60+427*x,Y=y=>260-190*(y-.5),eta=a+(1-a)*t,cost=b+(c-b)*t
 let s=label(60,21,'C · bits per update')
 for(let j of [.6,.8,1,1.2,1.4,1.6])s+=line(60,Y(j),487,Y(j),light)+text(48,Y(j)+4,j,'',13,'end')
 for(let j of [0,.2,.4,.6,.8,1])s+=text(X(j),282,j)
 s+=line(60,Y(lo),487,Y(lo),blue,1,'4 3')+line(X(0),Y(delta),X(1),Y(c),rust,2)
 s+=line(X(a),Y(b),X(1),Y(c),green,3)+dot(X(a),Y(b),5)+dot(X(1),Y(c),7,rust)+dot(X(eta),Y(cost),5,ink)
 s+=text(133,93,'Six flags','em',14)+text(398,42,'Equality at η = 1','em',14)+text(313,210,'Strict lower line for η < 1'.replace('<','&lt;'),'hot',14)
 chart('pricePlot',320,s+text(269,312,'η · unused information (bits)','',14),'Supporting line at signed price minus one and a segment of achievable mixtures')
 put('mixTag',Math.round(t*100)+'%')
 put('mixCost','C = '+cost.toFixed(9)+'  ·  η = '+eta.toFixed(9)+'\nExcess above Δ + η = '+(cost-eta-delta<1e-12?0:cost-eta-delta).toFixed(9)+' bits')
}
bind('mix4',mix)
bind('ac4',()=>{
 let k=n('ac4'),sg=['+','−']
 let s=map(4,i=>text(177+90*i,34,sg[i>>1]+' '+sg[i&1],'em',16))
 for(let j=0;j<2;j++){
    s+=label(8,90+89*j,'Origin '+j)
    for(let i=0;i<4;i++){
       let sign=sg[j^(i>>1)^(i&1)],x=177+90*i,y=83+89*j
       s+=rect(x-39,y-33,78,68,k===i?'#f8db9b':light,8)+text(x,y-3,'Tag '+sign,'em',15)+text(x,y+19,j?'b ⊗ u'+sg[i&1]:'u'+sg[i>>1]+' ⊗ b','',14)
    }
 }
 chart('tags4',227,s,'Output states and internal parity tags')
 put('tagNote','Command '+sg[k>>1]+sg[k&1]+'   ·   tags '+sg[(k>>1)^(k&1)]+' and '+sg[1^(k>>1)^(k&1)]+'\nPrice −1   ·   C − η = Δ ≈ '+mid(p.delta).toFixed(9)+' bits')
})
})()
;(()=>{
const test=D.four.separation,n=7/50,cut=29/40,r=71/100
function disk(){
 const detail=$('zoom4').value==='detail'
 const scale=detail?2900:397, X=v=>detail?260+(v-.12)*scale:78+scale*v,Y=v=>detail?166-(v-.708)*scale:40+scale*(1-v)
 let s='<defs><clipPath id="sampleClip"><rect x="40" y="26" width="448" height="241"/></clipPath></defs><g clip-path="url(#sampleClip)">'
 s+=rect(40,26,448,241,'#f4f8f8')
 let yy=detail?[.68,.70,.72,.74]:[.5,.6,.7,.8,.9,1],xx=detail?[.06,.10,.14,.18]:[0,.2,.4,.6,.8,1]
 for(let a of yy)s+=line(40,Y(a),488,Y(a),light)
 for(let a of xx)s+=line(X(a),26,X(a),267,light)
 function curve4(f,col){return path(map(501,i=>{let v=(40+448*i/500-X(0))/scale;return (i?'L':'M')+X(v)+' '+Y(f(v))}),col,2.2)}
 s+=curve4(v=>Math.sqrt(Math.max(0,1-v*v)),gray)
 s+=curve4(v=>r*Math.sqrt(Math.max(0,1-v*v)),rust)+dot(X(.2),Y(.8),scale*.1,'#c6ece6',green)
 s+=line(X(-.2),Y(cut+.2*n),X(1),Y(cut-n),ink,1.7,'5 4')+dot(X(.2),Y(.8),3,green)+dot(X(.2),Y(.7),5,blue)
 s+='</g>'
 for(let a of yy)s+=text(33,Y(a)+4,a.toFixed(2),'',12,'end')
 for(let a of xx)s+=text(X(a),284,a.toFixed(2),'',12)
 s+=text(41,17,'z','em',14)+text(496,285,'x','em',14)
 s+=text(detail?358:310,77,'Error disk','em',14)+text(detail?170:281,239,'Classical ellipse','hot',14)
 svg('lens4',520,300,s,'Separation of the feasible Bloch disk from an ellipse by a common supporting direction')
}
$('zoom4').oninput=disk;disk()
let v=test.quantumTest[1]/test.scale,w=test.classicalTest[0]/test.scale,x=a=>54+405*(a-.394)/.012
let s=text(54,36,'Quantum upper test','em',15,'start')+text(459,140,'Classical lower test','em',15,'end')
s+=rect(54,54,x(v)-54,23,green)+rect(x(w),158,459-x(w),23,rust)
s+=line(x(v),50,x(v),207,green,1,'4 4')+line(x(w),50,x(w),207,rust,1,'4 4')
s+=text(x(v)+10,71,'≤ '+(Math.ceil(1e6*v)/1e6).toFixed(6),'em',14,'start')+text(x(w)-10,175,'> '+(Math.floor(1e6*w)/1e6).toFixed(6),'hot',14,'end')
s+=line(54,207,459,207,gray)
for(let i=0;i<=6;i++){let a=.394+i*.002;s+=text(x(a),231,a.toFixed(3))}
svg('bands4',520,269,s+text(256,262,'Rate · bits per reset','',14),'Admissible sides of two separated rate tests, cropped horizontal scale')
$('gap4').textContent='Certified saving > '+(Math.floor((w-v)*1e6)/1e6).toFixed(6)+' bits per reset'
})()
