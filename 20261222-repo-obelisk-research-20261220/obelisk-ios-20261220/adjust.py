from pathlib import Path
p=Path('make.cjs')
s=p.read_text()
s=s.replace("output:'html',throwOnError",r"output:'html',macros:{'\\F':'\\mathbb{F}','\\HC':'\\mathrm{HC}','\\AND':'\\mathrm{AND}'},throwOnError")
s=s.replace('esc(r.title)+\'</h3>\'','md(r.title).trim().replace(/^<p>|<\\/p>$/g,"")+\'</h3>\'')
s=s.replace("md(v).replace",r"""md(v.replace(/Original \/Users\/\S+\.md\.? ?/gi,'').replace(/\/Users\/\S+/g,'archived source')).replace""")
s=s.replace("+(groups[k+1]?nav('g'+i+'r'+(k+1),'Next range ›'):'')","")
s=s.replace("md(body)+'<p class=\"muted\">'+nav('proofmenu','All chapters')+(ch[i+1]?' &nbsp; / &nbsp; '+nav(ch[i+1][0],'Next chapter ›'):'')+'</p>'","md(body)")
s=s.replace("let body=load(file+'.md')","let body=load(file+'.md').split('**Reproduction.**')[0]")
s=s.replace("out+=page(id,'Chapter '","if(id==='b03')body=body.replace(/^# .+$/m,'# Permutation CNOTs and distance\\n\\n**Reading order.** This chapter presents the initial theorem. Chapter 2 removes one dependency from a written proof. Chapter 3 extends the ordinary weight-five converse from distance six to distance four.')\n out+=page(id,'Chapter '")
s=s.replace('await document.fonts.ready',"""await document.fonts.ready
 for(let c of document.querySelectorAll('.card')){
   if(c.offsetHeight>701)c.classList.add('small')
   if(c.offsetHeight>701&&!c.querySelector('h3'))c.classList.add('tight')
   if(c.offsetHeight>701&&c.querySelector('h3')){
    c.classList.remove('small')
    let h=c.querySelector('h3')
    h.innerText=c.id.slice(1)+' · Score rationale'
    if(h.offsetTop-c.offsetTop<690)c.classList.add('long')
   }
 }
 for(let l of document.querySelectorAll('.rec'))if(l.offsetHeight>705)l.style.breakInside='auto'""")
s=s.replace('err.slice(0,10)','err.slice(0,30)')
p.write_text(s)
