import inside, sys
for a in [('plan',1.0,0.1,5,0),('habit',1.0,0.1,5,0),('plan',1.0,0.1,0,0),('habit',1.0,0.1,0,0)]:
    inside.table(*a); sys.stdout.flush()
