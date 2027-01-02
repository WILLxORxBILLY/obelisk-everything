from pathlib import Path as P
p=P('book.py');s=p.read_text().replace("for k in 'Report Inquiry",'''chapter('MandateSource','Grand Plan · Original program and decision record','Earlier edition',P('../house-29203/Grand-Plan.md'))
chapters[-1]['text']=chapters[-1]['text'].replace('](#','](index.html#')
for k in 'Report Inquiry''')
p.write_text(s)
p=P('book.html')
s=p.read_text().replace(' let formulas=[]',r''' let formulas=[]
 if(file.includes('/notes/')){
  s=s.replace(/\t(imes|heta|au|ext|o\b|frac)/g,(_,q)=>'\\t'+q)
  s=s.replace(/\\\(([^]+?)\\\)|\\\[([^]+?)\\\]|\$([^\s$][^$\n]{0,350}?)\$/g,(m,x,y,z)=>{
   let v=x||y||z
   if(z&&/^\d/.test(z)&&z.includes(' '))return m
   try{katex.renderToString(v,{throwOnError:true,trust:false})}catch(e){return m}
   let i=formulas.push([v,!!y])-1;return 'FORMULA'+i+'ENDFORM'
  })
 }''')
p.write_text(s)
