# Git Flow Strategy

## Branches
- **main**: Production-ready code.
- **develop**: Integration branch for features.
- **feature/**: New features (e.g., `feature/home-screen`).
- **fix/**: Bug fixes.

## Workflow
1. Create a branch from `develop`: `git checkout -b feature/my-feature`
2. Commit changes.
3. Merge back to `develop` via PR.
