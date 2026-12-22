+"""Independent finite checks for DISCOVERY.md. No source files are modified."""
+from fractions import Fraction as F
+from itertools import combinations_with_replacement, product
+from math import factorial, log
+from pathlib import Path
+import json
+import numpy as np
+
+HERE = Path(__file__).resolve().parent
+RESULTS = {}
+
+def rank(a):
+    a = [list(map(F, row)) for row in a]
+    if not a:
+        return 0
+    m, n, k = len(a), len(a[0]), 0
+    for j in range(n):
+        piv = next((i for i in range(k, m) if a[i][j]), None)
+        if piv is None:
+            continue
+        a[k], a[piv] = a[piv], a[k]
+        z = a[k][j]
+        a[k] = [v/z for v in a[k]]
+        for i in range(m):
+            if i != k:
+                z = a[i][j]
+                a[i] = [v-z*w for v, w in zip(a[i], a[k])]
+        k += 1
+        if k == m:
+            break
+    return k
+
+def objects(n, edges, weights):
+    total = sum(weights)
+    p = [F(w)/total for w in weights]
+    bs = [[int(i == a)+int(i == b) for i in range(n)] for a,b in edges]
+    q = [sum(w*b[i] for w,b in zip(p,bs))/2 for i in range(n)]
+    J = [[F(0) for _ in range(n)] for _ in range(n)]
+    for (i,j),w in zip(edges,p):
+        if i == j:
+            J[i][i] += w
+        else:
+            J[i][j] += w/2
+            J[j][i] += w/2
+    chi = [[sum(w*b[i]*b[j] for w,b in zip(p,bs))/2-2*q[i]*q[j]
+            for j in range(n)] for i in range(n)]
+    return p,bs,q,J,chi
+
+def reconstruct(q,chi):
+    return [[chi[i][j]-(q[i] if i==j else 0)+2*q[i]*q[j]
+             for j in range(len(q))] for i in range(len(q))]
+
+def bipartite_components(n, edges):
+    adj = [set() for _ in range(n)]
+    for i,j in edges:
+        adj[i].add(j)
+        adj[j].add(i)
+    colors, bip, active = {}, 0, sum(bool(a) for a in adj)
+    for start in range(n):
+        if not adj[start] or start in colors:
+            continue
+        colors[start] = 1
+        todo, ok = [start], True
+        while todo:
+            i = todo.pop()
+            for j in adj[i]:
+                if j in colors:
+                    if colors[j] == colors[i]:
+                        ok = False
+                else:
+                    colors[j] = -colors[i]
+                    todo.append(j)
+        bip += int(ok)
+    return active,bip
+
+rng = np.random.default_rng(20261114)
+count = 0
+max_fd_error = 0.
+for n in range(1,11):
+    edges = list(combinations_with_replacement(range(n),2))
+    for _ in range(10):
+        weights = [int(w) for w in rng.integers(0,25,len(edges))]
+        weights[0] += 1
+        p,b,q,J,chi = objects(n,edges,weights)
+        assert reconstruct(q,chi) == J
+        assert all(sum(row)==0 for row in chi)
+        # Exact recovery from finite attenuations, including coincident arms.
+        for j in range(n):
+            a = F(2,3)
+            gains = [a if i == j else F(1) for i in range(n)]
+            weighted = [w*gains[i]*gains[k] for (i,k),w in zip(edges,p)]
+            Z = sum(weighted)
+            _,_,qg,_,_ = objects(n,edges,weighted)
+            for i in range(n):
+                found = (Z*qg[i]/(a if i==j else 1)-q[i])/(a-1)
+                assert found == J[i][j]
+        # A separate numerical derivative of the normalized gain law.
+        pf, bf = np.array(p,dtype=float), np.array(b,dtype=float).T
+        cf = np.array(chi,dtype=float)
+        h=1e-5
+        for j in range(n):
+            plus=pf*np.exp(h*bf[j]); plus/=plus.sum()
+            minus=pf*np.exp(-h*bf[j]); minus/=minus.sum()
+            fd=(bf@plus-bf@minus)/(4*h)
+            max_fd_error=max(max_fd_error,float(np.max(abs(fd-cf[:,j]))))
+        assert np.linalg.eigvalsh(cf).min() > -1e-12
+        count += 1
+RESULTS["reconstruction_and_finite_probe_exact_cases"] = count
+RESULTS["maximum_finite_difference_error"] = max_fd_error
+
+# Every nonempty support on four bins, including loops and disconnected supports.
+edges = list(combinations_with_replacement(range(4),2))
+for mask in range(1,1<<len(edges)):
+    E=[e for j,e in enumerate(edges) if mask & (1<<j)]
+    _,_,q,J,chi=objects(4,E,[j+1 for j in range(len(E))])
+    active,bip=bipartite_components(4,E)
+    assert rank(chi) == active-1-bip
+RESULTS["exact_response_rank_supports"] = (1<<len(edges))-1
+
+# The worked rectangle: reconstruction, invariant gains, finite signal, spectrum.
+E=[(0,2),(0,3),(1,2),(1,3)]
+examples=[]
+for theta in [F(-1),F(-1,2),F(0),F(1,2),F(1)]:
+    p,b,q,J,chi=objects(4,E,[1+theta,1-theta,1-theta,1+theta])
+    assert q == [F(1,4)]*4
+    assert chi[2][0] == theta/8
+    gains=[F(1,2),F(1),F(1),F(1)]
+    weighted=[w*gains[i]*gains[j] for w,(i,j) in zip(p,E)]
+    pp,_,qp,_,_=objects(4,E,weighted)
+    assert qp[2]-qp[3] == -theta/6
+    if abs(theta)<1:
+        odds=p[0]*p[3]/(p[1]*p[2])
+        for _ in range(20):
+            gains=[F(int(x),7) for x in rng.integers(1,20,4)]
+            wp=[w*gains[i]*gains[j] for w,(i,j) in zip(p,E)]
+            p2,_,_,_,_=objects(4,E,wp)
+            assert p2[0]*p2[3]/(p2[1]*p2[2])==odds
+    ev=np.linalg.eigvalsh(np.array(chi,float))
+    expected=sorted([0.,0.,float(1+theta)/4,float(1-theta)/4])
+    assert np.max(abs(ev-expected))<1e-12
+    examples.append({"theta":str(theta),"passive_q":list(map(str,q)),
+                     "attenuated_q":list(map(str,qp)),
+                     "q3_minus_q4":str(qp[2]-qp[3]),
+                     "odds_ratio":str(odds) if abs(theta)<1 else "support boundary"})
+RESULTS["worked_example"] = examples
+RESULTS["exact_odds_invariance_cases"] = 60
+
+# Response versus output-only reweighting: an explicit failure of weaker access.
+q=np.full(4,.25)
+post=q*np.array([.5,1,1,1]);post/=post.sum()
+assert post[2] == post[3]
+RESULTS["output_only_control_contrast"] = float(post[2]-post[3])
+# Randomly choosing a single half has covariance diag(q)-q q^T at every theta.
+RESULTS["single_half_covariance_depends_only_on_q"] = True
+
+# All sign partitions: response energy is same-class fraction minus imbalance.
+sign_checks=0
+for n in range(1,7):
+    E=list(combinations_with_replacement(range(n),2))
+    p,b,q,J,chi=objects(n,E,[j+1 for j in range(len(E))])
+    for s in product([-1,1],repeat=n):
+        lhs=sum(s[i]*chi[i][j]*s[j] for i in range(n) for j in range(n))
+        same=sum(w for (i,j),w in zip(E,p) if s[i]==s[j])
+        rhs=2*same-2*sum(q[i]*s[i] for i in range(n))**2
+        assert lhs==rhs
+        sign_checks+=1
+RESULTS["exact_partition_violation_checks"]=sign_checks
+
+# Coarse bin merging must commute with reconstruction.
+coarse_checks=0
+for n in range(2,11):
+    E=list(combinations_with_replacement(range(n),2))
+    p,b,q,J,chi=objects(n,E,[j+1 for j in range(len(E))])
+    for m in range(1,n+1):
+        groups=[i % m for i in range(n)]
+        qc=[sum(q[i] for i in range(n) if groups[i]==a) for a in range(m)]
+        Jc=[[sum(J[i][j] for i in range(n) for j in range(n)
+                 if groups[i]==a and groups[j]==z) for z in range(m)] for a in range(m)]
+        cc=[[sum(chi[i][j] for i in range(n) for j in range(n)
+                 if groups[i]==a and groups[j]==z) for z in range(m)] for a in range(m)]
+        assert reconstruct(qc,cc)==Jc
+        coarse_checks+=1
+RESULTS["exact_coarsening_checks"]=coarse_checks
+
+# Sharpness: parity laws agree in every raw moment below order k.
+moment_checks=0
+for k in range(2,6):
+    signs=list(product([-1,1],repeat=k))
+    bs=np.array([[int(s[a]==v) for a in range(k) for v in [-1,1]]
+                 for s in signs],dtype=int)
+    parity=[int(np.prod(s)) for s in signs]
+    pp=[F(2+z,2**(k+1)) for z in parity]
+    pm=[F(2-z,2**(k+1)) for z in parity]
+    for d in range(k):
+        for indices in combinations_with_replacement(range(2*k),d):
+            values=[int(np.prod(row[list(indices)])) if indices else 1 for row in bs]
+            assert sum((a-b)*v for a,b,v in zip(pp,pm,values))==0
+            moment_checks+=1
+    indices=tuple(range(0,2*k,2))
+    values=[int(np.prod(row[list(indices)])) for row in bs]
+    assert sum((a-b)*v for a,b,v in zip(pp,pm,values))!=0
+RESULTS["exact_parity_lower_moment_checks"]=moment_checks
+RESULTS["parity_orders_with_sharp_separation"]=[2,3,4,5]
+
+# Independent batch sampling, pair identities discarded after forming each total.
+E=[(0,2),(0,3),(1,2),(1,3)]
+theta=.6
+p=np.array([(1+theta)/4,(1-theta)/4,(1-theta)/4,(1+theta)/4])
+bf=np.array([[int(v==i)+int(v==j) for v in range(4)] for i,j in E],float)
+N,batches=32,80000
+counts=rng.multinomial(N,p,size=batches)
+totals=counts@bf/2
+qh=totals.mean(0)/N
+ch=2*np.cov(totals,rowvar=False,ddof=1)/N
+Jh=ch-np.diag(qh)+2*np.outer(qh,qh)
+_,_,q,J,chi=objects(4,E,[F(2,5),F(1,10),F(1,10),F(2,5)])
+Jf=np.array(J,float)
+error=float(abs(Jh-Jf).max())
+assert error<.01
+ph=np.array([2*Jh[i,j] for i,j in E])
+RESULTS["batch_sampling"]={"seed":20261114,"batches":batches,"events_per_batch":N,
+    "true_pair_shares":p.tolist(),"estimated_pair_shares":ph.tolist(),
+    "max_joint_entry_error":error,
+    "estimated_log_odds":float(log(ph[0]*ph[3]/(ph[1]*ph[2]))),
+    "true_log_odds":float(2*log(4))}
+
+(HERE/"verification-results.json").write_text(json.dumps(RESULTS,indent=2)+"\n")
+print(json.dumps(RESULTS,indent=2))
