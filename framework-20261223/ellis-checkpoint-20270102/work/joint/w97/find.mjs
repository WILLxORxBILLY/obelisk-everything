import { net, answer, made, mutual, keep } from './keep.mjs';
const par = x => { let c = 0; while (x) { c ^= 1; x &= x - 1 } return c }, A = net(6, [[0, 1], [1, 2], [2, 3], [3, 4], [2, 5]]), M = made(A), B = (u, v) => par(u & answer(A, v));
const five = [1, 2, 43, 51, 59], h = 1 ^ 2, r = 43 ^ 51, J = 32; console.log('h', h, M.includes(h), 'r', r, M.includes(r), 'h r', B(h, r), 'five ok', five.every((u, i) => five.every((v, j) => i === j || B(u, v))));
console.log('other to h, r and J:', M.filter(c => B(c, h) && B(c, r) && B(c, J)).join(' '), '| beside J, silent to h and r:', M.filter(c => c !== J && !B(c, J) && !B(c, h) && !B(c, r) && c !== h && c !== r).join(' '));
