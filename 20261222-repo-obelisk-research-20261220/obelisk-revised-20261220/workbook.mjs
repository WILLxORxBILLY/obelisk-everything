import {Workbook,SpreadsheetFile,FileBlob} from '@oai/artifact-tool';
import fs from 'node:fs/promises';
const file='outputs/01a29494-d45e-7053-a0cb-3ad1f7afb0f4/Obelisk.xlsx';
const data=JSON.parse(await fs.readFile('tmp/book.json','utf8'));
if(process.argv.includes('verify')){
 const wb=await SpreadsheetFile.importXlsx(await FileBlob.load(file));
 for(const [n,heads,widths,rows] of data){
 const s=wb.worksheets.getItem(n);
 console.log(n,s.getRange('A2').values,s.getRange('A'+(rows.length+1)).values);
 }
 process.exit(0);
}
const w=Workbook.create({defaultFont:"Helvetica Neue"});
for(const [n,heads,widths,rows,h] of data){
 const s=w.worksheets.add(n);s.showGridLines=false;
 const range=s.getRangeByIndexes(0,0,1+rows.length,heads.length);
 const header=s.getRangeByIndexes(0,0,1,heads.length);
 header.values=[heads];
 for(let i=0;i<rows.length;i+=3000){
 const part=rows.slice(i,i+3000);
 s.getRangeByIndexes(1+i,0,part.length,heads.length).values=part;
 }
 const t=s.tables.add(range,true,n+'Data');t.style='TableStyleMedium2';t.showFilterButton=true;
 range.format.font={name:'Helvetica Neue',size:10,color:'#173449'};
 range.format.wrapText=true;range.format.verticalAlignment='center';
 range.format.rowHeightPx=h;
 widths.forEach((v,i)=>{s.getRangeByIndexes(0,i,1,1).format.columnWidthPx=v});
 header.format.fill='#123449';header.format.font={name:'Helvetica Neue',size:10,bold:true,color:'#FFFFFF'};
 header.format.rowHeightPx=39;
 s.freezePanes.freezeRows(1);
 if(n==='Ranking'||n==='Reasons'){
 s.getRangeByIndexes(1,0,rows.length,n==='Ranking'?2:1).format.font={name:'Helvetica Neue',size:11,bold:true,color:'#00675C'};
 }
 console.log(n,rows.length);
}
w.recalculate();
console.log((await w.inspect({kind:'table',range:'Ranking!A1:E3',include:'values,formulas',tableMaxRows:3,tableMaxCols:5,maxChars:500})).ndjson);
console.log((await w.inspect({kind:'match',searchTerm:'#REF!|#DIV/0!|#VALUE!|#NAME\\?|#N/A',options:{useRegex:true,maxResults:4},maxChars:500})).ndjson);
const f=await SpreadsheetFile.exportXlsx(w);await f.save(file);console.log('Saved');
for(const [n,heads] of data){
 const b=await w.render({sheetName:n,range:'A1:'+String.fromCharCode(64+Math.min(heads.length,6))+(n==='Findings'||n==='Archive'?3:4),scale:0.7,format:'png'});
 await fs.writeFile('tmp/'+n+'.png',new Uint8Array(await b.arrayBuffer()));
 console.log('rendered',n);
}
