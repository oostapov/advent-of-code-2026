import fs from 'fs';

const data = fs.readFileSync('input.txt', 'utf-8');
const containers = data.split('\n').filter(line => line.trim() !== '').map(Number);

console.log('INSERT ALL');
containers.forEach(container => {
	console.log(`  INTO lost_containers VALUES (${container})`);
});
console.log('SELECT 1 FROM dual;');
