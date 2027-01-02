@@ -119,3 +119,6 @@
     assert abs(Fhat-truth)<.04
-    sim.append({"mask":g.tolist(),"mean":mean,"excess_variance":Fhat,"expected_excess":truth})
+    empty=float(np.mean(C==0)); logempty=float(np.log(empty)); true_logempty=-2*lam*.5+truth/2
+    assert abs(logempty-true_logempty)<.03
+    sim.append({"mask":g.tolist(),"mean":mean,"excess_variance":Fhat,"expected_excess":truth,
+                "empty_frequency":empty,"log_empty_frequency":logempty,"expected_log_empty":true_logempty})
 out={"status":"PASS","exact_models":checks,"binary_mask_reconstruction_and_optimal_design_ranks":checks,"exact_generating_function_checks":pgf,
@@ -124,3 +127,5 @@
        "observed_contrast":sim[0]["excess_variance"]-sim[1]["excess_variance"],
-       "expected_contrast":lam*theta/4}}
+       "expected_contrast":lam*theta/4,
+       "binary_log_probability_contrast":sim[0]["log_empty_frequency"]-sim[1]["log_empty_frequency"],
+       "expected_binary_log_probability_contrast":lam*theta/8}}
 Path(__file__).with_name("acquisition-results.json").write_text(json.dumps(out,indent=2)+"\n")
