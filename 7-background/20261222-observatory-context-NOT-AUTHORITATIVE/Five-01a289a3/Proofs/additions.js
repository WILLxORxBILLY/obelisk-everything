function archives(){
 page.innerHTML='<div class="caps">Proofs from the session packages</div><h1>Archive contents</h1><p>The earlier library lacked these file hashes. This includes older versions and diagrams. The turn identifiers indicate which answer cited the package. Select the title to read the recovered text or open the local model. Unpacked code has not been executed.</p><div class="bar"><input id="afind" aria-label="Search archive" placeholder="Topic, file, turn or formula"><select id="atype"><option value="">All formats</option>'+['md','tex','lean','pdf','svg','glb','html'].map(x=>'<option value=".'+x+'">'+x+'</option>').join('')+'</select></div><p id="acount"></p><div id="aitems"></div>'
 function show(){
 let q=$('afind').value.toLowerCase(),type=$('atype').value
 let f=D.archives.map((x,i)=>[x,i,D.files[x.sha256.slice(0,12)+x.extension]]).filter(([x,i,z])=>(!type||x.extension===type)&&[x.turns,x.member,z?.body||''].join(' ').toLowerCase().includes(q))
 $('acount').textContent=f.length+' matches'
 $('aitems').innerHTML=f.map(([x,i,z])=>'<div class="panel"><small>'+i+' · '+esc(x.member)+' · '+x.turns.split(' ').map(ref).join(' ')+'</small><a class="title" href="'+(z?'#file/'+x.sha256.slice(0,12)+x.extension:x.file?(x.file.startsWith('/')?extURL(x.file):x.file):extURL(x.archive))+'">'+esc(z?.title||x.member.split('/').pop())+'</a><small>'+(x.file?esc(x.origin):'ZIP only · opens source archive')+'</small></div>').join('')
 }
 $('afind').oninput=$('atype').onchange=show;show()
}
