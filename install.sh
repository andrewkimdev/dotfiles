#!/bin/bash

# Dotfiles install script for GitHub Codespaces

if [ "$CODESPACES" = "true" ]; then
    # Use gh CLI for git credentials instead of the codespace-scoped GITHUB_TOKEN
    gh auth setup-git
    unset GITHUB_TOKEN
fi
