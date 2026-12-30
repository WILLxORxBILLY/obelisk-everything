bind('people',()=>{
 let n=num('people'),m=Math.floor(n/2),e=a.design.classical[n][m],s=''
 const list=[['Question before encoding','0',P],['Fixed code, private coins','1/2',R],['Code with common seed',e,B]]
 if(n===3)list.push(['One qubit, no shared flag','1/5',G])
 for(let [i,[msg,p,c]] of list.entries()){
   let y=62*i+26
   s+=tx(20,y,msg,I,16,'start',550)+box(20,y+9,388,17,P)+box(20,y+9,776*rat(p),17,c)+tx(432,y+24,p,I,17,'start',600)
 }
 draw('codes',256,s)
 set('codeText','n = '+n+'   ·   '+(n-1)+' messages   ·   worst split '+m+' vs '+(n-m)+'\nA uniform choice among '+(n*(n-1)/2)+' pairs achieves error '+e+'.')
})
bind('shape',()=>{
 let k=val('shape'),q=a.design.qubits[k],n=q.yes.length,s=tx(260,22,'Actual case',F)
 q.yes.forEach((r,i)=>{
  let x=103+i*324/n,y=70+188*i/n
  s+=tx(x+162/n,52,i,I,16)+tx(72,y+94/n+3,'Is it '+i+'?',F,14,'end')
  r.forEach((p,j)=>{let X=103+j*324/n;s+=box(X,y,324/n-6,188/n-6,i===j?G:p==='0'?P:Y)+tx(X+162/n-3,y+94/n+3,p,i===j?W:I,16)})
 })
 draw('singleton',256,s)
 set('shapeText','Worst error '+q.error+'   ·   '+(q.period?'cycle length '+q.period:'no unitary four-cycle')+'\n'+(n===3?'All eight questions can be answered with this same error bound.':'A tetrahedron reaches 1/4 on static tests. The best four-cycle costs 1/3.'))
})
bind('size width',()=>{
 let n=num('size')
 id('width').max=Math.min(n-1,6)
 let d=num('width'), r=a.design.cyclic.find(c=>c.n===n&&c.d===d),J=r.J.length?r.J:Array.from({length:d},(_,i)=>i),s='',w=474/n
 for(let h=0;h<n;h++){
   let x=16+w*(h+.5),k=J.filter(j=>J.includes((j+h)%n)).length
   s+=point(x,29,11,J.includes(h)?I:P,P)+tx(x,33,h,J.includes(h)?W:I,12)
   if(h)s+=box(x-w*.4,124-68*k/d,w*.8,68*k/d,r.count?G:R)+tx(x,142,k,I,14)
 }
 draw('diff',155,s)
 set('diffText','n = '+n+'   ·   d = '+d+'   ·   lower bound '+r.eta+'\n'+(r.count?r.count+' sets containing 0 attain equality. One is marked above.':'No set attains equality. The marked set illustrates failure.')+'\nCounts below each nonzero lag enumerate ordered differences.')
})
