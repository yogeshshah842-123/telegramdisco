// Deletes old-version .exe/.blockmap files from dist\ — only the current version from package.json stays.
// Runs by itself before each "npm run dist" and also afterwards (to clean what was in use).
const fs = require('fs');
const path = require('path');
const { version } = require('../package.json');
const dist = path.join(__dirname, '..', 'dist');
if (!fs.existsSync(dist)) process.exit(0);
for (const f of fs.readdirSync(dist)) {
  const m = /^PahladTech-TeleDisco-(\d+\.\d+\.\d+)-/.exec(f);
  if (!m || m[1] === version) continue;
  try { fs.rmSync(path.join(dist, f), { force: true }); console.log('deleted:', f); }
  catch (e) { console.log('in use (close the app and run again):', f); }
}
