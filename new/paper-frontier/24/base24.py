from pathlib import Path
import sys
root24=Path(__file__).resolve().parent
sys.path.insert(0,str(root24.parent/'23'))
from ground import *
os.chdir(root24)
R0=[a for a in triangles if len(g[a])>=47]
