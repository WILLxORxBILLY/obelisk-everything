#!/bin/sh
cd "$(dirname "$0")"
H=$1
T='"ts":[0.05,0.25,1,5,20]'
cat > chk_join3_jobs_$H.txt <<EOT
{"theta":1,"E0":5,"h":$H,$T}
{"theta":10,"E0":50,"h":$H,$T}
{"theta":1,"E0":0.5,"h":$H,$T}
{"theta":10,"E0":50,"always_on":true,"h":$H,$T}
{"theta":10,"E0":50,"pull":"across","h":$H,$T}
{"theta":1,"E0":5,"pull":"across","h":$H,$T}
{"theta":1,"E0":50,"pull":"across","h":$H,$T}
{"theta":1,"E0":50,"pull":"across","always_on":true,"h":$H,$T}
{"theta":10,"E0":50,"pull":"down","h":$H,$T}
{"theta":1,"E0":50,"pull":"down","h":$H,$T}
EOT
tr '\n' '\0' < chk_join3_jobs_$H.txt | xargs -0 -P 10 -I{} python3 chk_join3_model.py {} > chk_join3_out_$H.jsonl
