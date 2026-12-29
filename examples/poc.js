// Local PoC template — run: node poc.js
function check(input){ return input === 'expected'; }
console.log('vulnerable case:', check('attacker-input'));
console.log('control case:', check('expected'));
