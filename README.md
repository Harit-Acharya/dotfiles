# dotfiles

Curated shell, editor, and IDE settings from a local machine, sanitized for public storage.

Included:
- shell: `.zshrc`, `.zshenv`, `.zprofile`, `.bash_profile`, `.bash_profile_backend`, `.profile`, `.p10k.zsh`
- editor/tooling: `.gitconfig`, `.vimrc`, `.tool-versions`, `.yarnrc`
- VS Code: `.config/settings.json`
- JetBrains: reusable IntelliJ IDEA, IntelliJ IDEA Community, and DataGrip settings under `jetbrains/`

Excluded by design:
- tokens, API keys, passwords, Artifactory credentials, AWS credentials
- SSH configs, database configs, settings sync, plugin account state, recent projects, path macros, and window state

Use local overlay files for secrets and machine-specific overrides:
- `~/.zshrc.local`
- `~/.zshenv.local`
- `~/.bash_profile_backend.local`
