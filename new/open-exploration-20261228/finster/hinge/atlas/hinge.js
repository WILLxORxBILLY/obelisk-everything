// All SVG coordinates are illustrative. The proof reads rational signs outside the browser.
const sw9=(x,y,w,h,c,id='')=>'<rect x="'+x+'" y="'+y+'" width="'+w+'" height="'+h+'" fill="'+c+'" '+id+'/>',
 sign9=[...bill9.sign].sort((a,b)=>a.join('').localeCompare(b.join(''))),
 dot9=(a,b)=>sum(a.map((x,i)=>x*b[i])), ex9=t=>Math.abs(t)<1e-15?'0':t.toExponential(4),
 grid9=(x,y,z)=>range(16).map(i=>range(16).map(j=>sw9(x+19*j,y+19*i,18,18,z(i,j))).join('')).join(''),
 key9=(x,y,c,t)=>sw9(x,y-12,12,12,c)+tx(x+20,y,t,N,'start',14);
function calc9(u,boost){
 let r=u*.001,p=u/4000,h=2*p/(1-3*p*p),c=(1+3*p*p)/(1-3*p*p),
 ab=[-1,1].map(s=>1+1.5*(c+s*h)**2),av=boost?2/sum(ab.map(a=>1/a)):2.5,
 [x,y]=boost?ab.map(a=>.8-2/a):[-r,r],v=(x*x+y*y)/2,
 delta=boost?0:(.4-Math.sqrt(1.44-r*r)+Math.sqrt(.64-r*r))/2,
 pi=(boost?0:3*r/8)+.25*(Math.abs(delta)-.4*(x-y)**2),
 bound=.36*av*av*(.14*v+pi),price=boost?.14*(av-1)**2+av/4-.94:45*r/32;
 return {x,y,v,pi,bound,price,av}
}
function qPay9(){
 main.innerHTML=head('53 + 54   /   TWO EXACT TESTS','What pays when the contacts move?',
 'Sixteen labels have the same uniform radius-weighted law in both tests. On the left only the radii change. On the right the directions move too, keeping all 80 contacts closed. Each square represents an ordered pair.')+
 '<div class=row><label>Step n '+input('h9step',25,10)+'</label><b id=h9value></b><button id=h9fix>Exact fixture · n = 10</button></div>'+
 box('<h2>Fixed directions  ·  sign marks</h2><div id=h9left></div>','<h2>Moving directions  ·  one boost</h2><div id=h9right></div>')+
 note('Green cells pay the physical hinge. Orange cells incur a debit only in the lower bound. A negative bound leaves the price undecided. The whole-list test proves the gain for every nonzero boost. Both agree at n = 0.');
 function draw(){
  let u=+el('h9step').value;
  el('h9value').textContent=u+'     /     ρ = '+fmt(u/1000,3)+'    ·    p = '+fmt(u/4000,5);
  for(let k of [0,1]){
   let {x,y,pi,bound,price,av}=calc9(u,k);
   const color=(i,j)=>i==j?N:dot9(sign9[i],sign9[j])!=1?'#edf1f2':!u?B:sign9[i][0]!=sign9[j][0]?A:k?B:sign9[i][0]<0?G:'#a2c6ee';
   let pic=grid9(20,28,color)+line(172,25,172,334,'#fff',2)+line(18,180,325,180,'#fff',2)+tx(95,18,'− sign',gray)+tx(249,18,'+ sign',gray)+
    key9(347,52,N,'16 self pairs')+key9(347,80,'#edf1f2','80 opposite pairs')+
    (u?key9(347,108,A,'64 mixed edges'):'')+
    (u&&!k?key9(347,136,G,'48 active edges')+key9(347,164,'#a2c6ee','48 below hinge'):key9(347,136,B,u?'96 same-sign edges':'160 closed edges'))+
    tx(347,215,'ACTUAL GAIN',gray,'start',12)+tx(347,248,ex9(price),G,'start',26)+tx(347,285,'HINGE BOUND',gray,'start',12)+tx(347,317,ex9(bound),bound<0?A:B,'start',24);
   el(k?'h9right':'h9left').innerHTML=svg(346,pic)+table(['Marks','x₋','x₊','E Π'],[['n = '+u,fmt(x,7),fmt(y,7),ex9(pi)]])+
    '<p class=hint9>'+(k?'L − 0.94 = 0.14 (A − 1)² + A / 4 − 0.94  ·  A = '+fmt(av,8):'L − 0.94 = 45ρ / 32  ·  B₃ / V = 16 / 875 for ρ > 0')+'</p>';
  }
 }
 el('h9fix').onclick=()=>{el('h9step').value=10;draw()};wire('h9step',draw)
}
function qStrip9(){
 main.innerHTML=head('53   /   AN INTERACTION TEST','The unpaid strip narrows quadratically',
 'The shaded square shows the maximum possible debit for two radius marks. On the right, moving off the exact contact pays the comparison on either side. Only the upper side activates the physical hinge.')+
 box('<h2>Mixed radii  ·  full certified box</h2><div class=row><label>First '+input('s9x',40,4)+'</label><label>Second '+input('s9y',40,36)+'</label></div><div id=s9map></div>',
 '<h2>Distance from the hinge</h2><div class=row><label>Zoom '+select('s9view',['Inner strip','Whole payment window'])+'</label><label>Offset '+input('s9m',100,55)+'</label></div><div id=s9plot></div>')+
 note('Analytic consequence for balanced laws. To improve on 0.94, more than 7/40 of the mean squared mark difference must lie in the orange strip. A conditional cosine density at most 100 there rules this out. A single orange pair cannot decide the sign of a whole law.');
 const mark=j=>{let h=.003*(j/20-1);return .8*(1-((1-6*h*h-6*h)/(1+6*h*h))**2)},top=.4*(mark(0)-mark(40))**2;
 let bg='';
 for(let i=0;i<=40;i++)for(let j=0;j<=40;j++){
  let v=.4*(mark(i)-mark(j))**2/top;
  bg+=sw9(64+8*i,24+8*(40-j),8.1,8.1,'rgb('+[248-73*v,246-166*v,237-228*v].map(Math.round)+')','class="act" data-ij="'+i+','+j+'"')
 }
 function draw(){
  let i=+el('s9x').value,j=+el('s9y').value,x=mark(i),y=mark(j),u=.4*(x-y)**2,q=Math.sqrt((1.2+x)*(1.2+y))/2,l=q-.5*Math.sqrt((.8-x)*(.8-y)),
  w=+el('s9view').value?.025:.0015,del=w*(+el('s9m').value/50-1),pi=Math.abs(del)-u,g=Math.max(0,del)*(2*q+del);
  let t=bg+line(228,24,228,352,N,1,'3 4')+line(64,188,392,188,N,1,'3 4')+pt(68+i*8,348-8*j,6,B);
  for(let k of [0,10,20,30,40])t+=tx(68+8*k,372,fmt(2/(.8-mark(k)),3),gray)+tx(54,353-8*k,fmt(2/(.8-mark(k)),3),gray,'end');
  t+=tx(66,15,'a′',N)+tx(404,372,'a',N)+tx(411,53,'MAX DEBIT',N,'start',12);
  for(let a=0;a<=5;a++)t+=key9(411,80+26*a,'rgb('+[248-73*a/5,246-166*a/5,237-228*a/5].map(Math.round)+')',fmt(top*a/5,6));
  t+=tx(411,265,'89 arrays',N,'start',17)+tx(411,290,'44,529 signs',G,'start',16)+tx(411,316,'All cells proved',G,'start',13)+tx(411,338,'for inequality (2)',gray,'start',12);
  el('s9map').innerHTML=svg(386,t)+table(['a','a′','x','y'],[[2/(.8-x),2/(.8-y),x,y].map(z=>fmt(z,7))]);
  el('s9map').querySelectorAll('[data-ij]').forEach(r=>r.onclick=()=>{let [a,b]=r.dataset.ij.split(',');el('s9x').value=a;el('s9y').value=b;draw()});
  const X=z=>298+225*z/w,Y=z=>191-115*z/w;
  let s=sw9(X(-u),30,450*u/w,290,'#fff0dd');
  for(let k of [-1,-.5,0,.5,1]){
    s+=line(X(k*w),30,X(k*w),320,L)+tx(X(k*w),344,fmt(k*w,5),gray,'middle',13)+line(73,Y(k*w),523,Y(k*w),k?L:N)+tx(66,Y(k*w)+5,fmt(k*w,5),gray,'end',13)
  }
  s+=path([-w,0,w].map(z=>[X(z),Y(Math.abs(z)-u)]),B,3)+path(qTicks(-w,w,80).map(z=>[X(z),Y(Math.max(0,z)*(2*q+z))]),G,3,'6 3')+
  line(X(del),30,X(del),320,N,1.5,'3 2')+pt(X(del),Y(pi),6,pi<0?A:B)+pt(X(del),Y(g),5,G)+tx(300,370,'Offset  m − ℓ',gray)+key9(75,16,B,'Signed payment Π')+key9(278,16,G,'Balanced hinge g(m)');
  el('s9plot').innerHTML=svg(386,s)+table(['Contact ℓ','Debit width ±','Π','g(m)'],[[l,u,pi,g].map(z=>fmt(z,7))])
 }
 wire('s9x s9y s9view s9m',draw)
}
