# tracker #87 review probe: does the run's script (blob 328af714) reproduce calib87.json (made by blob d8019f47) on ca87 stands?
import sys, json, os
sys.dont_write_bytecode = True
ROOTM, REAL, n, step = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
sys.path.insert(0, os.path.join(ROOTM, 'records', 'runs', '20261028-counted-calendars'))
import counted87 as C
C.T._init(os.path.join(REAL, 'records/runs/20261027-ident-test-v5/work/sector_cache.json'))
cal = json.load(open(os.path.join(REAL, 'records/runs/20261028-counted-calendars/calib87.json')))
bad = 0; checked = 0
for j in range(n):
    i = 610000 + step * j
    _, res = C.cal_job87(('ca87', i))
    ref = cal['stands'][str(i)]
    for c in C.CALS:
        for x in ('tent', 'sector', 'sweep'):
            got = res[c][x]; r = ref[c][x]
            checked += 1
            if [got['pass'], got['db'], got['dc'], got['nw']] != [r['pass'], r['db'], r['dc'], r['nw']]:
                bad += 1
                if bad < 10: print('DIFF', i, c, x, got, r)
print(f"tracker #87 review: cal_job87 (run blob {C.P.blob_id(C.__file__)}) on {n} ca87 stands (610000 + {step} j): "
      f"{checked} (stand, calendar, drawing) cells, {bad} differ from calib87.json")
