#!/bin/bash

podman run -it \
    -e GITHUB_TOKEN=$CLAUDE_GH_TOKEN \
    -e CLAUDE_CODE_USE_VERTEX \
    -e CLOUD_ML_REGION \
    -e ANTHROPIC_VERTEX_PROJECT_ID \
    -e ANTHROPIC_API_KEY \
    -v "$HOME/.config/gcloud:/home/node/.config/gcloud:ro" \
    -v "$(pwd):/workspace" \
    -v $HOME/.claude/projects:/home/node/.claude/projects \
    ghcr.io/paulrobinson/claude-code:latest \
    claude --dangerously-skip-permissions
