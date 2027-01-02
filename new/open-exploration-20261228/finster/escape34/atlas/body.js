if(ix===0){
 const d=(t+.5)/16,cut=D.cells.filter(([lo,hi])=>lo[2]<=t&&t<hi[2]),lo=cut[0][0],hi=cut[0][1],floor=cut[0][2]/1e8;
 $('output').textContent=f(d,5);
 const x=a=>62+(a-32)*380/56,y=a=>402-a*314/128;
 const cl=v=>{const u=m.min(1,m.max(0,(m.log10(v/1e8-.94)+3.3)/3.3)),p=[1.1*u,1-u];return 'rgb('+[0,1,2].map(i=>m.round([68,202,195][i]*p[0]+[245,147,74][i]*p[1])).join(',')+')'};
 text(62,67,'Selected slice',17,W,'left','bold');text(503,67,'Floor minus 0.94  /  all 54 boxes',17,W,'left','bold');
 for(let [a,b,v] of cut){
   rect(x(a[0]),y(b[1]),x(b[0])-x(a[0]),y(a[1])-y(b[1]),cl(v));
   c.strokeStyle=B;c.lineWidth=1;c.strokeRect(x(a[0]),y(b[1]),x(b[0])-x(a[0]),y(a[1])-y(b[1]));
 }
 const box=(col,p,w)=>{c.strokeStyle=col;c.lineWidth=w;c.strokeRect(x(lo[0])+p,y(hi[1])+p,x(hi[0])-x(lo[0])-2*p,y(lo[1])-y(hi[1])-2*p)};
 box(B,0,4);box(W,1,2);
 for(let i of r(8))text(x(32+8*i),426,(2+i*.5).toString(),14,G,'center');
 for(let i of r(5))text(48,y(32*i)+5,(i*2).toString(),14,G,'right');
 text(247,455,'B  /  vector coordinate',15,W,'center');text(26,245,'S',16,W,'center');
 const xx=j=>536+j*5.55,yy=h=>91-h*94;
 for(let j=0;j<=3;j++){line([534,yy(-j)],[835,yy(-j)]);text(527,yy(-j)+5,['1','0.1','0.01','0.001'][j],14,G,'right')}
 for(let i of r(54)){
   const v=D.cells[i][2],h=m.log10(v/1e8-.94),n=cut.includes(D.cells[i]);
   rect(xx(i),yy(h),4,402-yy(h),n?cl(v):'#506084');
   if(n)rect(xx(i),410,4,6,W);
 }
 for(let j of [0,17,35,53])text(xx(j)+2,436,String(j+1),14,G,'center');
 text(684,458,'Rank by certified excess over 0.94',14,W,'center');
 text(62,478,'White outline  ·  least floor in slice',14,P);text(684,478,'White ticks  ·  boxes in slice',14,P,'center');
 stats([['Intersecting boxes',cut.length+' / 54'],['Least floor in slice',f(floor,8)],['B interval',lo[0]/16+' – '+hi[0]/16],['S interval',lo[1]/16+' – '+hi[1]/16]]);
}
if(ix===1){
 const h=m.log10(4e20/2080),k0=28*h, gain=t/28-h;
 $('output').textContent=t;
 text(44,74,'Ordered signs and relative scales',17,W,'left','bold');
 const at=i=>81+i*60;
 for(let i=0;i<4;i++){
   text(at(i)+29,113,['+','+','−','−'][i],18,P,'center','bold');
   text(54,at(i)+73,['+','+','−','−'][i],18,P,'center','bold');
   for(let j=0;j<4;j++){
      let k=i===j?0:m.min(i,j)===0?1:m.min(i,j)===1?2:3;
      rect(at(i),at(j)+44,57,57,[L,T,O,P][k]);text(at(i)+28,at(j)+79,['•','r','r²','free'][k],k===3?15:20,k?B:W,'center','bold');
   }
 }
 line([76,183],[325,183],W,2);line([139,121],[139,368],W,2);
 text(201,406,'3 × 2  +  2 × 4  =  14',21,W,'center');
 text(201,437,'Real powers in the Haar volume',15,G,'center');
 text(201,462,'Off-diagonal scales omit constants',14,P,'center');
 text(405,74,'Log₁₀ of previous bound / new bound',17,W,'left','bold');
 const x=k=>416+404*(k-60)/780,y=z=>256-9.2*z;
 for(let z of [-15,-10,-5,0,5,10,15]){line([416,y(z)],[820,y(z)],z?L:P,1);text(401,y(z)+5,z,14,G,'right')}
 line([x(k0),y(-16)],[x(k0),y(16)],G,1,[5,5]);
 line([416,y(60/28-h)],[x(k0),y(0)],O,3);
 line([x(k0),y(0)],[820,y(840/28-h)],T,3);
 text(425,139,'New bound smaller',14,T);text(813,385,'Previous bound smaller',14,O,'right');
 text(x(k0)-9,238,'483.95',14,P,'right');
 for(let k of [60,240,400,560,720,840])text(x(k),426,k,14,G,'center');
 line([x(t),y(-16)],[x(t),y(gain)],W,1.5,[3,4]);dot([x(t),y(gain)],8,gain>0?T:O);
 text(616,459,'k  /  decimal exponent of site count',15,W,'center');
 stats([['Earlier exponent','5/4'],['Current exponent','9/7'],['Log₁₀ ratio',f(gain,3)],['Smaller bound',gain>0?'Report 230':'Report 117']]);
}
if(ix===2){
 const [a,b,h,z,w,p,q,ins,L0]=D.samples[t];
 $('output').textContent=String(a);
 const tet=[[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]],pts=[];
 for(let j=0;j<17;j++){
   let n=j-1,k=j===0?0:j<=8?1:2,u=[1,h,-z][k],mass=[w,p/8,q/8][k],base=k?tet[m.floor(n%8/2)]:[0,0,0];
   let s=m.sqrt(1-u*u)*(j%2?1:-1),v=base.map(x=>s*x*.5);
   let elev=[.24,-.12,1.25];
   let xyz=v.map((x,i)=>x+u*elev[i]);
   let V=[u,...r(4).map(i=>m.floor(n%8/2)===i?s:0)];
   pts.push({j,k,mass,V,xy:tr(xyz,1,0,0)});
 }
 const bounds=i=>[m.min(...pts.map(v=>v.xy[i])),m.max(...pts.map(v=>v.xy[i]))];
 const [xl,xh]=bounds(0),[yl,yh]=bounds(1),sc=m.min(170,333/(yh-yl),384/(xh-xl));
 for(let v of pts){v.xy[0]=224+sc*(v.xy[0]-(xl+xh)/2);v.xy[1]=234+sc*(v.xy[1]-(yl+yh)/2)}
 const pair=(i,j)=>{
   let m0=pts[i].V.reduce((s,x,k)=>s+x*pts[j].V[k],0);
   return pts[i].mass*pts[j].mass*(.14*(a-1)**2+m.max(0,(1+a*m0)**2-(a-1)**2));
 };
 let sum=0,peak=0;
 for(let i of r(17))for(let j of r(17)){let cost=pair(i,j);sum+=cost;peak=m.max(peak,cost)}
 if(m.abs(sum-L0)>1e-12)throw Error('price mismatch');
 const col=[O,T,P];
 for(let i=0;i<17;i++)for(let j=i+1;j<17;j++){
    let v=pts[i],u=pts[j],same=v.k===u.k;
    if(same&&m.floor((i-1)/2)!==m.floor((j-1)/2))line(v.xy.slice(0,2),u.xy.slice(0,2),col[v.k]+'6b',1);
    if(i>0&&j-i===8)line(v.xy.slice(0,2),u.xy.slice(0,2),'#90aaca70',1,[3,5]);
 }
 for(let v of [...pts].sort((i,j)=>i.xy[2]-j.xy[2]))dot(v.xy,54*m.sqrt(v.mass),col[v.k]);
 text(637,67,'Weighted iid contributions',17,W,'center','bold');
 const x=481,y=90,g=18.1;
 for(let i=0;i<17;i++){
    rect(x+i*g,y-8,g-1,4,col[pts[i].k]);rect(x-8,y+i*g,4,g-1,col[pts[i].k]);
    for(let j=0;j<17;j++){
      let u=m.sqrt(pair(i,j)/peak);
      rect(x+j*g,y+i*g,g-1,g-1,'rgb('+[0,1,2].map(k=>m.round([35,51,90][k]*(1-u)+[250,233,186][k]*u)).join(',')+')');
    }
 }
 for(let j of [1,9]){line([x+j*g-1,y],[x+j*g-1,y+17*g],W,1);line([x,y+j*g-1],[x+17*g,y+j*g-1],W,1)}
 text(635,426,'Brighter cells contribute more',14,G,'center');
 text(635,453,'Largest term  '+f(peak,5),16,W,'center');
 for(let i=0;i<3;i++){let x=39+139*i;dot([x,438],7,col[i]);text(x+14,443,['Pole','Positive ring','Negative ring'][i],14,W);text(x+14,468,f([w,p/8,q/8][i],5),15,col[i])}
 let d=ins-.94;
 stats([['Probe price',f(ins,13)],['Probe minus 0.94',(d>0?'+':'−')+m.abs(d).toExponential(3)],['Actual iid price',f(L0,8)],['Ordered terms','289']]);
 $('#read').textContent=(ins<.94?'This probe beats 0.94. The full iid price stays higher. ':'This probe and the iid price both exceed 0.94. ')+'The cutoff for universal insertion by exact designs lies above 2.6377886926 and at most 2.64.';
}
