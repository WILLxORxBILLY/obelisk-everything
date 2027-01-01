from pathlib import Path
import os,json,tempfile,subprocess,runpy
assert __debug__
dictionary=json.loads(subprocess.check_output([os.environ['B'],'dict']))['payload']['result']
words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
assert [d['token'] for d in dictionary['entries']]==words
print('All 32 dictionary tokens match original order')
check=runpy.run_path('../../frames/native.py')['check']
actors=runpy.run_path('../../../beal/Native.py')['actors']
with tempfile.TemporaryDirectory() as a,tempfile.TemporaryDirectory() as b:
 p=actors(Path(a))
 check(p,Path(b))
 check(Path('../../../beal/Future.obl'),Path(b))
 out=check(Path('Carry.obl'),Path(b))
 mass=[u*v for u in (3,3,1) for v in (3,3,1)]
 assert out['indicator']==out['exceptional']==[int(z%3!=0)for z in mass]
 print('Nine attainable records, unique exceptional cell of mass 1/49')
