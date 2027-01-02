"""Generate a planted full return and a mutation invisible on the projection."""
from pathlib import Path
# Fixed by the 2,7 swap. Ordinary rounds have identical cost. Anchor includes the hole.
for name,words in [('perfect',['1493805:']*4),
                   ('enhanced',['493805','19361493805','1493805','6193805'])]:
 w=''.join(words)
 s=Path(name+'.cpp').read_text()
 a=s.index('    if(positive){')
 b=s.index('    for(int j=1;',a)
 s=s[:a]+f'    top=4;limit={len(w)};string planted="{w}";goal=word(0,planted);\n'+s[b:]
 if name=='enhanced':
  s=s.replace('I goal2=j<5?pairkey(goal,j):rad[0]|(parity(aux[j]&rad[0])?rad[0]<<11:0);',
  '''I goal2=0;
    if(j<5)goal2=pairkey(goal,j);
    else{
      U x=0;
      for(int t=0;t<5;t++)if(cols[t]&aux[j])x^=goal>>(11*t);
      goal2=(goal&2047)|((x&2047)<<11);
    }''')
 a=s.index('       M R=0;')
 b=s.index('       struct Hash',a)
 s=s[:a]+'''       M R=0;for(char c:planted)R=col(R,c-48);
       if(!positive)R^=M(1)<<6;
'''+s[b:]
 s=s.replace('dfs(dfs,R,m,0);','dfs(dfs,R,m,0);assert(bool(full)==positive);')
 Path(__import__('sys').argv[1],name+'test.cpp').write_text(s)
