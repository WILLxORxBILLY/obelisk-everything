#!/bin/bash
# run each .obl file and print: name, judgments, satisfied, any unsatisfied
L=/tmp/claude-0/s/918595366302/scratchpad/oblbuild/rust/target/release/obelisk-lang
for f in "$@"; do $L run "$f" > "${f%.obl}.json" 2> "${f%.obl}.err"; if [ -s "${f%.obl}.err" ]; then echo "$f ERR $(head -c 400 ${f%.obl}.err)"; else jq -c --arg f "$f" '{file:$f, all:.all_satisfied, keys:(keys|join(","))}' "${f%.obl}.json"; fi; done
