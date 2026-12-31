function update(){
 renderWalk();renderHistory();renderContacts();renderRestore();
 $('verdict').className='note';
 html('verdict','Ready to check the load, four ticks, ten protected contacts, reconstruction, input clearing, continuation and exact return to the supplied mass words.');
}
html('fixture',options(Object.entries(gallery).map(([k,[v]])=>[k,v]))+'<option value="custom" disabled>Edited pairing</option>');
html('square',options(pairs.map(([i,j],k)=>[k,i+' · '+j])));
$('fixture').onchange=()=>choose(val('fixture'));
$('contrast').onclick=()=>choose(eq(state.R,second)?(eq(state.T,second)?'I':'II'):'base');
$('bit').onchange=update;
$('view').onchange=$('square').onchange=renderWalk;
$('back').onclick=()=>setTick(now-1);
$('step').onclick=()=>setTick(now+1);
$('tabs').onclick=e=>{if(e.target.dataset.panel)panel(e.target.dataset.panel)};
$('ticks').onclick=$('samples').onclick=e=>{
 const data=e.target.closest('button')?.dataset;
 if(data)setTick(+data.n,+data.k||cut);
};
$('finish').onclick=()=>{setTick(4);$('all').click();panel('history')};
$('minus').onclick=()=>move(-1);$('plus').onclick=()=>move(1);
$('record').onchange=()=>{
 masked=new Set([...document.querySelectorAll('#record input:not(:checked)')].map(s=>+s.dataset.index));
 $('keep').value=masked.size?'custom':'4';renderHistory();
};
$('keep').insertAdjacentHTML('beforeend','<option value="custom" disabled>Custom subset</option>');
$('keep').onchange=()=>{masked.clear();renderHistory()};
$('all').onclick=()=>{$('keep').value='4';$('keep').onchange()};
$('coordinates').onclick=e=>{if(e.target.dataset.p!=null){coord=+e.target.dataset.p;renderHistory()}};
$('matrix').onchange=renderHistory;
$('mode').onchange=renderContacts;
$('same').onclick=()=>choose('II');
$('compare').onclick=e=>{if(e.target.dataset.loss!=null){loss=+e.target.dataset.loss;renderRestore()}};
$('print').onclick=()=>print();
$('reset').onclick=()=>{
 for(const id of ['mode','square','view','matrix','bit'])$(id).selectedIndex=0;
 loss=0;choose('I');panel('walk');
};
prices();$('reset').click();
