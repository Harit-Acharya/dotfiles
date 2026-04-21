. "$HOME/.cargo/env"

if [[ -d "$HOME/texlive/2026/bin/universal-darwin" ]]; then
	export PATH="$HOME/texlive/2026/bin/universal-darwin:$PATH"
fi

# >>> claude-code-config >>>
unset AWS_PROFILE 2>/dev/null
export CLAUDE_CODE_USE_BEDROCK=1
export AWS_REGION='us-east-1'
export ANTHROPIC_DEFAULT_SONNET_MODEL='global.anthropic.claude-sonnet-4-6'
export ANTHROPIC_DEFAULT_OPUS_MODEL='global.anthropic.claude-opus-4-7'
export ANTHROPIC_DEFAULT_HAIKU_MODEL='global.anthropic.claude-haiku-4-5-20251001-v1:0'
export ANTHROPIC_MODEL='opusplan'
export MAX_THINKING_TOKENS='63999'
export BASH_MAX_TIMEOUT_MS='600000'
# <<< claude-code-config <<<
export NODE_EXTRA_CA_CERTS="$HOME/.bedrock/corporate-ca-bundle.pem"

# Load machine-specific overrides and secrets.
[[ -f "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"
