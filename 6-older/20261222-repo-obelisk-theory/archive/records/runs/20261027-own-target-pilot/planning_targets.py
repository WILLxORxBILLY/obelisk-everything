# SPDX-License-Identifier: MIT
"""Planning for the own-target pilot (tracker #55), part A: builds the targets (own_target_pilot.target) and the
near-surface table once, noise-free, before predictions.md was written. Disclosed in predictions.md.
Usage (from an empty directory): /usr/bin/python3 -u planning_targets.py CACHE.json  -> writes tg.pkl here."""
import sys, time, math, multiprocessing as mp
P=__import__("os").path.dirname(__import__("os").path.abspath(__file__))
sys.path.insert(0,P)
import own_target_pilot as O
if __name__=="__main__":
    t0=time.time()
    with mp.Pool(4, initializer=O.T._init, initargs=(sys.argv[1],)) as pool:
        tg=pool.map(O.target,[(s,d) for s in O.T.SEEDS for d in O.D])
        print("targets %.1fs"%(time.time()-t0))
        ns=pool.map(O.near_surface,[(s,x,law) for law in O.LAWS for x in O.D for s in O.TABLE_SEEDS])
        print("near-surface %.1fs"%(time.time()-t0))
    import pickle; pickle.dump(tg,open("tg.pkl","wb"))
    O.print_near_surface(ns)
