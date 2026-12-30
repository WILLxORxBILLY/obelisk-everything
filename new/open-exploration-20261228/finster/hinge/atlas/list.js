function qList9(){
 main.innerHTML=head('55   /   INDEPENDENT WEIGHTS','Can changing the masses undo the charge?',
 'All sixteen probabilities are free. The exact minimum on the marked sign rows reduces to one number, the total low-sign mass. The second view shows how the pair charges constrain a possible counterexample.')+
 '<div class=row><label>Amplitude '+input('l9amp',25,25)+'</label><b id=l9cur></b></div>'+
 box('<h2>Optimal mass at each amplitude</h2><div id=l9cost></div>','<h2>Scalar test with the low edges retained</h2><div id=l9diag></div>')+
 note('For a strict violation, a finite list must pass the matrix test and have a scalar minimum above 50 / 47. The marked family stays on the safe side. No upper bound on the number of labels is known for an arbitrary competitor.');
 function score(r){
  const a=10/(4+5*r),b=10/(4-5*r),D=64+144*r-320*r*r+225*r**3,opt=(4+5*r)*(80+84*r-55*r*r)/(10*D),
   gain=9*r*(100+161*r-200*r*r)/(10*D),d=4*a+7.2*r*a*a,e=4*b,
   cap=t=>t*t/.14+8*(1-t*(a-1))**2/d+8*(1-t*(b-1))**2/e,
   m=8*((a-1)/d+(b-1)/e)/(1/.14+8*(a-1)**2/d+8*(b-1)**2/e);
  return {a,b,opt,gain,cap,m}
 }
 function draw(){
  let r=+el('l9amp').value/1000,{a,b,opt,gain,cap,m}=score(r),s='',g='';
  el('l9cur').textContent='ρ = '+fmt(r,3);
  const X=t=>62+455*t/.025,Y=h=>282-220*h/.001,Z=t=>70+448*(t-.1)/.24,U=h=>282-220*(h-1.01)/.22;
  const save=t=>45*t/32-score(t).gain;
  for(let j=0;j<=5;j++){
   s+=line(62,Y(j*.0002),517,Y(j*.0002),L)+tx(56,Y(j*.0002)+5,fmt(j*.0002,4),gray,'end',13)+tx(X(j*.005),307,fmt(j*.005,3),gray);
   g+=line(70,U(1.01+.04*j),518,U(1.01+.04*j),L)+tx(60,U(1.01+.04*j)+5,fmt(1.01+.04*j,2),gray,'end')+tx(Z(.1+.048*j),307,fmt(.1+.048*j,3),gray)
  }
  const T=50/47;
  s+=path(qTicks(0,.025,120).map(t=>[X(t),Y(save(t))]),B,3)+line(X(r),36,X(r),282,N,1,'2 3')+pt(X(r),Y(save(r)),6,B)+tx(62,23,'Price saved by reweighting',N,'start',15)+tx(285,334,'Mark amplitude ρ',gray);
  g+=line(70,U(T),518,U(T),A,2,'6 4')+path(qTicks(.1,.34,180).map(t=>[Z(t),U(cap(t))]),G,3)+pt(Z(m),U(cap(m)),6,G)+tx(69,22,'Inverse price',N,'start',15)+tx(515,U(T)-8,'50 / 47',A,'end')+tx(285,334,'Scalar t',gray);
  el('l9cost').innerHTML=svg(347,s)+table(['Probability law','Low mass','Price L'],[['Original ν uniform',fmt((4+5*r)/8,7),fmt(.94+45*r/32,8)],['Best μ',fmt(opt,7),fmt(.94+gain,8)]],1)+'<small>The two groups are uniform internally at the optimum.</small>';
  el('l9diag').innerHTML=svg(347,g)+table(['Minimizer t','Minimum','Limit 50 / 47'],[[m,cap(m),T].map(t=>fmt(t,8))])+'<small>The diagonal comparison uses the full row sum in each group. It touches the actual cost on masses constant within each group.</small>';
 }
 wire('l9amp',draw)
}
