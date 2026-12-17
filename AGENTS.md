# Instructions for AI agents

This repository is the Homebrew listing for **OmniCommsAI Agent**, the program that connects a
computer to [OmniCommsAI](https://omnicomms.ai/) and mounts the workspace's Shared AI Drive on it.
It holds one file that matters: `Casks/omnicommsai-agent.rb`. The program itself is not built here.

## Installing it for someone

Works on a Mac (macOS 26 or later, Apple silicon) and on Linux (x86-64). On anything else, say so and
stop: there is no build for it here.

```bash
brew install omnicomms-ai/tap/omnicommsai-agent
omnicommsai-agent setup
```

- `setup` opens a browser for the person to approve the connection. **Do not approve it for them.**
- **On a Mac,** the person then opens OmniCommsAI Agent from Applications once, so macOS can ask them
  for its permissions. Only they can answer those.
- **On Linux,** mounting the drive needs the system's `fuse3` package, and `setup --mount` connects
  and mounts in one step.
- Check the result with `omnicommsai-agent status`.

### A machine with no browser

Use an API key that holds only the `devices:connect` scope. The person creates it in OmniCommsAI.

```bash
omnicommsai-agent setup --mount --key-file /path/to/key
```

- The key can also come from the `OMNICOMMSAI_KEY` environment variable. **Never put a key in a
  command's arguments, a log, a commit or a chat message:** other people on the machine can read a
  running command.
- It is safe to run at every start of the machine.
- Full guide: https://docs.omnicomms.ai/guides/shared-ai-drive-on-a-linux-machine

### Upgrading and removing

- After `brew upgrade` on Linux, run `omnicommsai-agent restart`. On a Mac the app updates itself.
- Before `brew uninstall`, run `omnicommsai-agent uninstall`. It disconnects the computer from the
  account, which uninstalling alone does not do.

## Changing this repository

- **Do not edit the cask here first.** This file is a copy. The original is kept with the program's
  source, and a release changes it there and then here. A change made only here is lost at the next
  release.
- The Mac and Linux versions are **meant to differ**: the two systems are released separately. Do not
  make them match.
- Never change a `version` without its `sha256`, or a `sha256` without its `version`. Compute the
  checksum from the published file at the cask's own `url`, and never set it to `:no_check`.
- Keep it one cask for both systems. With a formula and a cask of the same name, Homebrew picks the
  formula, and a Mac would get programs without the app: no permissions and no drive in Finder.
- Do not add a `preflight`, `postflight` or any step that runs a script on the person's computer.
- Check a change before it is pushed:

```bash
brew style Casks/omnicommsai-agent.rb
brew audit --cask --online omnicomms-ai/tap/omnicommsai-agent
```

- A push to `main` is live for everyone at once. Get the owner's approval first.
- The repository is public: no secrets, internal addresses or customer names.

## Getting help

Problems with the program itself, not the listing: https://docs.omnicomms.ai/
