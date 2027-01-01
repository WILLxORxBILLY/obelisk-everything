()=>{
document.body.innerHTML='<div id="stage"><div class="brand">OBELISK　 /　 HIDDEN RETURN　　 21</div><div id="head"></div><div id="pict"></div><div id="sub"></div><div id="story"></div><div id="meter"></div><div id="tip"></div></div>'
$('pict').append(H)
document.head.insertAdjacentHTML('beforeend','<style>body{background:#0e2332;color:#f6f8f5}#stage{width:1280px;height:720px;position:relative;overflow:hidden;background:radial-gradient(ellipse at 20% 53%,#213f51,#0d2030 70%)}#head{font:50px Georgia;letter-spacing:-1.35px;top:83px;left:51px}.brand,#head,#pict,#story,#meter,#tip,#sub{position:absolute}.brand{font:600 16px monospace;letter-spacing:2.5px;left:54px;top:39px;color:#86d6c8}#story{top:175px;left:576px;width:641px}#pict{left:24px;top:129px;width:540px;height:478px}#scene{width:100%;height:100%}#sub{top:599px;left:70px;width:440px;text-align:center;font:16px monospace;color:#b2c5d1}#tip{width:1180px;bottom:31px;left:52px;font:22px system-ui;color:#e2ede9}#meter{left:52px;bottom:83px;height:3px;background:#67c8ba}.k{font-size:17px;color:#75cbc1}#tags button{border-radius:50%;border-width:0;font-size:13px}#tags button:not(.orange):not(.jade){opacity:0}#stage p{color:#ccdae1;font-size:22px;line-height:1.48;margin:19px 0}strong{color:#fdaf71}.hero{font:40px Georgia;margin:10px 0 20px}.row2{display:flex;justify-content:space-between;font:22px monospace;padding:13px 8px;border-bottom:1px solid #426273}small{color:#8eddd0;font:19px monospace}.orange{color:#ffbd89}.track{height:10px;display:flex;gap:4px;margin:18px 0 8px}.track i{flex:1;border-radius:2px;background:#375363}</style>')
let z=document.createElement('input');z.type='hidden';z.id='zoom';z.value=102;document.body.append(z)
const both=[0,1].map(i=>{s.route=i;return replay()});s.route=0
const stage=(k,title,line,story,tip)=>{$('head').textContent=title;$('sub').textContent=line;$('story').innerHTML='<div class=k>'+k+'</div>'+story;$('tip').textContent=tip}
const bars=(run,j,c)=>'<div class=track>'+range(24).map(i=>'<i style="background:'+(i>=j?'#385465':run.notes[i].h?c:'#b18ae3')+'"></i>').join('')+'</div>'
function timing(j,d){
 return both.map((run,i)=>{
  let v=run.states[j],x=run.order[3],u=run.notes[j-1],k=j>24?48-j:j
  return '<div style="margin:23px 0 31px"><div class=row2><span style="color:'+(i?'#ffb673':'#74dacb')+'">'+(i?'94 → 63':'63 → 94')+'</span><span>X　'+signed(v[x])+'</span><span>Y　'+signed(v[8])+'</span></div>'+bars(run,k,i?'#ed9555':'#57c8b6')+'<small>'+(j===0?'Born from P × U':j===48?'All nine roles restored':run.name(u.b)+'  ←  '+run.name(u.b)+' × '+run.name(u.a)+(u.d?'⁻¹':'')+'　  '+(u.h?'write':'miss'))+'</small></div>'
 }).join('')
}
window.frame=(t)=>{
 yaw=.29+.16*t;pitch=.26+.26*Math.sin(t*.39);paint();$('meter').style.width=(1176*t/36)+'px'
 if(t<5){
  stage('01　/　Positive stock','Where does the order sign live?','10 hubs    ·    30 opposite exchanges','<div class=hero>63 → 94　 versus　 94 → 63</div><p>Both pairs produce the same service actor.</p><div class=row2>63　·　 27 × 91 <strong>grade 64</strong></div><div class=row2>94　·　122 × 58 <strong>grade 64</strong></div><p>The amber edge marks a negative exchange when their signed products agree.</p>','The CAD projection preserves incidence. The camera has no physical meaning.')
 }else if(t<17.6||t>=28){
  let rev=t>=28,j=rev?24+Math.min(24,Math.floor((t-28)*3.6)):Math.min(24,Math.floor((t-5)*2.15))
  stage((rev?'05　/　Inverse':'02　/　Forward')+'　　　 '+(rev?j-24:j)+' / 24 operations',rev?'Undo the actual word on each bank':'Follow the same right slot through both uses','Selected pair    ·    fixed E roster',timing(j)+(rev?'<p>Restore every sign before discharge.</p>':'<p>Violet marks an issued offer that misses.</p>'),rev?'A reversed list presupposes access to the continuing bank. Camera time is illustrative.':'X receives the common product. Y tests the selected parent twice, once after rotation.')
 }else if(t<22){
  stage('03　/　Terminal read','A relative sign survives on five operands','The edge alone cannot prove custody','<div class=hero>(P V R T)⁻¹ Y</div><div class=row2>63 → 94　  X −7　  Y +69 <strong>−1</strong></div><div class=row2>94 → 63　  X −7　  Y −69 <strong>+1</strong></div><p>Reselect the bank between service and scan. The service can reverse while the entire observed terminal bank stays fixed.</p>','The scalar reports the witnessed order. Binding it to the service requires continuity at the seam.')
 }else{
  let i=Math.min(4,Math.floor((t-22)*.85)),j=[-1,8,3,0,12][i],h=D.repair.E,c=h.cases[j+1][2]
  let code=range(32).map(k=>{let v=h.cases.find(x=>x[2]===k),x=k%8*78,y=Math.floor(k/8)*51;return box(x,y,73,45,k===c?'#fcaf69':v?v[0]?'#725d94':'#16776f':'#345164')+text(x+36,y+28,v?(v[1]<0?'clean':v[1]):'·',k===c?I:'white',20)}).join('')
  stage('04　/　One late sign fault','Five binary reads distinguish 28 possibilities','E decoder    ·    normalized syndrome','<div class=hero>63 first　 /　 '+(j<0?'clean':'fault in slot '+j)+'</div>'+svg(624,204,code)+'<p>Codes 0–31 in row order. Teal starts with 63, violet with 94. Cells name the damaged slot.</p>','Thirteen roles suffice. With twelve, even all closed sign reads give only sixteen values.')
 }
}
}
