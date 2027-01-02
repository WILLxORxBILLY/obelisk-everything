// tracker #41: counts what checkLinks examined for real (links, fragment links, anchors from github-slugger 2.0.0)
// over the CLI's checked documents of <root>, using the real renderDocument. Read-only.
// Usage: node link_stats.mjs <root>
import {readFileSync} from 'node:fs';
import {resolve, join} from 'node:path';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
const [root] = process.argv.slice(2);
const {renderDocument} = await import(pathToFileURL(join(root, '.github/scripts/check_research.mjs')).href);
const scope = JSON.parse(readFileSync(join(root, '.github/scripts/program_scope.json'), 'utf8'));
const names = execFileSync('git', ['ls-files', '-z'], {cwd: root, encoding: 'utf8'}).split('\0').filter((n) => n.endsWith('.md')
  && (scope.included.some((p) => n.startsWith(p)) || !scope.excluded.some((p) => n === p || n.startsWith(p))));
let links = 0, web = 0, local = 0, fragments = 0, sameDoc = 0, anchors = 0, headingAnchors = 0;
for (const n of names) {
  const r = renderDocument(readFileSync(resolve(root, n), 'utf8'));
  anchors += r.anchors.length; headingAnchors += r.tokens.filter((t) => t.type === 'heading_open').length;
  for (const l of r.links) { links++; if (/^(https?:|mailto:)/i.test(l)) { web++; continue; } local++;
    if (l.includes('#')) { fragments++; if (l.startsWith('#')) sameDoc++; } }
}
console.log(JSON.stringify({documents: names.length, links, webOrMailLinksSkipped: web, localLinksChecked: local,
  localLinksWithFragment: fragments, sameDocumentFragments: sameDoc, anchors, headingAnchorsFromGithubSlugger: headingAnchors}));
