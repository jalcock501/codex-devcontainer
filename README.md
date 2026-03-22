# Podman Devcontainer for VS Code and Codex

## About
This repo is a lightweight starting point for working in VS Code with a Podman-based devcontainer and Codex available inside the container.

It is aimed at people who want a practical, ready-to-open setup instead of assembling one from scratch. The container includes Python, Node.js, common CLI tools, sensible editor defaults, and a Codex config that works with an approval-based workflow.

The setup also leans a bit more conservative than a default devcontainer. It runs with a read-only root filesystem, drops Linux capabilities, uses `tmpfs` for temporary directories, and keeps the user home directory on a named volume. At the same time, it still bind-mounts the repo into `/workspace`, so it should be thought of as a safer development environment, not full isolation.

## Why Use It
Use this repo if you want:
- a clean VS Code + Podman devcontainer baseline
- Codex configured to work inside the container
- Python and Node.js tooling available out of the box
- a setup that is a little more locked down than the default devcontainer experience
- a simple foundation you can copy and adapt for your own projects

It is especially useful if you want one place to keep:
- the container build in [`.devcontainer/Dockerfile`](/workspace/.devcontainer/Dockerfile)
- runtime settings in [`.devcontainer/devcontainer.json`](/workspace/.devcontainer/devcontainer.json)
- Codex defaults in [`.codex/config.toml`](/workspace/.codex/config.toml)
- local agent rules in [`AGENT.md`](/workspace/AGENT.md)

## How To Use It
1. Open this folder in VS Code.
2. Make sure the Dev Containers extension is set up to use Podman on your machine.
3. Run `Dev Containers: Rebuild and Reopen in Container`.
4. Sign in to the OpenAI extension if needed.
5. Start working inside the container.

When the container is created, [`.devcontainer/post-create.sh`](/workspace/.devcontainer/post-create.sh) prepares the home and cache directories, marks `/workspace` as a safe Git directory, and turns off `npm fund` and `npm audit` prompts.

## What's Included
The current image installs:
- Python 3, `pip`, and `venv`
- Node.js and `npm`
- common tools such as `git`, `curl`, `wget`, `jq`, `ripgrep`, `less`, and `procps`
- build utilities such as `build-essential`, `unzip`, `gnupg`, and `software-properties-common`

The devcontainer also configures a small VS Code extension set for Python, formatting, linting, and the OpenAI extension.

## Notes
- Codex is currently configured for `gpt-5.4` with `approval_policy = "on-request"` and `sandbox_mode = "workspace-write"` in [`.codex/config.toml`](/workspace/.codex/config.toml)
- Terraform installation is currently disabled in the container build
- This repo currently has one devcontainer definition: [`.devcontainer/devcontainer.json`](/workspace/.devcontainer/devcontainer.json)
