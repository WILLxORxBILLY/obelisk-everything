// puts data.json into the page: node build_atlas.mjs
import fs from 'node:fs'; fs.writeFileSync('atlas.html',fs.readFileSync('atlas.src.html','utf8').replace('/*DATA*/',JSON.stringify(JSON.parse(fs.readFileSync('data.json','utf8')))));
