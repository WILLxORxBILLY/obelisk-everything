from wires import *
import json
m=os.environ['M']+'/'
def table(sq):
    B=sparse.load_npz(m+'B%d.npz'%sq)
    free=np.load(m+'free%d.npy'%sq)
    return B,free
