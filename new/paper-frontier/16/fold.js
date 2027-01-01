const G=D.letters[0],FOLD=INSERTFOLD, FF=faces(8);
const parity=x=>pc(x)%2,profile=t=>G.reduce((v,g,i)=>v|(parity(FOLD.B.reduce((r,m,j)=>r^(m&g&&((t>>j)&1)?m&g:0),0))<<i),0);
function folded(e,state,repair){
 let [i,j]=e,[grade,m,p,s]=state,w=m^(1<<i)^(1<<j),[x,y,z]=FOLD.edges[i+'-'+j];
 let q=p^x,t=s^parity(z&m)^parity(y&(p^((m>>j)&1?x:0)));
 if(w&1){
   if(repair){t^=(q&1)^parity(w&80);q^=2}
   w^=255
 }
 return [grade^G[i]^G[j],w,q,t]
}
function selectFaces(t){
 let m=profile(t);
 return FF.filter(([a,b,c,d])=>((m>>a^m>>b)&1)&&((m>>c^m>>d)&1))
}
function descend(reset=false){
 let t=v('grade'),A=selectFaces(t);
 if(reset)$('actors').innerHTML=A.map(([a,b,c,d],i)=>'<option value="'+i+'">'+(G[a]^G[b])+' and '+(G[c]^G[d])+'</option>').join('');
 $('gval').textContent=t;
 let f=A[v('actors')],m=profile(t);
 if(!f){$('fold').innerHTML='';$('outf').textContent='No disjoint double hit on this profile.';$('sf').disabled=true;return}
 $('sf').disabled=false;
 let [a,b,c,d]=f,edges=[[a,b],[c,d]],U=[t,m,v('ip'),0];
 let s=head(20,29,'EARLY U8    /    GRADE '+t+'    /    ACTORS '+(G[a]^G[b])+' AND '+(G[c]^G[d]));
 for(let r=0;r<=1;r++){
   let x=20+r*485,ok;
   s+=label(x,78,r?'Transport the sign and index':'Complement the mask alone',ink,25);
   ['Path','Grade','Profile','Index','Sign'].forEach((name,i)=>s+=mid(x+[25,98,216,338,407][i],118,name,gray,15));
   let end=[];
   for(let z=0;z<2;z++){
      let h=folded(edges[z],U,r),l=folded(edges[1-z],h,r);end.push(l);
      [U,h,l].forEach(([g,w,p,b],i)=>{
        let y=157+z*146+i*40;
        if(!i)s+=seg(x,y-24,x+440,y-24);
        s+=mid(x+25,y,['AB','BA'][z][i-1]||'·',teal)+mid(x+98,y,g)+mid(x+338,y,p)+mid(x+407,y,sign(b),b?red:teal,23);
        for(let j=0;j<8;j++){
          let on=(w>>(7-j))&1;s+=rect(x+143+18.5*j,y-17,17,23,on?ink:light,3)+mid(x+152+18.5*j,y,on,on?'white':gray,13)
        }
      })
   }
   ok=end[0][2]===end[1][2]&&end[0][3]!==end[1][3];
   s+=rect(x,422,440,47,ok?pale:blush)+mid(x+220,452,ok?'Opposite signs':'Failed order comparison',ok?teal:red,19)
 }
 plot('fold','Comparison profile and complement correction',490,s);
 $('outf').textContent='Profile '+m+'. Both paths end at grade '+(t^G[a]^G[b]^G[c]^G[d])+'. This grade menu includes all 256 mathematical inputs. The early U8 bank alone need not supply each input.'
}
opts('ip',4);$('grade').oninput=()=>descend(true);$('actors').onchange=$('ip').onchange=()=>descend();
function counterexample(){$('grade').value=1;$('ip').value=0;descend(true);$('actors').value=selectFaces(1).findIndex(f=>String(f)==='0,1,2,5');descend()}
$('bad').onclick=counterexample;counterexample();
