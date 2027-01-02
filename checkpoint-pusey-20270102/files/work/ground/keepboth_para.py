"""One conflict in CHAIN.md where the branch changed only the paragraph 'How this fits steps' and mine only added whole steps before it: my steps, then their paragraph word for word. Anything else: stop."""
import re,subprocess,sys
F='/home/user/obelisk-everything/framework-20261223/CHAIN.md'; H='**How this fits steps'
c=open(F,encoding='utf8').read()
if c.count('<<<<<<< ')!=1: sys.exit('STOP: not one conflict')
i=c.index('<<<<<<< '); j=c.index('>>>>>>> ',i); e=c.index('\n',j)+1; a,m=c[c.index('\n',i)+1:j].split('\n=======\n',1)
if not a.startswith(H) or a.count('\n- **') or H not in m: sys.exit('STOP: theirs is not just that paragraph')
k=m.index(H); mine,para=m[:k].strip('\n'),m[k:].rstrip('\n')
if not re.match(r'- \*\*\d+\. ',mine): sys.exit('STOP: mine is not whole steps')
base=subprocess.run(['git','-C','/home/user/obelisk-everything','show','stash@{0}^:framework-20261223/CHAIN.md'],capture_output=True,text=True,check=True).stdout
if para not in base: sys.exit('STOP: I changed that paragraph too')
c=c[:i]+mine+'\n\n'+a.rstrip('\n')+'\n'+c[e:]; open(F,'w',encoding='utf8').write(c); print('kept my steps whole and their paragraph word for word')
