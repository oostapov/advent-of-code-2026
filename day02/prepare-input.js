import fs from 'fs';

const data = fs.readFileSync('input.txt', 'utf-8');
const commands = data.trim().split('').filter(char => ['r', 'o', 'y', 'g', 'b', 'v'].includes(char));

console.log('INSERT INTO robot_commands (rc_command)');

commands.forEach((command, index) => {
	if (index > 0) {
		console.log('  UNION ALL');
	}
	console.log(`  SELECT '${command}' FROM dual`);
});
console.log(';');
console.log('COMMIT;');
