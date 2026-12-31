const W=@audit@, C=@counts@, gaps=@gaps@;
let reverse=false;
function flag(){
 const w=val('w'),u=val('u'),y=val('y'),z=val('z'),r=''+w+u;
 const pts=[[w,u,y,z,r],[w,u^w,y,z,r],[w,u^z,y^w^z,z,r]];
 if(reverse)pts.reverse();
 let pic=['Start',reverse?'f + d':'f',reverse?'f':'f + d'].map((v,j)=>txt([155+j*118,22],v)).join('');
 ['Sign w','Partner u','Flag y','Dual z','Reference'].forEach((v,i)=>{
 let h=58+i*50;pic+=txt([8,h+5],v,'start')+line([155,h],[391,h],light,2);
 pts.forEach((t,j)=>{pic+=dot([155+j*118,h],21,j&&t[i]!=pts[j-1][i]?gold:teal)+'<text x="'+(155+j*118)+'" y="'+(h+6)+'" text-anchor="middle" style="fill:white;font-weight:bold">'+t[i]+'</text>'})});
 set('wires',svg(pic,289));set('redo',reverse?'Forward':'Reverse');
 set('native',table([['Reference pair',r],['System returns at end',reverse||!z?'Yes':'No'],['Final flag',pts[2][2]],['Initial flag',pts[0][2]],['Flag change',w^z],['Intermediate displacement',pts[1][1]^pts[0][1]]]));
 set('verdict',reverse?'The inverse clears the capture and restores the complete initial condition.':z?'The dual bit necessarily changes the system. The difference of the flag readings is the complement of w.':y?'The system returns. An initial one in the flag reverses the direct answer.':'A clean flag records w. The complete system and reference return pointwise.');
}
each('w u y z',flag);click('flip',()=>{$('z').value=1-val('z');reverse=false;flag()});click('blank',()=>{$('z').value=$('y').value=0;reverse=false;flag()});click('redo',()=>{reverse=!reverse;flag()});flag();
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
function menu(){
 let m=val('m')/4,S=W.cuts.map(([a,b])=>a+m*b),low=Math.min(...S),score=99225+340*m;
 set('mv',m);set('answers',svg(S.map((w,i)=>dot([25+45*(i%10),25+44*Math.floor(i/10)],w<0?18:10+8*Math.sqrt(w/1556),w<0?red:w?teal:gold)).join(''),273));
 set('fails',table([['Minimum',low],['Negative outcomes',S.filter(x=>x<0).length]]));
 set('vals',table([['Transverse bound',99225],['Free bound',102361],['Reported return',score],['J ⊗ J numerator',52+4*m],['Extra product',-104*m],['All real product values','Unchanged']]));
 set('diagnosis',m===0?'This pool attains the transverse ceiling.':(low<0?'A standard answer is negative. ':'All sixty tests pass. ')+(score>102361?'Both ceilings fail. ':'The transverse ceiling fails. ')+'The extra phase-sensitive probe rules this candidate out.');
}
each('m',menu);for(let [k,h] of Object.entries({genuine:0,fake:48,edge:49,fail:50}))click(k,()=>{$('m').value=h;menu()});menu();
function limit(){
 let n=val('step')-1,loc=i=>[53+15.8*i,4-9.5*Math.log10(gaps[i])];
 set('places',n+1);
 set('converge',svg([5,10,15,20,25].map(i=>line([48,4+i*9.5],[442,4+i*9.5],light)+txt([43,9+i*9.5],'1e−'+i,'end')+txt([loc(i-1)[0],303],i)).join('')+path(range(25).map(loc),teal,2)+range(25).map(i=>dot(loc(i),i===n?6:3,i===n?red:teal)).join('')+txt([230,332],'Decimal index'),344));
 set('cert','<b>Wrong-sign intensity x</b><p>'+C[n].x+'</p><b>Return</b><p>'+C[n].f+'</p><b>Gap to the real optimum</b><p>'+gaps[n].toExponential(8)+'</p>');
}
each('step',limit);click('fine',()=>{$('step').value=25;limit()});limit();
