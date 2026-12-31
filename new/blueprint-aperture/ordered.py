"""Extra ordering lead and negative tests for spare command values."""
from minimal import *
if __name__=='__main__':
    for u in range(2):
        for k in (2,3):
            for j,s in enumerate(masks(k)):
                name='Wire'+('U' if u else 'E')+''.join(str(i+1) for i in s)
                print(json.dumps(issue(small(u,k,j,True),name,sys.argv[1],'--record' in sys.argv),separators=(',',':')))
        for j in (6,7):
            name='Pad'+('U' if u else 'E')+str(j)
            print(json.dumps(issue(small(u,2,j),name,sys.argv[1],'--record' in sys.argv),separators=(',',':')))
