from lower import *
from trial import measure
from rank import make
from standalone.build import Direct47,Direct53
import os
def pilot(choices):
    Y=read(os.environ['F'])
    return measure({cls.__name__:(cls,Y) for cls in choices},[],Path(os.environ['OUT']),make)
if __name__=='__main__':pilot([Direct47,Direct53,Registers,Memory,Split,Dense,Raw])
