# Flutter Project Template

A ready-to-go Flutter project template with pre-commit hooks, CI/CD workflows, linting, and best practices baked in.

## What's Included

- **Monorepo structure** with Dart workspaces (`apps/myapp/`)
- **Pre-commit hooks** — format, analyze, test on every commit
- **GitHub Actions** — CI (test) and CD (deploy to GitHub Pages)
- **Dependabot** — automated dependency updates for Pub and GitHub Actions
- **Very Good Analysis** — strict Dart linting out of the box
- **VS Code settings** — format-on-save, 80-char line length
- **Makefile** — common commands: `make run`, `make test`, `make format`, etc.
- **AGENTS.md** — rules for AI coding agents
- **TESTING_STRATEGY.md** — documented testing approach

## Quick Start

1. **Clone and rename:**
   ```bash
   git clone <this-repo> my_project
   cd my_project
   ```

2. **Find and replace** `myapp` with your app name:
   ```bash
   # macOS/Linux
   grep -rl 'myapp' . --include='*.yaml' --include='*.md' --include='Makefile' --include='*.code-workspace' | xargs sed -i '' 's/myapp/your_app_name/g'
   ```

3. **Create the Flutter app:**
   ```bash
   cd apps
   flutter create myapp   # or your_app_name
   cd ..
   ```

4. **Install dependencies:**
   ```bash
   flutter pub get
   ```

5. **Set up pre-commit:**
   ```bash
   pip install pre-commit   # or brew install pre-commit
   pre-commit install
   ```

6. **Run checks:**
   ```bash
   make all
   ```

## Project Structure

```
.
├── .github/
│   ├── dependabot.yml          # Automated dependency updates
│   └── workflows/
│       ├── test.yml            # CI: format, analyze, test
│       └── deploy.yml          # CD: build & deploy to GitHub Pages
├── .pre-commit-config.yaml     # Pre-commit hook configuration
├── .vscode/
│   └── settings.json           # VS Code editor settings
├── apps/
│   └── myapp/                  # Your Flutter application
│       ├── lib/
│       ├── test/
│       ├── integration_test/
│       └── pubspec.yaml
├── AGENTS.md                   # AI agent rules
├── Makefile                    # Build/test/run commands
├── analysis_options.yaml       # Dart linting rules
├── pubspec.yaml                # Workspace root pubspec
└── myapp.code-workspace        # VS Code workspace file
```

## Makefile Targets

| Target       | Description                          |
|-------------|--------------------------------------|
| `make all`  | Run format + analyze + test          |
| `make run`  | Run the app (default: Chrome)        |
| `make format` | Format all Dart code               |
| `make analyze` | Run static analysis               |
| `make test` | Run all tests                        |
| `make fix`  | Apply auto-fixes                     |
| `make clean` | Delete build artifacts              |

Use `DEVICE=macos` (or `ios`, `android`) to change the run target:
```bash
make run DEVICE=macos
```

## License

BSD 2-Clause License. See [LICENSE](LICENSE) for details.
