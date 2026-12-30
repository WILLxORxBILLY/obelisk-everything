function qClose9(){
 main.innerHTML=head('54   /   A WHOLE-SUPPORT TEST','Eighty contacts determine the other forty pairs',
 'Assume all distinct auxiliary inner products are at most −1, with equality and zero wedge on the 80 edges. Fixing any one sign gives four opposite pairs in an eight-point set. The price bound at right needs only the resulting determinant list.')+
 box('<h2>Ten overlapping eight-point sets</h2><div class=row><label>Coordinate '+select('o9k',range(5).map(i=>i+1))+'</label><label>Sign '+select('o9s',['−','+'])+'</label></div><div id=o9cube></div>',
 '<h2>Across the full boost family</h2><div class=row><label>Base '+select('o9n',['D  ·  sixteen','W  ·  ten'])+'</label><label>Boost h '+input('o9h',100,30)+'</label></div><div id=o9plot></div>')+
 note('Three of the four pair centers must coincide. The ten overlapping sets reduce every exception to one of 16 single vertices or 40 opposite pairs. The final norm equation gives two roots. The inequality on the other pairs eliminates −5/7.');
 function draw(){
  const k=+el('o9k').value,b=+el('o9s').value*2-1;
  let pairs=[],pts=[],s='';
  sign9.forEach((u,i)=>{if(u[k]==b)sign9.forEach((v,j)=>{if(i<j && v[k]==b && dot9(u,v)==-3)pairs.push([i,j])})});
  let labels=pairs.map(a=>a[0]).concat(pairs.map(a=>a[1])),xy=i=>[192+141*Math.cos(i*Math.PI/4),180+141*Math.sin(i*Math.PI/4)];
  for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)s+=line(...xy(i),...xy(j),j-i==4?V:'#9fcebe',j-i==4?2:1.6,j-i==4?'6 3':'');
  labels.forEach((u,i)=>{let [x,y]=xy(i);s+=pt(x,y,16,N)+tx(x,y+5,u,'white')});
  s+=tx(389,33,'LABEL    SIGN ROW',gray,'start',12);
  labels.forEach((u,i)=>{let y=65+32*i;s+=tx(405,y,u,N,'end');sign9[u].forEach((a,j)=>s+=tx(428+23*j,y,a==1?'+':'−',k==j?A:gray,'middle',18))});
  el('o9cube').innerHTML=svg(365,s)+table(['Inside the class','Count','Inner product'],[['Solid contacts',24,'−1 given'],['Dashed opposites',4,'−3 forced']])+'<small>Labels are ordered by sign. The drawing shows incidence only.</small>';
  const isW=+el('o9n').value, n=isW?10:16,h=+el('o9h').value/100;
  function score(h){
    let y=h*h,q=isW?1:1.5,a=1+q+(isW?1.4:2)*y,v=(isW?.4:.5)*y,U=n*a,H=n*(1+v)/a;
    let c=Math.sqrt(q*(1+y)),z=isW?[c-h*Math.SQRT2,c+h*Math.SQRT2,...Array(8).fill(c)]:range(16).map(i=>c+(i<8?-1:1)*h/Math.SQRT2);
    let F=T=>4*(4+.14*(U-2*n+T))/(T*(4+.14*U)-.14*n*n);
    return [F(H)-.94,F(sum(z.map(t=>1/(1+t*t))))-.94]
  }
  let top=1.05*score(1)[1],X=t=>65+455*t,Y=t=>302-255*t/top,g='';
  for(let j=0;j<=4;j++)g+=line(65,Y(top*j/4),520,Y(top*j/4),L)+tx(55,Y(top*j/4)+5,fmt(top*j/4,2),gray,'end')+tx(X(j/4),325,fmt(j/4,2));
  [G,B].forEach((c,j)=>g+=path(qTicks(0,1,150).map(t=>[X(t),Y(score(t)[j])]),c,3,j?'6 4':'')+pt(X(h),Y(score(h)[j]),6,c));
  g+=tx(65,19,'Price floor above 0.94',N,'start',14)+tx(297,354,'Boost parameter h   /   slice 0 to 1',gray)+line(X(h),34,X(h),302,N,1,'2 4');
  el('o9plot').innerHTML=svg(365,g)+table(['Price floor','h = '+fmt(h,2)],[['<b style="color:'+G+'">All directions</b>',fmt(.94+score(h)[0],8)],['<b style="color:'+B+'">Axis boost · signed weight minimum</b>',fmt(.94+score(h)[1],8)]])+'<small>Analytic bounds for all h ≥ 0. The curves omit off-diagonal excess.</small>';
 }
 wire('o9k o9s o9n o9h',draw)
}
function qWidth9(){
 main.innerHTML=head('51 + 52   /   SPECTRAL STABILITY','How much splitting can the comparison absorb?',
 'On the sixteen fixed demicube directions the inequality holds throughout the teal rectangle for independent clouds with arbitrary internal eigenvectors. A displacement ξ from those references incurs a quantified error. The right panel applies without fixed labels.')+
 box('<h2>Split cloud  ·  sufficient territory</h2><div class=row><label>Mark '+input('w9x',60,22)+'</label><label>Split '+input('w9e',100,70)+'</label></div><div id=w9band></div>',
 '<h2>Unrestricted orientation  ·  isolation</h2><div class=row><label>Hypothesis '+select('w9alt',['Spectral deficit','Fourteen cap errors'])+'</label><label>Transport exponent '+input('w9cost',150,70)+'</label></div><div id=w9tube></div>')+
 note('These are sufficient conditions. Outside them the comparison can still hold. The isolation widths are conservative and were proved using exact contact spectra, fourth powers and explicit remainder bounds. Exponents are displayed directly to prevent numerical underflow.');
 function draw(){
  let x=(+el('w9x').value-30)/1000,e=+el('w9e').value/1e6,a=2/(.8-x),X=a=>72+450*(a-2.38)/.24,Y=e=>304-253*e/125;
  let pic=sw9(72,51,450,253,'#fbf0df')+sw9(X(200/83),Y(100),X(200/77)-X(200/83),Y(0)-Y(100),'#c1e9da');
  for(let j=0;j<=5;j++)pic+=line(72,Y(25*j),522,Y(25*j),'#b7caca',1,'3 3')+tx(62,Y(25*j)+5,25*j,gray,'end')+tx(X(2.4+.04*j),325,fmt(2.4+.04*j,2));
  pic+=line(X(2.5),51,X(2.5),304,N,1.5,'3 3')+pt(X(a),Y(1e6*e),7,B)+tx(72,25,'Split e  ×  10⁶',N,'start')+key9(255,25,'#82d5b7','Proved')+key9(376,25,'#f3d8aa','Outside test')+tx(290,351,'Squared separation a = R²',N);
  el('w9band').innerHTML=svg(365,pic)+table(['Uniform label example','Value'],[['a  /  e',fmt(a,6)+'  /  '+fmt(e,6)],['Admissible mean ξ up to',ex9((x*x+e*e+.0125*Math.abs(x))/16)]])+'<small>Equal x and e on all labels. The adjacent fraction is 5/8. More general marks use the joint inequality in Report 52.</small>';
  let alt=+el('w9alt').value,b=alt?100000:1024,c=alt?100005:515,t=+el('w9cost').value;
  let s=tx(42,35,'SUFFICIENT INPUT',gray,'start',12)+tx(42,78,'Error ≤ 10⁻'+b.toString().split('').map(n=>'⁰¹²³⁴⁵⁶⁷⁸⁹'[n]).join(''),N,'start',28)+tx(42,110,alt?'Cap mass deviations plus mean potential error':'Smaller truncated squared spectral distance',gray,'start',15);
  s+=tx(42,163,'PROVED GAIN   /   L − 0.94',gray,'start',12)+tx(42,211,'≥ 10⁻'+String(c+4*t).split('').map(n=>'⁰¹²³⁴⁵⁶⁷⁸⁹'[n]).join(''),G,'start',36)+tx(42,242,'when d₂ = 10^('+(t?-t:0)+')',N,'start',17);
  s+=sw9(42,264,472,19,L)+sw9(42,264,472*t/150,19,G)+tx(42,312,'0',gray,'start')+tx(514,312,'150',gray,'end')+tx(278,345,'−log₁₀ of transport distance d₂',gray);
  el('w9tube').innerHTML=svg(365,s)+table(['Contact operator','Least positive eigenvalue'],[['W · ten words','9 − √73'],['D · sixteen signs','(28 − 8√10) / 3']])+'<small>Conditional guarantee for the indicated distance. The display does not construct a law at that distance.</small>';
 }
 wire('w9x w9e w9alt w9cost',draw)
}
