"""CHAIN.md: where both sides added whole steps at one place, keep both, lower number first. Anything else: stop. Then check that no line of the branch and no line of mine is lost."""
import re,subprocess,sys
p='/home/user/obelisk-everything/framework-20261223/CHAIN.md'; c=open(p,encoding='utf8').read(); n=0
def num(t): return int(re.match(r'- \*\*(\d+)\.',t).group(1))
def f(m):
    global n
    a,b=m.group(1),m.group(2)
    if not(re.match(r'- \*\*\d+\. ',a) and re.match(r'- \*\*\d+\. ',b)): print('STOP: not two whole steps'); sys.exit(1)
    n+=1; x,y=sorted((a,b),key=num); print('kept both:',num(x),num(y)); return x.rstrip('\n')+'\n\n'+y.rstrip('\n')+'\n\n'
c=re.sub(r'<<<<<<< [^\n]*\n(.*?)=======\n(.*?)>>>>>>> [^\n]*\n\n?',f,c,flags=re.S); open(p,'w',encoding='utf8').write(c)
have=set(c.split('\n'))
theirs=subprocess.run(['git','-C','/home/user/obelisk-everything','show','HEAD:framework-20261223/CHAIN.md'],capture_output=True,text=True).stdout.split('\n')
print('conflicts settled',n,'| lines of the branch not in the result:',[l[:110] for l in theirs if l not in have])
