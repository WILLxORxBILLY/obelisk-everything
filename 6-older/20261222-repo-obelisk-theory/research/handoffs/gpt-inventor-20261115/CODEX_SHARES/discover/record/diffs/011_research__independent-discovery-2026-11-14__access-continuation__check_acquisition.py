@@ -36,3 +36,21 @@
     assert mv(K,t)==m and quad(K,t)==lam
+    void=lambda g: -2*dot(m,g)+quad(K,g)
+    singles=[]
+    for i in range(n):
+      g=[F(int(j==i)) for j in range(n)]
+      vi=void(g); wi=void([x/2 for x in g]); singles.append(vi)
+      assert (vi-4*wi)/2==m[i]
+      assert 2*(vi-2*wi)==K[i][i]
+      if not loops: assert -vi/2==m[i]
+    for i,j in combinations(range(n),2):
+      g=[int(k==i or k==j) for k in range(n)]
+      assert (void(g)-singles[i]-singles[j])/2==K[i][j]
+    masks=[]
     for i in range(n):
+      g=[F(int(k==i)) for k in range(n)];masks.append(g)
+      if loops:masks.append([x/2 for x in g])
+    for i,j in combinations(range(n),2):masks.append([F(int(k==i or k==j)) for k in range(n)])
+    design=[[-2*x for x in g]+[g[i]*g[j]*(1 if i==j else 2) for i,j in E] for g in masks]
+    assert rank(design)==len(masks)==n+len(E)
+    for i in range(n):
       g=[int(j==i) for j in range(n)]
@@ -44,3 +62,3 @@
     for trial in range(12):
-      g=[F(int(x),10) for x in rng.integers(0,11,n)]; z=F(2,3)
+      g=[F(int(x),10) for x in rng.integers(0,11,n)]; z=F(0) if trial%2 else F(2,3)
       lhs=lam*sum(w*((1+eta[i]*g[i]*(z-1))*(1+eta[j]*g[j]*(z-1))-1)
@@ -102,3 +120,3 @@
     sim.append({"mask":g.tolist(),"mean":mean,"excess_variance":Fhat,"expected_excess":truth})
-out={"status":"PASS","exact_models":checks,"exact_generating_function_checks":pgf,
+out={"status":"PASS","exact_models":checks,"binary_mask_reconstruction_and_optimal_design_ranks":checks,"exact_generating_function_checks":pgf,
      "partial_control_ranks":partial,"singular_fiber_cases":5,
