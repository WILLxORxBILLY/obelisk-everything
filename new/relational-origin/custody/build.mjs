import fs from 'node:fs'
import {createRequire} from 'node:module'
import {resolve} from 'node:path'
const modules=resolve(process.env.CU_LIB||'node_modules')
const {buildSync}=createRequire(import.meta.url)(modules+'/esbuild')
const get=p=>fs.readFileSync(p,'utf8')
const css=get('design.css').replace(/%FONT(\d)%/g,(_,n)=>'data:font/woff2;base64,'+fs.readFileSync(modules+'/'+['@fontsource-variable/manrope/files/manrope-latin-wght-normal.woff2','@fontsource/ibm-plex-mono/files/ibm-plex-mono-latin-500-normal.woff2'][n]).toString('base64'))
const js=buildSync({entryPoints:['lab.js'],nodePaths:[modules],bundle:true,write:false,minify:true,format:'iife',target:'es2022',legalComments:'inline'}).outputFiles[0].text
const licenses=['three','@fontsource-variable/manrope','@fontsource/ibm-plex-mono'].map(d=>d+'\n'+get(modules+'/'+d+'/LICENSE')).join('\n')
const html=get('shell.in').replace('/*css*/',()=>css).replace('/*js*/',()=>js.replaceAll('</script','<\\/script')).replace('%LICENSE%',()=>licenses).replace(/[ \t]+$/gm,'')
let path='../custody.html'
if(process.argv.includes('--write'))fs.writeFileSync(path,html)
if(html!==get(path))throw Error('different bundle')
console.log('Standalone HTML matched, embedded fonts and renderer')
