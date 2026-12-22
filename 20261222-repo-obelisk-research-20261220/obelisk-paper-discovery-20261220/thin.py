from localgit import *
from works import read,save
g=read('git-roots.csv');u=Path('../../obelisk-v6/.git/objects').resolve()
out=[]
for x in g:
 p=Path(x['source'])
 if x['status']!='unavailable' or not p.is_file():continue
 d=Path(x['location']);d.mkdir(exist_ok=True)
 git(d,'init','--bare','-q');(d/'objects/info/alternates').write_text(str(u)+'\n')
 q=subprocess.run(['git','-C',str(d),'bundle','unbundle',str(p)],capture_output=True)
 print(d.name,q.returncode,q.stderr.decode()[:110])
 ids=[z.split()[0] for z in q.stdout.decode().splitlines()]
 for idx,h in enumerate(ids):git(d,'update-ref','refs/heads/from-pack-'+str(idx),h)
 lines=git(d,'rev-list','--objects','--all','--not','--alternate-refs').decode(errors='replace').splitlines()
 print('heads',len(ids),'objs',len(lines))
 for line in lines:
  h,_,f=line.partition(' ')
  if valid('obelisk',f):out.append([str(p),h,f])
save('thin-bundles.csv',out,'source sha path')
