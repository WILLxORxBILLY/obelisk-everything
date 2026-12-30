// Report 45. All displayed curve values are floating evaluations of the proved formulas.
function qSing8(){
 const presets=['Mixed ranks','Singular pair','Near singular','W and D'];
 main.innerHTML=head('45　 /　 SPLIT SPECTRA','How far does the singular bound reach?',
  'Vary the spectra freely. The lower bound uses three symmetric powers and allows any correlation between spectrum and orientation. A positive margin excludes a cheaper law at κ = 7/172.')+
 box('<h2>One spectrum at a time</h2><div class="row choices"><button id=s8a>Edit A</button><button id=s8b>Edit B</button><label>Negative split '+input('s8q',121,40)+'</label></div><div id=s8map></div><small>Click the map to move the selected point. The horizontal scale is (R − 1) / (R + 1). The slider closes the remaining gap to q = R − 1 logarithmically, then reaches zero gap.</small>',
 '<h2>One law on two spectra</h2><div class=row>'+select('s8preset',presets)+'<label>Share of B '+input('s8share',100,50)+'<b id=s8pct></b></label></div><div id=s8curve></div><div id=s8out></div><p class=qSub>Each spectrum contributes a score b from its first three symmetric powers. The shaded gap is the penalty for nonzero determinants. We average w across both spectra before squaring.</p>')+
 note('<b>Certified region.</b> If every mark has a ≥ 15/8, Report 45 gives L ≥ 0.9401 − 0.192 (𝔼w)², with w = √(tr(X²) √det X). This excludes every singular law in that range and all laws satisfying (𝔼w)² ≤ 1/2000. The map and curve sample the sharper formula. A nonpositive margin leaves the comparison open.');
 const clamp=t=>Math.max(0,Math.min(1,t)),ruler=t=>(t-1)/(t+1),rad=t=>(1+t)/(1-t);
 const col=[A,V],colors=['#e8e9eb','#c1e8db','#65bda9','#168777','#105f5a'];
 let marks,active,exact,field='',cached=-1;
 const pretty=(t,n=4)=>t===0?'0':Math.abs(t)>999||Math.abs(t)<10**-n?t.toExponential(2):fmt(t,n);
 const gap=k=>k===121?0:10**(-k/10);
 function read([R,u,k]){
  const v=1-gap(k),p=(R+1)*u,q=(R-1)*v,a=R*R+(p*p+q*q)/2,M=4*(1+a),
   U=Math.max(1.5,(R+1+p)*(R-1+q)),H=8+3*M+2*R*(p*p-q*q),
   D=H<0?0:Math.min(.09/M,(.01875-.00838/U)/U),
   w=Math.sqrt(M*(R*R-1)*Math.sqrt((1-u)*(1+u)*gap(k)*(1+v))),
   b=8*.195*(.19964-.843*D)+.02*(8+M/2)+.36*H*Math.sqrt(D)
     -(4*.195**2+10*.01**2/.0066+20*.18**2+.01818);
  return {R,u,k,p,q,a,w,b,delta:b-.192*w*w-.94};
 }
 function reset(){
  const n=+el('s8preset').value;
  if(el('s8preset').options.length>presets.length)el('s8preset').remove(presets.length);
  marks=[[[1.5,.12,40],[5/3,.3,121]],[[1.5,0,121],[5/3,0,121]],
         [[1.5,0,120],[5/3,0,120]],[[Math.sqrt(2),0,0],[Math.sqrt(2.5),0,0]]][n];
  active=0;exact=n===1||n===2;el('s8share').value=50;paint();
 }
 const x=t=>58+478*t,y=t=>265-229*t;
 function heat(k){
  if(cached===k)return field;
  // Horizontal runs keep each color in one compact SVG path.
  const bins=colors.map(()=>[]),nx=216,ny=104,level=d=>d<=0?0:d<.001?1:d<.01?2:d<.1?3:4;
  const f=t=>t.toFixed(2);
  for(let j=0;j<ny;j++){
   let start=0,old=-1;
   for(let i=0;i<=nx;i++){
    const c=i===nx?-1:level(read([rad((i+.5)/nx),(j+.5)/ny,k]).delta);
    if(c===old)continue;
    if(old>=0)bins[old].push('M'+f(x(start/nx))+' '+f(y((j+1)/ny))+'h'+f(478*(i-start)/nx)+'v'+f(229/ny)+'H'+f(x(start/nx))+'Z');
    start=i;old=c;
   }
  }
  let s=bins.map((v,i)=>v.length?'<path shape-rendering="crispEdges" fill="'+colors[i]+'" d="'+v.join('')+'"/>':'').join('');
  [1,1.5,2,3,5,9].forEach(R=>{let X=x(ruler(R));s+=line(X,y(0),X,y(1),'#ffffff70')+tx(X,285,String(R))});
  s+=tx(536,285,'∞')+tx(545,304,'R',N,'end');
  [0,.25,.5,.75,1].forEach(t=>s+=line(58,y(t),536,y(t),'#ffffff70')+tx(47,y(t)+5,String(t),gray,'end',13));
  // Exact level curves parameterized by R. Every admissible p lies in [0,R+1].
  [15/8,2.5].forEach((a,i)=>{
   const v=1-gap(k),end=(v*v+Math.sqrt(v**4+(2+v*v)*(2*a-v*v)))/(2+v*v);
   const pts=range(101).map(j=>{
    const R=end-(end-1)*(1-j/100)**2;
    return [x(ruler(R)),y(Math.sqrt(Math.max(0,2*(a-R*R)-((R-1)*v)**2))/(R+1))];
   });
   s+=path(pts,'#ffffffb0',4)+path(pts,i?V:N,2.1,i?'5 4':'');
  });
  s+=tx(58,18,'p / (R + 1)',N,'start')+tx(536,18,k===121?'q = R − 1   ·   singular':k===0?'q = 0':'q = (R − 1) × (1 − 10⁻ᵏ)   ·   k = '+fmt(k/10,1),N,'end');
  s+=line(58,305,84,305,N,2)+tx(91,310,'a = 15/8',N,'start')+line(200,305,226,305,V,2,'5 3')+tx(233,310,'a = 5/2',V,'start');
  s+=tx(58,337,'Sampled margin above 0.94',gray,'start',13);
  const labs=['≤ 0','0 to .001','.001 to .01','.01 to .1','≥ .1'];
  colors.forEach((c,i)=>{const p=58+95.6*i;s+=oRect(p,346,95,8,c)+tx(p+47,371,labs[i],N,'middle',13)});
  cached=k;field=s;return s;
 }
 function paint(){
  const data=marks.map(read),m=data[active],t=+el('s8share').value/100;
  el('s8q').value=m.k;el('s8pct').textContent=Math.round(t*100)+'%';
  ['s8a','s8b'].forEach((id,i)=>el(id).setAttribute('aria-pressed',i===active));
  const X=x(ruler(m.R)),Y=y(m.u);
  let s=heat(m.k);
  s+=line(X,36,X,265,'#fff',1.5,'4 3')+line(58,Y,536,Y,'#fff',1.5,'4 3');
  if(data[1-active].k===m.k){
   const h=data[1-active];
   s+=pt(x(ruler(h.R)),y(h.u),5,col[1-active]);
  }
  s+=pt(X,Y,10,col[active])+tx(X,Y+4,active?'B':'A','white','middle',12);
  s+=oRect(58,36,478,229,'transparent','Move '+(active?'B':'A')+' in the current slice','class="act" id="s8target"');
  el('s8map').innerHTML=svg(382,s)+stats([['R',pretty(m.R,3)],['p',pretty(m.p,3)],['q',pretty(m.q,6)],['a',pretty(m.a,4)]]);
  el('s8target').onclick=e=>{
   const u=e.target.ownerSVGElement,point=new DOMPoint(e.clientX,e.clientY).matrixTransform(u.getScreenCTM().inverse());
   marks[active]=[rad(Math.min(.99999,clamp((point.x-58)/478))),clamp((265-point.y)/229),m.k];changed();
  };
  const mix=(q,key)=>(1-q)*data[0][key]+q*data[1][key],before=q=>mix(q,'b')-.94,
   after=q=>before(q)-.192*mix(q,'w')**2,draw=range(151).map(i=>i/150),
   lo=Math.min(0,after(0),after(1)),hi=Math.max(0,before(0),before(1)),
   pad=Math.max(.00001,.13*(hi-lo)),left=87,right=536,
   X1=q=>left+(right-left)*q,Y1=r=>28+193*(hi+pad-r)/(hi-lo+2*pad);
  let v=tx(6,13,'Lower bound minus 0.94',N,'start',14)+tx(535,13,'Share of B',gray,'end',13);
  const ticks=[0];if(hi>pad)ticks.push(hi);if(-lo>pad)ticks.push(lo);
  ticks.forEach(a=>v+=line(left,Y1(a),right,Y1(a),a===0?N:L,a===0?1.5:1)+tx(left-10,Y1(a)+4,pretty(a),a===0?N:gray,'end',12));
  const top=draw.map(q=>[X1(q),Y1(before(q))]),bottom=draw.map(q=>[X1(q),Y1(after(q))]);
  v+='<polygon points="'+top.concat(bottom.slice().reverse()).map(z=>z.join(',')).join(' ')+'" fill="#b8a0ce" opacity=".24"/>';
  v+=path(top,V,2,'6 4')+path(bottom,G,3.3)+line(X1(t),28,X1(t),221,N,1.4,'4 4');
  v+=pt(X1(t),Y1(before(t)),4.5,V)+pt(X1(t),Y1(after(t)),6,G);
  [0,.25,.5,.75,1].forEach(q=>v+=tx(X1(q),239,100*q+'%',gray,'middle',13));
  v+=line(87,263,116,263,V,2,'6 4')+tx(124,268,'Before penalty',V,'start')+line(310,263,339,263,G,3)+tx(347,268,'After penalty',G,'start');
  v+=tx(12,302,'Spectrum',gray,'start',13)+tx(183,302,'a',gray)+tx(320,302,'w',gray)+tx(485,302,'b − 0.94',gray);
  data.forEach((m,i)=>{
   const yy=328+31*i;
   v+=line(12,yy-18,545,yy-18)+pt(24,yy-4,10,col[i])+tx(24,yy,i?'B':'A','white','middle',12)+tx(44,yy,m.w===0?'singular':'full rank',N,'start',13)+tx(183,yy,pretty(m.a),N)+tx(320,yy,pretty(m.w),N)+tx(485,yy,pretty(m.b-.94),N);
  });
  el('s8curve').innerHTML=svg(367,v);
  const value=after(t),status=exact?'Certified for all shares':value>1e-9?'Positive sampled margin':'No strict exclusion shown';
  el('s8out').innerHTML=stats([['Penalty',pretty(.192*mix(t,'w')**2,5)],['Margin',pretty(value,5)]])+
   '<p class=qSub><b style="color:'+(value>1e-9?G:A)+'">'+status+'</b> · L ≥ 𝔼b − 0.192 (𝔼w)²</p>';
 }
 function changed(){
  exact=false;
  const p=el('s8preset');if(p.options.length===presets.length)p.add(new Option('Custom pair','4'));p.value='4';paint();
 }
 el('s8a').onclick=()=>{active=0;paint()};el('s8b').onclick=()=>{active=1;paint()};
 el('s8preset').onchange=()=>{if(+el('s8preset').value<4)reset()};
 el('s8share').oninput=paint;
 el('s8q').oninput=()=>{marks[active][2]=+el('s8q').value;changed()};
 reset();
}
