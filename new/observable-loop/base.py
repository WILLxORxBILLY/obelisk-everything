import sys,os
from pathlib import Path
sys.path[:0]=['../observable-act/boundary','../observable-act/joint']
old=os.getcwd()
os.chdir('../observable-act/regeneration')
sys.path.insert(0,'../boundary');sys.path.insert(0,'../joint')
from receipt import *
os.chdir(old)
out.mkdir(exist_ok=True)
