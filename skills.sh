#!/bin/bash

#plugins=(
#  serena
#  feature-dev
#  security-guidance
#  pr-review-toolkit
#  pyright-lsp
#  claude-md-management
#  hookify
#  claude-code-setup
#  gopls-lsp
#  lua-lsp
#  code-review
#  code-simplifier
#  typescript-lsp
#  playwright
#  commit-commands
#  superpowers
#  plugin-dev
#)

#for plugin in "${plugins[@]}"; do
#  claude plugin install "${plugin}@claude-plugins-official" --scope local
#done

skills=(
  "https://github.com/vercel-labs/skills find-skills"
  "https://github.com/vercel-labs/agent-skills vercel-react-best-practices"
  "https://github.com/vercel-labs/agent-skills web-design-guidelines"
  "https://github.com/vercel-labs/agent-skills vercel-composition-patterns"
  "https://github.com/vercel-labs/agent-browser agent-browser"
  "https://github.com/browser-use/browser-use browser-use"
  "https://github.com/refoundai/lenny-skills writing-prds"
)

for entry in "${skills[@]}"; do
  read -r repo skill <<< "$entry"
  npx skills add "$repo" --skill "$skill" --agent claude-code -y
done
