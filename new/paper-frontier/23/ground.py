from pathlib import Path
import sys
place=Path(__file__).resolve().parent
sys.path.insert(0,str(place.parent/'22'))
from base import *
sys.path.insert(0,str(place.parent/'19'))
import axis as ax
os.chdir(place)
