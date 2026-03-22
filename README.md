# Generic Podman Devcontainer Template

## What this is
A reusable VS Code devcontainer template for:
- JavaScript / TypeScript
- Python
- AWS
- Terraform
- Codex in VS Code

## Assumptions
- Host OS: Linux
- Runtime: rootless Podman
- VS Code Dev Containers configured to use `podman`

## Setup
1. Copy this repo as the base for a new project.
2. Open the folder in VS Code.
3. Run: `Dev Containers: Rebuild and Reopen in Container`
4. Sign in to Codex in VS Code.
5. Start coding.

## Secure Profile
Use `.devcontainer/devcontainer.secure.json` when you want a more isolated AI workspace.

This profile changes the security model in a few important ways:
- Removes host networking.
- Uses a named volume for `/workspace` instead of bind-mounting the host checkout.
- Uses a separate named volume for `/home/vscode`.
- Runs with a read-only container root filesystem plus `tmpfs` scratch space.
- Keeps a smaller extension set by removing AWS and Terraform tooling from the secure profile.
- Skips Terraform installation entirely in the secure image build.
- Keeps host networking during the image build as a compatibility fallback for some rootless Podman hosts where isolated build networking fails.

### Important limitation
This is a hardened container profile, not perfect isolation from the host. If you want strong isolation from host secrets, run this devcontainer inside a dedicated VM and avoid mounting any host credentials, agent sockets, or cloud config directories into that VM.

On some Linux rootless Podman setups, isolated build networking depends on `slirp4netns` and `/dev/net/tun`. If that path is unavailable, the secure profile still uses host networking during the image build so `apt-get` can succeed. Runtime isolation is still improved because the running container does not use host networking.

### How to use the secure profile
1. In VS Code, run `Dev Containers: Open Folder in Container...` or `Dev Containers: Rebuild and Reopen in Container`.
2. Choose `.devcontainer/devcontainer.secure.json` when prompted for the configuration file.
3. Copy only the files you want the AI to see into the container workspace volume.

### Recommended operating model
- Keep the secure profile for AI-assisted coding only.
- Do cloud, infra, and deployment work in a separate container or VM.
- Do not mount `~/.aws`, `~/.ssh`, `~/.gitconfig`, Docker or Podman sockets, or other host credential material.
- Use dedicated low-privilege credentials if network access is required.
- Prefer a disposable repo snapshot over a live checkout if the project may contain secrets.

## Notes
- Repo config for Codex lives in `.codex/config.toml`
- Agent rules live in `AGENTS.md`
- This template intentionally mounts only the repo plus a container-only home volume
- Bracket pair colorization is built into VS Code
