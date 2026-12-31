const W=@audit@, J=@exchange@;
function phase(){
 let n=val('n'),idx=val('idx'),[a,m,u,r,per,free]=W.curves[n],S=W.sign,G=W.G[n];
 $('both').max=n;let k=val('both');
 set('nn',n);set('pn',idx);set('pairs',k);
 const pt=i=>[14+13.9*(i%32),14+14*(i>>5)];
 set('map',svg(dot(pt(idx),8.5,gold)+range(512).map(i=>dot(pt(i),6,S[i]?red:teal)+(S[i]!==G[i]?dot(pt(i),2.7,'white'):'')).join(''),241));
 set('word',table([['Word · bit zero at right',W.words[idx].toString(2).padStart(9,'0')],['F, G',S[idx]+', '+G[idx]]]));
 set('contracts',bars([['Classical',1,teal],['Sign · free',free,blue],['Uniform seed',per,red],['Phase · copy',.5,steel]]));
 set('score',table([['This pairing',frac(128+n-k,256)],['Possible scores',n+1],['Absolute bias',m]]));
 set('defect',stats([['Mean defect U',u],['Original r²',r],['Sign entropy C',fmt(4*g(+m.split('/')[0]/+(m.split('/')[1]||1))/147)],['Uniform seed cap',frac(128+n,256)]]));
 const row=J.packet[n];set("plane",'<div class="stats">'+stats([["Old ray","1/2"],["Signed ray",frac((128-n)**2,32768)],["Outside both rays",row[2]],["Fold area ÷ π",row[3]]])+"</div><p class=note>Active name only for the first three readings. For balanced F and G the outside fraction is half the conditional sign variance. Multiply by twice the active mass 4/147 for the counted area divided by π.</p>");
 click('disk',()=>{choose(6/7,(+u.split('/')[0]/+(u.split('/')[1]||1))/(1-36/49));$('root').scrollIntoView()});
}
each('n idx both',phase);for(let [k,h] of Object.entries({exact:0,best:18,blind:128}))click(k,()=>{$('n').value=h;$('both').value=0;phase()});phase();
let chart=true;
function frontier(){
 let b=chart?6/7:val('bias')/1000,p=(1+b)/2,q=1-p,ratio=chart?4/39:val('gain')/1000,t=Math.asin(Math.sqrt(ratio)),M=val('move')/1000;
 const arg=z=>Math.atan2(z*Math.sin(t),1+z*Math.cos(t)),h=arg(q/p),a=arg(Math.sqrt(q/p));
 function point(w){let x=p*Math.sin(w)**2,y=q*Math.sin(t-w)**2;return [y-x,(p*Math.cos(w)+q*Math.cos(t-w))**2,x,y]}
 let top=point(h),bottom=point(a),eps=top[0]*M,lo=h,hi=a;
 for(let i=0;i<60;i++){let mid=(lo+hi)/2;if(point(mid)[0]>eps)lo=mid;else hi=mid}
 let [_,f,x,y]=point(hi),gain=4*p*q*ratio;
 set('bv',chart?'6/7':b);set('gv',chart?'4/39':ratio);set('eps',fmt(eps));
 const loc=[[125,51],[335,51],[125,191],[335,191]];
 let fig=line(loc[0],loc[3],teal,4)+line(loc[0],loc[2],blue,4)+line(loc[1],loc[3],blue,4);
 [p-x,x,y,q-y].forEach((v,i)=>{let [j,k]=loc[i];fig+=dot(loc[i],24+12*Math.sqrt(v),i==0||i==3?teal:blue)+'<text x="'+j+'" y="'+(k+5)+'" text-anchor="middle" style="fill:white">'+['A','B','C','D'][i]+'</text>'+txt([j+(i%2?47:-47),k+6],fmt(v),i%2?"start":"end")});
 set('tree',svg(fig,271));
 let span=top[1]-bottom[1],pt=z=>[35+386*z[0]/(top[0]||1),span<1e-14?115:181-143*(z[1]-bottom[1])/span];
 set('curve',svg(line([35,38],[421,38],light)+line([35,181],[421,181],light)+path(seq(w=>pt(point(a+w*(h-a)))),teal,3)+dot(pt([eps,f]),6,red)+txt([34,21],'Free '+fmt(top[1]),'start')+txt([34,207],'Held '+fmt(bottom[1]),'start')+txt([421,207],fmt(top[0]),'end')+txt([230,238],'Allowed increase in reference +'),252));
 set('bill',table([['Squared gain',chart?'4/147':fmt(gain)],['Current ceiling',f.toFixed(10)]]));
 set('change',stats([['Old reference +',fmt(p)],['New reference +',fmt(p+y-x)],['Maximum benefit',fmt(span)],['Leak x at zero drift',fmt(bottom[2])]]));
 set('cost',span<1e-14?'Both ceilings agree.':M?'Reference drift increases the best joint return. A system-only step with the whole reference fixed cannot enact this change.':'One one-sided sign constraint suffices. Allowing any positive increase raises the optimum.');
}
each('bias gain',()=>{chart=false;frontier()});each('move',frontier);
click('geo',()=>{chart=true;$('move').value=0;$('bias').value=857;$('gain').value=103;frontier()});
for(let [k,h] of Object.entries({held:0,loose:1000}))click(k,()=>{$('move').value=h;frontier()});frontier();
let mixing=false;
const Hrows=X=>range(4).map(i=>X[i&2].map((v,k)=>v+(i%2?-1:1)*X[(i&2)+1][k]));
function rows(){
 let z=$('pool').selectedIndex;
 let [L,R]=[J.collision,[[[3],[1],[0],[0]],[[2],[2],[1],[1]]],[[[2],[0],[0],[0]],[[1],[1],[1],[1]]]][z];
 if(mixing){L=Hrows(L);R=Hrows(R)}
 let pos=range(4),pic=txt([92,23],mixing?'Mix L':'Input L')+txt([368,23],mixing?'Mix R':'Input R');
 for(let i=0;i<4;i++){
 let y=60+53*i,j=pos.find(k=>''+R[k]==''+L[i]);
 if(mixing){pos.splice(pos.indexOf(j),1);pic+=line([152,y],[306,60+j*53],j==i?teal:red,2.5)}
 for(let x=0;x<2;x++){let u=x?368:92;pic+='<rect x="'+(u-59)+'" y="'+(y-19)+'" width="118" height="38" rx="6" fill="'+(x?ink:teal)+'"/><text x="'+u+'" y="'+(y+6)+'" style="fill:white;font-size:18px" text-anchor="middle">'+[L,R][x][i].join('　')+'</text>'}
 }
 set('exchange',svg(pic,250));set('swap',mixing?'Show inputs':'Mix both');
 set('equal',(mixing?'The output lists agree up to permutation. ':'')+['Only L contains parity 111 before mixing. Both input matrices have diagonal 2 and off-diagonal 1.','An extra unit lets 3 split into two doubles and two units in total. Without the unit, divisibility by 3 blocks conversion.','A single double becomes four units with free blank padding. Both inputs have total square 4.'][z]);
}
click('swap',()=>{mixing=!mixing;rows()});each('pool',()=>{mixing=false;rows()});rows();
function signal(){
 let k=val('power'),d=val('dark'),a=2/(2+d),b=2**k/(2**k+2*d);
 set('pp',k);set('dd',d);
 set('signal',bars([['Public · before',a,blue],['Public · after',b,k==2?teal:red]])+table([['Input','(1, 1) · (1, 0)'],['Sum and difference','(2, 1) · (0, 1)'],['Pass before',frac(2,2+d)],['Pass after',frac(2**k,2**k+2*d)]]));
 set('opaque',k!=2?'The reply reveals the private change. Signed permutations alone could never distinguish these powers.':d>1?'Hidden mixing passes, yet equal unit calibration fails. Quadratic weights can still be anisotropic.':'Private change invisible. Equal unit costs pass. The public reading still depends on which question was installed.');
}
each('power dark',signal);click('square',()=>{$('power').value=2;$('dark').value=1;signal()});signal();
const pop=i=>i.toString(2).replaceAll('0','').length;
function price(){
 let r=val('rank'),t=r-10,b=val('budget'),lost=Math.max(t-b,0);
 let pt=(x,y)=>[56+x*365/510,28-y*206/510],at=x=>pt(x,Math.min(x-t,0));
 let plot=range(6).map(i=>line(pt(0,-100*i),pt(510,-100*i),light)+txt([46,33+206*i*100/510],-100*i,'end')+txt([pt(i*100,0)[0],260],i*100)).join('');
 set('bb',b);set('schedule',svg(plot+path([at(0),at(t),at(510)],teal,4)+dot(at(b),7,red)+txt([215,295],'Schedule budget B · bits'),310));
 let n=range(r).filter(j=>pop(j)>1),counts=range(8).map(i=>n.filter(j=>pop(j)==i+2).length);
 set('degrees',svg(counts.map((a,i)=>txt([12,30+32*i],'Degree '+(i+2),'start')+line([116,25+32*i],[390,25+32*i],light,11)+line([116,25+32*i],[116+274*a/Math.max(...counts),25+32*i],i%2?teal:blue,11)+txt([446,30+32*i],a,'end')).join(''),266));
 set('scales',stats([['Affine rank',r-1],['Corrections for full scale',t],['Active feedback bits',Math.min(t,b)],['Best scale η',lost?'2<sup>−'+lost+'</sup>':'1']]));
 set('priceNote',lost?'Each additional bit doubles the scale until saturation. The uncorrected wires must all report plus in this construction.':'Full strength. The old input passes with certainty and the selected program must carry at least '+t+' bits of Shannon entropy on that input.');
}
each('rank budget',price);for(let [id,n] of Object.entries({fixed:0,half:1,saturate:2}))click(id,()=>{$('budget').value=n?val('rank')-10-(n==1):0;price()});price();
set('wire',range(265).filter(i=>pop(i)>1).map(i=>'<option>'+i+'</option>').join(''));
function erase(){
 let j=val('wire'),l=j&-j,t=val('outcome'),fix=val('correct'),c=t&&!fix,count=512>>pop(j),m=256-count;
 let curve=line([118,82],[230,135],blue,2)+line([342,82],[230,135],blue,2)+line([230,135],[230,185],steel,2);
 for(let [x,y,v] of [[118,72,l],[342,72,j-l],[230,137,j]])curve+=dot([x,y],26,ink)+'<text x="'+x+'" y="'+(y+6)+'" text-anchor="middle" style="fill:white">'+v+'</text>';
 set('circuit',svg(curve+txt([230,22],'a('+j+') = a('+l+') × a('+(j-l)+')')+txt([230,205],t?'X   −':'X   +')+txt([230,242],!t?'No phase to correct':fix?'CZ on '+l+' and '+(j-l):'Residual minus on '+count+' slots'),263));
 set('residue',svg(range(512).map(i=>dot([14+13.9*(i%32),14+14*(i>>5)],6,c&&(i&j)==j?red:teal)).join(''),241));
 set('erasure',stats([['Wire degree',pop(j)],['Residual minus',c?count:0],['Pass given reply',c?frac(m*m,65536):1],['Pass over both replies',fix?1:frac(65536+m*m,131072)]]));
}
each('wire outcome correct',erase);for(let [id,j] of [['first',3],['last',264]])click(id,()=>{$('wire').value=j;erase()});erase();
const cert=@orbit@;
function inspect(){
 const k=$('mark').selectedIndex,c=k==2?null:cert[k?'G':'F'],A=c?cert.certificates[k?18:0]:[65536,0,0,0,0,0,0,0,0];
 const w=c?c.weight[0]/cert.scale:0,eps=val('allow')*1e-7;
 set('noise',eps.toExponential(1));
 set('residues',svg(A.map((v,i)=>txt([8,21+i*30],'Dim '+cert.m[i],'start')+line([110,16+i*30],[366,16+i*30],light,10)+line([110,16+i*30],[110+256*Math.sqrt(v/Math.max(...A)),16+i*30],teal,10)+txt([450,21+i*30],v,'end')).join(''),280));
 const pt=(i,y)=>[41+393*i/256,14-y*36];
 set('spectrum',svg(range(7).map(i=>line(pt(0,-i),pt(256,-i),light)+txt([26,20+36*i],-i,'end')).join('')+range(256).map(i=>{let v=c?c.all[i][0]/cert.scale:+(i==255);return v?dot(pt(i+1,Math.log10(v)),c&&c.frequency==i+1?6:2.8,c&&c.frequency==i+1?red:blue):''}).join('')+txt([235,264],'Frequency   1 → 256'),280));
 set('weak',stats([['Shift rank',c?511:1],['Unseen directions',c?0:510],['Lightest weight',w?w.toExponential(5):0],['Worst excess norm',c?fmt(Math.min(1,eps/w)):1]]));
 set('why',!c?'Even exact refusal leaves 510 free directions.':!eps?'This single exact refusal fixes the entire return effect under advance invariance.':eps>=w?'An entire frequency plane can pass undetected within this tolerance.':'All false acceptances on perpendicular inputs are bounded. The least visible frequency is '+c.frequency+'.');
}
each('mark allow',inspect);click('zeroError',()=>{$('allow').value=0;inspect()});click('blindPlane',()=>{$('allow').value=100;inspect()});inspect();
