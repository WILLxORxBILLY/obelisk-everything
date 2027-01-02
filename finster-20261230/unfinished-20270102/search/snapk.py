import sys,pickle; sys.path.append('../full')
import exactfull as X
X.setk(sys.argv[1]); X.snap(pickle.load(open(sys.argv[2],'rb')),10**14,sys.argv[3])
