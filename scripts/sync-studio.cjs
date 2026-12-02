// Run with Node.js to refresh the studio's offline LaTeX copies.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const studio = path.join(root, 'resume_studio.html');
const html = fs.readFileSync(studio, 'utf8');
const eol = html.includes('\r\n') ? '\r\n' : '\n';
const normalized = html.replace(/\r\n/g, '\n');
const sources = Object.fromEntries(fs.readdirSync(path.join(root, 'resumes'))
    .filter(name => name.endsWith('.tex')).sort()
    .map(name => [name, fs.readFileSync(path.join(root, 'resumes', name), 'utf8').replace(/\r\n/g, '\n')]));
const select = normalized.match(/<select id="resumeSelect"[^>]*>([\s\S]*?)<\/select>/);
assert(select, 'Resume dropdown missing');
assert.deepEqual(Array.from(select[1].matchAll(/<option value="([^"]+)"/g), m => m[1]), Object.keys(sources));

const block = /(?<=        const RESUME_SOURCES = )[\s\S]+?(?=;\n\n        \/\/ Initialize editor on page load)/;
assert(block.test(normalized), 'Embedded source block missing');
const json = JSON.stringify(sources, null, 4).replace(/</g, '\\u003c');
const updated = normalized.replace(block, () => json.replace(/\n/g, '\n        '));
const script = updated.match(/<script>([\s\S]+)<\/script>/);
assert(script, 'Studio script missing');
assert.deepEqual(new Function('window', `${script[1]}\nreturn RESUME_SOURCES;`)({}), sources);
if (process.argv.includes('--check')) {
    assert.equal(normalized, updated, 'Run node scripts/sync-studio.cjs to refresh the studio');
} else {
    fs.writeFileSync(studio, updated.replace(/\n/g, eol), 'utf8');
}
console.log(`Studio sources verified: ${Object.keys(sources).length}`);
