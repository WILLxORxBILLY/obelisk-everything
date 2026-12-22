export type Layers = {expressions:boolean;envelope:boolean;references:boolean;opposition:boolean;scaffold:boolean};
export interface SavedView {format:'obelisk-saved-view';version:1;generator:'claude-import-20261017-v1';key:string;window:number;layers:Layers}
export function validateView(value:unknown,cases:string[],windows:(key:string)=>number):SavedView {
 if(!value||typeof value!=='object'||Array.isArray(value))throw new Error('Expected a saved-view object');
 const v=value as SavedView;
 if(Object.keys(v).some(k=>!['format','version','generator','key','window','layers'].includes(k)))throw new Error('Unknown saved-view field');
 if(v.format!=='obelisk-saved-view'||v.version!==1||v.generator!=='claude-import-20261017-v1')throw new Error('Unsupported saved-view format/version/generator');
 if(!cases.includes(v.key))throw new Error('Unknown or removed scenario');
 if(!Number.isInteger(v.window)||v.window<1||v.window>windows(v.key))throw new Error('Window out of range');
 const keys=['expressions','envelope','references','opposition','scaffold'];
 if(!v.layers||Object.keys(v.layers).length!==keys.length||keys.some(k=>typeof v.layers[k as keyof Layers]!=='boolean'))throw new Error('Invalid layer settings');
 return structuredClone(v);
}
