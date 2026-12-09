# G34 Piper

G34 Piper helps coding assistants work in your project and keeps owner approvals separate from routine commands.
This development preview supports project permission settings for Codex, Claude Code, and GitHub Copilot.

## Install on macOS

1. Install the command with Homebrew.

   ```sh
   brew install selcukyucel/g34-piper/g34-piper
   ```

2. Open Terminal in the project where you want to use Piper.

3. Initialize the assistants you use.

   ```sh
   g34 init . --adapters codex,copilot,claude
   ```

4. Enable first-use Mac dialogs in this project.

   ```sh
   g34 permissions set ask
   ```

The first eligible request shows **Allow once**, **Deny**, and **Always allow for this project**.
A saved Bash permission covers the exact command. Registered worktrees share the project's choices on this Mac.
Owner decisions still require their own approval. Your assistant can also show its own security prompts.

Use `g34 permissions status` to inspect saved choices. Use `g34 permissions reset` to forget them.
Select `standard` to restore the default behavior. Select `routine` to permit Piper's predefined routine actions.

## Other installations

The GitHub release includes a Python wheel for Python 3.11 and later.
Install the wheel in a virtual environment. The Mac dialog requires a signed-in macOS desktop.

[Download the release package and checksums](https://github.com/selcukyucel/homebrew-g34-piper/releases/tag/v0.1.0.dev3).

## Verify the installation

Run `g34 doctor` in an initialized project. Follow your assistant's normal procedure to trust the project and review its hooks.
The project dialog was tested with simulated button selections. Live interactive enforcement remains unverified.
