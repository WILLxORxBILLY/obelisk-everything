from runs import *
print('K3: other pairs exist, role rule "target keeps", and the part "is" of {is, isnt, -isnt} never moves:')
H = run(quat, [(1,0,0),(0,1,0),(0,1,1)], 3); print('  totals of the three parts per round:', [[net(h, lambda t: troot(t) == p) for h in H] for p in range(3)])
H = run(real, [(1,0,0),(0,1,0),(0,1,1)], 3); print('  real signs, part "is":', [net(h, lambda t: troot(t) == 0) for h in H])
print('K4: same present meanings and signs, two histories: {is,isnt} after one round vs a start of four:', sorted(run(quat, [(1,0,0),(0,1,0)], 1)[1].values()) == sorted([(1,0,0),(0,1,0),(1,1,0),(1,1,1)]))
print('Speed with share g to the target and h to the actor: first news of part is = (g-h) x full target news, 60 random starts')
ok = 0
for _ in range(60):
    st = starts(2, 3); H = run(quat, st, 2); g, h = 0.7, 0.1
    sh = lambda t, p: (1.0 if t == p else 0.0) if isinstance(t, int) else h*sh(t[0], p) + g*sh(t[1], p)
    full = [net(X, lambda t: troot(t) == 0) for X in H[:2]]; part = [net(X, lambda t: sh(t, 0)) for X in H[:2]]
    a = sub(part[1], part[0]); b = sub(full[1], full[0]); ok += all(abs(a.get(k, 0) - (g-h)*b.get(k, 0)) < 1e-9 for k in set(a) | set(b))
print('  ', ok, 'of 60')
