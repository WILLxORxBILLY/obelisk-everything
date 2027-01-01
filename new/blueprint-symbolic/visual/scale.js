// Run as (cat engine.js capacity.js scale.js) | node
console.log('paid_actors,positive_actors,grid,aggregate_cells,grouped_terms,count_bits,even,odd');
for(const n of [2,4,6,8,12,16,20,24,32,40,48,56,64,80,96]){
 const d=growth(n);
 console.log([n,d.m,d.grid,d.size,d.arithmetic,d.bit,...d.pair].join())
}
