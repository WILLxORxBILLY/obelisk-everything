import sys, multiprocessing as mp, json
sys.path.insert(0, '/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/tools')
import failures2, rung1_final as R

def probe(_):
    import rung1_final as R2, failures2 as F
    out = {}
    out['start_method'] = mp.get_start_method()
    out['own_payoff_is_payoff2'] = R2.own_payoff is F.payoff2
    out['name'] = R2.own_payoff.__name__
    cfg = dict(R2.DEFAULT)
    res = {}
    for fam in ('habit','plan'):
        a = R2.Agent('coord', 6, lam=0.8, private=0); a.mode = fam; a.pbar = 0.5
        res[fam] = dict(pay_00=R2.own_payoff(a,0,0), pay_11=R2.own_payoff(a,1,1), pay_22=R2.own_payoff(a,2,2), pay_01=R2.own_payoff(a,0,1),
                        reward_11=R2.reward(a,1,1,a,cfg,None), reward_01=R2.reward(a,0,1,a,cfg,None))
        # plan policy with memory all-Y vs half
        if fam=='plan':
            res['plan_policy_mem_uniform'] = R2.policy(a,[1/3,1/3,1/3],cfg)
    out['vals'] = res
    return out

if __name__ == '__main__':
    with mp.Pool(2) as p:
        print(json.dumps(p.map(probe,[0,1])[0], indent=1))
    # repeatability vs stored runs
    runs = json.load(open('/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/raw/failures2/runs.json'))
    idx = {(r['fam'],r['lam'],r['g'],r['m'],r['seed']):r for r in runs}
    keys = [('habit',0.8,0.5,3,7),('plan',1.0,0.0,5,3),('plan',0.65,0.5,0,11),('habit',1.0,0.5,4,2),('plan',0.8,0.0,8,15)]
    with mp.Pool(5) as p:
        new = p.map(failures2.one, keys)
    for k,n in zip(keys,new):
        o = idx[k]
        print(k, 'identical' if (n['ch']==o['ch'] and n['rec']==o['rec'] and n['X']==o['X']) else 'DIFFERENT')
