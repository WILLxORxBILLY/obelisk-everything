// Report 50. The graph at right displays an explicit optimal re-simulation.
function qPrice9(){
 main.innerHTML=head('50   /   RECORDS AND THE HINGE','Retaining more history lowers this price',
 'Each slot has the same law. The retained and shared-count rows average conditional prices. The independent row gives the variational price of the averaged measure. All three exceed 0.94.')+
 box('<h2>Sharp price ranges across exact selectors</h2><div class=row><label>Mark amplitude '+input('p9amp',24,19)+'</label><span id=p9rho></span></div><div id=p9ranges></div>',
 '<h2>Reproduce the retained pair table</h2><div class=row><label>Selector '+select('p9sel',['Counts 0, 2, 3','Counts 0, 1, 3','13 : 5 mixture','Counts 0, 2, 4'])+'</label></div><div id=p9graph></div>')+
 note('The pair table leaves five hidden weight parameters. The graph groups the 90 retained mark patterns by the two omitted vertices of their signed cycle. Each highlighted edge removes two or three patterns in an optimal simulation. A third slot identifies every weight. Simulation does not recover an enacted history.');
 function draw(){
  const s=+el('p9sel').value,r=(1+ +el('p9amp').value)/1000,x=3/8,z=5/8;
  el('p9rho').textContent=fmt(r,3);
  const low=[3/91,0,24/91,64/91,0],high=[3/70,3/70,0,64/70,0],blend=low.map((a,i)=>(13*a+5*high[i])/18),other=[15/539,0,268/539,0,256/539],p=[low,high,blend,other][s];
  const Z=sum(p.map((a,i)=>a*z**i)),X=3/28;
  const f=Math.sqrt(.8),u=Math.sqrt(.8+r),v=Math.sqrt(.8-r),beta=(u+v)/2-f,b=beta*beta/r,g=(v-u)**2/(4*r),c=.2+.2/(1+Math.sqrt(1+r/.8));
  const K=3/16+15*(c+.3)/8+(f*beta/2+beta*beta/16)/r,price=q=>.94+(25/64)*r*(K+q);
  const fresh=(p,t)=>b*(1/240+t*t/12+p*p/10)+g*p*p/4+c*(1/360+2*t/45+t*t/36+3*p*p/20-p*t/10)-.15*p*p,
  retained=t=>3*b/16+g/4+c/8-1/20-t/10,
  shared=w=>sum(w.map((a,i)=>a*fresh(x**i,z**i)));
  const rows=[['Retained history',retained(4/13),retained(1/7),retained(Z),G],['Shared count',3*fresh(1,1)/56+fresh(x,z)/7+45*fresh(0,0)/56,shared(other),shared(p),B],['Independent',fresh(X,1/7),fresh(X,4/13),fresh(X,Z),V]];
  let q='',Xpos=h=>40+480*(h+.045)/.05;
  for(let h of [-.045,-.035,-.025,-.015,-.005,.005])q+=line(Xpos(h),35,Xpos(h),264,L,1,'3 5')+tx(Xpos(h),284,fmt(h,3),gray,'middle',12);
  rows.forEach(([name,a,b,y,c],i)=>{
    const v=75+i*78;
    q+=tx(42,v-23,name,N,'start',15)+tx(517,v-23,'L = '+fmt(price(y),8),c,'end',15)+line(40,v,520,v,L)+line(Xpos(a),v,Xpos(b),v,c,6);
    for(let [j,t] of [a,b].entries())q+=pt(Xpos(t),v,6,c,fmt(price(t),10))+((i==0)===!!j?pt(Xpos(t),v,3,'white'):'');
    q+=line(Xpos(y),v+10,Xpos(y),v+20,A,4);
  });
  el('p9ranges').innerHTML=svg(313,q+tx(278,306,'Scaled price Q   /   orange marks selected law',N))+
    table(['Protocol','Lower L','Upper L'],rows.map(([name,a,b],i)=>[name,(i?'(':'[')+fmt(price(a),8),fmt(price(b),8)+(i?']':')')]))+
    '<small>L = 0.94 + 25ρ (K + Q) / 64. Hollow endpoints are limits.</small>';
  const pos=[[133,36],[38,105],[228,105],[38,192],[228,192],[133,261]],positive=s==1,eq=s==2;
  let a='',deletes=0;
  for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
   const mid=i==0||j==5,outer=i==0&&j==5,n=positive?(outer||j==1||i==1&&j==5?0:mid?(i==0?2:3):i==1?2:0):(outer?(eq?2:0):mid?3:0);
   deletes+=n;a+=line(...pos[i],...pos[j],n==2?B:n==3?G:L,n?3:1,n==2?'5 3':'')
  }
  pos.forEach(([x,y],i)=>a+=pt(x,y,14,N)+tx(x,y+5,i,'white'));
  for(let [i,c,t] of [[0,G,'Three weights vanish'],[1,B,'Two weights vanish'],[2,L,'All six remain']])a+=line(282,60+31*i,314,60+31*i,c,3,i==1?'5 3':'')+tx(326,65+31*i,t,N,'start');
  a+=tx(281,172,'PAIR MEMORY MINIMUM',gray,'start',12)+tx(279,216,90-deletes+' states',G,'start',31)+tx(281,254,'90 − '+deletes+' = '+(90-deletes),N,'start',16);
  el('p9graph').innerHTML=svg(313,a+tx(150,304,'Six frame vertices',N))+
    table(['External target','Minimum contexts'],[['Same actual conditional law','90'],['Simulated pair distribution',90-deletes],['Simulated triple distribution','90']])+
    '<small>Contexts are conditionally independent latent states. The complete actor word can require more information.</small>';
 }
 wire('p9amp p9sel',draw)
}
