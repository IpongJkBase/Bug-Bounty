// Local PoC template — run: npx tsx poc.ts
function check(input: string): boolean { return input === 'expected'; }
console.log('vulnerable case:', check('attacker-input'));
console.log('control case:', check('expected'));
