import * as T from 'three';
import {OrbitControls} from 'three/addons/controls/OrbitControls.js';
import {RoomEnvironment} from 'three/addons/environments/RoomEnvironment.js';
const $=id=>document.getElementById(id), {bank,cases,pairs,mesh:[xy,parts],masks}=data, routes=cases.routes;
let renderer,cam,world,control,draw,home,update,stage=1,index=6,tag='E',mode=0,cuts=[],mask=-1,focus=-1,show=false,timer;
const names='ABCDE', col='#57e2d0', gold='#ffbe75',red='#ff847a',val=v=>(v>255?'−':'+')+(v&255), text=(k,t)=>$(k).textContent=t, html=(k,t)=>$(k).innerHTML=t;
function setup(){
 const canvas=$('scene'),box=$('view');
 renderer=new T.WebGLRenderer({canvas,alpha:true,antialias:true,preserveDrawingBuffer:true});
 renderer.setPixelRatio(Math.min(2,devicePixelRatio));renderer.shadowMap.enabled=true;renderer.shadowMap.type=T.PCFSoftShadowMap;
 world=new T.Scene();cam=new T.OrthographicCamera(-150,150,150,-150,1,1250);cam.up.set(0,0,1);
 const env=new T.PMREMGenerator(renderer);world.environment=env.fromScene(new RoomEnvironment(),.04).texture;
 world.environmentIntensity=.78;renderer.toneMapping=T.ACESFilmicToneMapping;renderer.toneMappingExposure=1.15;
 const sun=new T.DirectionalLight(0xffebcb,2.7);sun.position.set(-80,-90,200);sun.castShadow=true;sun.shadow.mapSize.set(2048,2048);Object.assign(sun.shadow.camera,{left:-165,right:165,top:165,bottom:-165,far:520});sun.shadow.normalBias=.2;world.add(sun);
 const edge=new T.DirectionalLight(0x82dfff,2);edge.position.set(40,120,110);world.add(edge);
 const labels=xy.map(()=>{let e=document.createElement('b');$('labels').append(e);return e}),stack=[],bits=[],links=new T.Group();world.add(links);
 const mat=(color,m=.58)=>new T.MeshStandardMaterial({color,metalness:m,roughness:.32});
 for(const [n,c,k,p,f]of parts){
    const g=new T.BufferGeometry();g.setAttribute('position',new T.Float32BufferAttribute(p,3));g.setIndex(f);g.computeVertexNormals();
    (k?xy:[[0,0]]).forEach(([x,y],i)=>{
        const o=new T.Mesh(g,mat('#'+c));o.position.set(x,y,0);o.castShadow=o.receiveShadow=true;world.add(o);stack.push([o,k,n,i])
    })
 }
 xy.forEach(([x,y],i)=>{
    for(let j=0;j<8;j++){
        const g=new T.RingGeometry(12,16,14,1,j*Math.PI/4-.31,.62);
        let o=new T.Mesh(g,new T.MeshBasicMaterial());o.position.set(x,y,23.08);world.add(o);bits.push([o,i,j])
    }
 });
 const V=(x,y,z)=>new T.Vector3(x,y,z);
 draw=()=>{
    renderer.render(world,cam);
    xy.forEach(([x,y],i)=>{
        let p=V(x,y,26+.41*+$('lift').value).project(cam);
        labels[i].style.left=50*(1+p.x)+'%';labels[i].style.top=50*(1-p.y)+'%';
    })
 };
 control=new OrbitControls(cam,canvas);control.enablePan=false;control.minZoom=.63;control.maxZoom=3.5;control.maxPolarAngle=1.48;control.addEventListener('change',draw);
 home=(plan=false)=>{cam.position.copy(plan?V(0,-.01,370):V(123,-272,260));control.target.set(0,0,16);cam.zoom=1;cam.updateProjectionMatrix();control.update();draw()};
 new ResizeObserver(()=>{const w=box.clientWidth,h=box.clientHeight,l=Math.max(133*h/w,119);Object.assign(cam,{left:-l*w/h,right:l*w/h,top:l,bottom:-l});cam.updateProjectionMatrix();renderer.setSize(w,h,false);draw()}).observe(box);
 home();
 update=(V0,n,j,hot,delta)=>{
    let z=.14*+$('lift').value;
    for(let [o,k,name,i]of stack){
        o.position.z=k*z;
        if(name=='cap')o.material.color.set(i==j?0xad6322:i==7?0x106665:0x24344a)
    }
    for(let [o,i,k]of bits){o.position.z=23.08+3*z;o.material.color.set(V0[i]>>k&1?i==j?gold:col:'#30465a')}
    labels.forEach((e,i)=>{e.textContent=n[i]+' '+val(V0[i]);e.style.color=i==j?gold:i==7?col:'white'});
    for(let l of [...links.children]){l.geometry.dispose();l.material.dispose();links.remove(l)}
    function arc(a,b,c,r,opacity,height){
        const u=V(...xy[a],24+3*z),v=V(...xy[b],24+3*z),m=u.clone().lerp(v,.5);m.z+=height;
        let path=new T.QuadraticBezierCurve3(u,m,v);
        let line=new T.Mesh(new T.TubeGeometry(path,48,r,8,false),new T.MeshBasicMaterial({color:c,transparent:true,opacity,depthWrite:false}));links.add(line);
        if(r>1){let arrow=new T.Mesh(new T.ConeGeometry(3.5,9,18),new T.MeshBasicMaterial({color:c}));arrow.position.copy(path.getPoint(.68));arrow.quaternion.setFromUnitVectors(V(0,1,0),path.getTangent(.68));links.add(arrow)}
    }
    pairs.forEach(([a,b],h)=>{
        if(focus>=0){if(h==focus)arc(a,b,hot[h]?col:red,.97,1,79);return}
        if(mask>=0){if(masks[mask].includes(h))arc(a,b,hot[h]?col:'#758fa6',.48,.75,48);return}
        if(show&&hot[h])arc(a,b,'#9cd5f7',.32,.45,40);
        if(delta[h])arc(a,b,hot[h]?col:red,.67,.88,53);
    });
    if(j>=0&&focus<0&&mask<0)arc(j,7,gold,1.36,1,92);
    draw()
 };
}
try{setup()}catch(error){$('labels').textContent='3D requires WebGL 2. The matrix and timeline remain available.';update=()=>{}}
const s=(x,y,t,c='white',f=12)=>'<text x="'+x+'" y="'+y+'" fill="'+c+'" font-family="monospace" font-size="'+f+'" text-anchor="middle">'+t+'</text>';
const line=(x,y,a,b,c)=>'<path d="M'+x+' '+y+' L'+a+' '+b+'" stroke="'+c+'" stroke-width="2" fill="none"/>';
html('deps',[[84,36,84,72],[253,36,253,72],[84,103,170,144],[253,103,170,144]].map(a=>line(...a,'#617c94')).join('')+['F18 + closed bank','Bounded cuts','Unique history','Actual receiver','Safe delivery'].map((t,i)=>{
 let x=i==4?170:i%2?253:84,y=i==4?160:i<2?22:87,c=i==2?col:gold;
 return '<rect x="'+(x-78)+'" y="'+(y-17)+'" width="156" height="34" rx="5" fill="#142739" stroke="'+c+'"/>'+s(x,y+4,t,c)
}).join(''));
function render(){
 const {w,p}=routes[index], [ids,runs]=bank[tag],run=runs[index], [V,G,S]=run[stage],old=run[Math.max(0,stage-1)],diff=G.map((g,i)=>g^old[1][i]),a=stage?ids[names.indexOf(w[stage-1])]:-1;
 let n=V.map((v,i)=>i==7?'X':ids.includes(i)?names[ids.indexOf(i)]+(ids.indexOf(i)==4?'*':''):'r'+i);
 update(V,n,a,G,diff);
 text('status',stage?'Slot '+a+' → 7   /   X '+val(old[0][7])+' → '+val(V[7]):'Entry   /   X '+val(V[7]));
 text('pair',focus<0?diff.reduce((a,b)=>a+b)+' changed pairs':pairs[focus].map(i=>n[i]).join(' × ')+' = '+G[focus]);
 let g='<span></span>'+n.map(x=>'<span>'+x+'</span>').join('');
 for(let i=0;i<9;i++){
    g+='<span>'+n[i]+'</span>';
    for(let j=0;j<9;j++){
        let h=pairs.findIndex(([a,b])=>a==Math.min(i,j)&&b==Math.max(i,j));
        g+='<span data-j="'+h+'" class="cell '+(G[h]?'hot ':'')+(diff[h]?'diff ':'')+(h>=0&&(h==focus||masks[mask]?.includes(h))?'sel':'')+'">'+(i==j?'·':G[h])+'</span>'
    }
 }
 html('grid',g);let sig=S^old[2];
 html('bits',[0,1,2,3].map(i=>'<button aria-pressed="'+(mask===i)+'" data-m="'+i+'">b'+i+' · '+(sig>>i&1)+'</button>').join(''));
 text('readout',mask<0?'Change code '+sig+' / 15 · Parities of 33 distinct comparisons.':masks[mask].length+' terms · '+masks[mask].filter(i=>diff[i]).length+' toggled.');
 text('count','Cut '+stage+' / 8   ·   '+(p?'−':'+' )+' final phase');
 let seg=[],l=0;
 for(let j of cuts){let key=tag+run[l][0][7]+'-'+w.slice(l,Math.min(l+4,j))+mode;seg.push([l,j,bank[key]]);l=j}
 let bad=seg.find(q=>q[2]),[i,j,twin]=bad||seg.find(q=>q[1]>=stage)||seg.at(-1);
 html('seq',run.map(([v],h)=>'<button aria-pressed="'+(stage==h)+'" class="'+(cuts.includes(h)||!h?'sample ':'')+(bad&&i<h&&h<j?'lost':'')+'" data-h="'+h+'"><small>'+h+'</small>'+(h?w[h-1]:'in')+'<small>'+val(v[7])+'</small></button>').join(''));
 text('answer',cuts.length+' endpoints · '+(bad?'Collision':$('issue').checked&&!cuts.includes(4)?'Missing cut 4':'Paid writes certified'));$('answer').style.color=bad?red:col;
 text('why','Cuts '+i+' → '+j+'   /   '+w.slice(i,j));
 let svg='';
 if(twin){
    const [off,k,q,r,P,Q]=twin;
    text('case','Replace hits '+(i+off+1)+'–'+(i+off+k)+' as shown. The retained answers agree.');
    for(let h=0;h<2;h++){
        let Y=h?Q:P,u=h?r:q,c=h?red:col;
        for(let v=0;v<Y.length;v++){
            let x=22+v*296/k,y=30+49*h;
            if(v)svg+=line(x-296/k+20,y,x-20,y,c)+s(x-148/k,y-8,u[v-1]<0?'wait':n[u[v-1]],c);
            svg+=s(x,y+4,val(Y[v]),'white',11)
        }
    }
    text('detail',P.at(-1)==Q.at(-1)?'The full signed endpoints coincide. Interior evidence is necessary.':'Only the final sign separates these orders. A grade reading loses it.')
 }else{
    text('case','Each interval passes the uniqueness test. This block uses '+(j-i)+' of '+(j-i)+' available writes.');
    for(let h=i;h<=j;h++){
        let x=24+292*(h-i)/(j-i);if(h>i)svg+=line(x-292/(j-i),46,x,46,col);
        svg+='<circle cx="'+x+'" cy="46" r="6" fill="'+(h==i||h==j?col:gold)+'"/>'+s(x,72,val(run[h][0][7]))+s(x,29,h==i?'in':w[h-1],gold)
    }
    text('detail',j-i==3?'Triple test uses full Gram, X bit 3 and a calibrated sign.':'Full endpoint comparisons fix the ordered positive writes under the stated cap.')
 }
 html('proof',svg);
 text('title',mode?'Signed windows · ≤3':'Grade windows · ≤2');
 text('rule','Every block must have distinct letters. The budget allows one wait or one hot write per opportunity. A cut at 4 cannot prove E* was issued.');
 text('fault',['Two extra A hits from the installed bank restore every signed value. A missing bound erases the evidence.','Replacing a working actor by a copy with the same signed value changes identity alone.','A sign flip after the last read leaves its transcript intact. The read must reach the receiver.','A cold E* at cut 4 and a skipped E* give exactly the same bank.'][$('attack').selectedIndex]);
}
function refresh(){
 index=$('route').selectedIndex;tag=$('bank').value;mode=$('mode').selectedIndex;
 let k=mode+2*+$('issue').checked;
 cuts=routes[index].c[k].slice();focus=mask=-1;
 html('wall',routes.map(({w,c},i)=>'<button data-i="'+i+'" aria-pressed="'+(i==index)+'"><span class="'+(new Set(w.slice(0,4)).size==4?'a':'')+'">'+w+'</span><span>'+Array.from({length:8},(_,j)=>'<i class="'+(c[k].includes(j+1)?'on':'')+'"></i>').join('')+'</span></button>').join(''));
 render()
}
function toggle(h){if(h>0&&h<8)cuts=cuts.includes(h)?cuts.filter(x=>x!=h):cuts.concat(h).sort((a,b)=>a-b);render()}
function step(d){stage=(9+stage+d)%9;render()}
html('route',routes.map(({w})=>'<option>'+w+'</option>').join(''));$('route').selectedIndex=index;
for(let k of ['bank','mode','route','issue'])$(k).onchange=refresh;
$('grid').onclick=e=>{let h=+e.target.dataset.j;focus=h==focus||!(h>=0)?-1:h;mask=-1;render()};
$('bits').onclick=e=>{mask=+e.target.dataset.m;focus=-1;render()};
$('clear').onclick=()=>{mask=focus=-1;render()};$('attack').onchange=render;
$('lift').oninput=render;$('wall').onclick=e=>{let b=e.target.closest('button');if(b){$('route').selectedIndex=+b.dataset.i;refresh();$('view').scrollIntoView()}};
$('seq').onclick=e=>{let h=+e.target.closest('button')?.dataset.h;if(!Number.isFinite(h))return;if(e.shiftKey)toggle(h);else{stage=h;render()}};
$('back').onclick=()=>step(-1);$('next').onclick=()=>step(1);$('play').onclick=()=>{if(timer){clearInterval(timer);timer=null}else timer=setInterval(()=>step(1),1200);text('play',timer?'Pause':'Play')};
$('reset').onclick=()=>{home?.();$('lift').value=0;focus=mask=-1;render()};$('plan').onclick=()=>home?.(true);$('graph').onclick=()=>{show=!show;$('graph').setAttribute('aria-pressed',show);render()};
$('save').onclick=()=>{let e=document.createElement('a');e.href=$('scene').toDataURL();e.download=tag+'-'+routes[index].w+'-'+stage+'.png';e.click()};
$('omit').onclick=()=>toggle(cuts.find(x=>!$('issue').checked||x!=4));$('restore').onclick=refresh;
refresh();
let chosen=3;
function lab(){
 let r=data.tests[$('square').selectedIndex],m=$('sense').selectedIndex;
 let y=v=>v[0]+' '+['·',v[1]^v[3]^v[4],v[6]^v[7]^v[8],v[1]^v[9]^v[10],v[1]^v[3]^v[4]^v[12]][m], [b,e,t,v]=r[chosen];
 text('eq','b = B(X,J)   /   '+['f is absent','f = B(A,J) ⊕ q(A) ⊕ q(X)','f = B(A,A₀) ⊕ B(X,A₀) ⊕ B(J,X₀)','f = B(A,J) ⊕ B(A+X, R)  ·  R = '+[221,181][$('square').selectedIndex],'f = B(A,J) ⊕ q(A) ⊕ q(X) ⊕ q(X₀) B(A+X,104)'][m]);
 let a=['','',''],seen=new Set();
 for(let [i,[p,h,k,u]]of r.entries()){
    let same=p==b&&y(u)==y(v);if(same)seen.add(k);
    a[p]+='<button style="color:'+([col,gold,red][k])+';margin:3px" aria-pressed="'+same+'" data-it="'+i+'">'+(h?h.map(k=>'AXJ'[k]).join('→'):'wait')+' · '+y(u)+'</button>'
 }
 html('pre',a[0]);html('post',a[1]);let p=[[170,32],[62,148],[278,148]];
 let g=[[1,2],[0,2],[0,1]].map(([i,j],k)=>line(...p[i],...p[j],v[k]?col:'#364554')).join('');
 g+=p.map(([x,z],i)=>'<circle cx="'+x+'" cy="'+z+'" r="21" fill="#12283c" stroke="'+(i==e?.[1]?red:gold)+'"/>'+s(x,z+5,'AXJ'[i],gold,16)).join('');
 html('plot','<svg viewBox="0 0 340 185">'+g+s(170,116,seen.size>1?'COLLISION':'SEPARATED',seen.size>1?red:col)+'</svg>');
 text('explain','Selected '+(e?e.map(k=>'AXJ'[k]).join('→'):'wait')+'. Highlighted moves have the same readings. Teal waits, gold fires, coral violates. The diagram shows the resulting hot pairs.');
}
for(let id of ['pre','post'])$(id).onclick=e=>{if(e.target.dataset.it){chosen=+e.target.dataset.it;lab()}};
$('sense').onchange=$('square').onchange=lab;lab();
