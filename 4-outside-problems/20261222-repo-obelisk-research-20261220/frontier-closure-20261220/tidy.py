from pathlib import Path as P
import shutil,hashlib,subprocess
h='7462bee452d57741e6273c95bbe4645c488b6625'
assert subprocess.check_output(['git','--git-dir=objects.git','cat-file','--batch-check','--batch-all-objects']).decode().splitlines()==[h+' blob 101653340']
assert subprocess.check_output(['git','--git-dir=objects.git','cat-file','blob',h])==(P('packets')/h).read_bytes()
shutil.rmtree('objects.git')
