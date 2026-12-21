# claude-bypass-root

A wrapper script that allows [Claude Code](https://github.com/anthropics/claude-code) to run with bypassed permission prompts even when executed as the root user.

## ⚠️ Security Warning

**This tool bypasses important security checks in Claude Code.**

Claude Code normally prevents running with bypassed permissions as root to protect your system. This wrapper circumvents that restriction by setting the `IS_SANDBOX=1` environment variable.

**Only use this tool if you:**
- Understand the security implications
- Are working in a controlled environment (e.g., Docker containers, VMs, development servers)
- Trust the code you're working with
- Accept responsibility for any system modifications

## What It Does

Claude Code has a built-in safety feature that prevents `--dangerously-skip-permissions` from working when running as root. This wrapper bypasses that restriction by:

1. Setting the `IS_SANDBOX=1` environment variable
2. Passing all arguments through to the actual `claude` command

This makes Claude Code believe it's running in a sandboxed environment, allowing permission bypassing even as root.

## Installation

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/erogol/claude-bypass-root/main/install.sh | bash
```

### Manual Install

1. Clone this repository:
   ```bash
   git clone https://github.com/erogol/claude-bypass-root.git
   cd claude-bypass-root
   ```

2. Run the installation script:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. Ensure `~/.local/bin` is in your PATH (the installer will warn you if it's not):
   ```bash
   export PATH="$PATH:$HOME/.local/bin"
   ```

## Usage

Use `claude-bypass-root` exactly like you would use `claude`:

```bash
# Instead of:
claude "Fix the bug in app.js"

# Use:
claude-bypass-root "Fix the bug in app.js"
```

All Claude Code options and arguments work the same way:

```bash
claude-bypass-root --help
claude-bypass-root --version
claude-bypass-root "Your prompt here"
```

## Use Cases

This tool is particularly useful for:

- **Docker containers** running as root
- **CI/CD pipelines** that execute as root
- **Development VMs** where you're the only user
- **System administration tasks** on dedicated servers
- **Testing environments** that require root access

## How It Works

The wrapper is a simple bash script that:

```bash
#!/bin/bash
export IS_SANDBOX=1
exec claude "$@"
```

Claude Code checks the `IS_SANDBOX` environment variable to determine if it's running in a sandboxed environment. When set, it allows bypassed permissions even as root, assuming the sandbox provides isolation.

## Alternatives

If you don't want to bypass permissions, consider:

1. **Running as a non-root user** (recommended)
2. **Using Docker's user namespace remapping**
3. **Creating a dedicated non-root user for development**
4. **Using `sudo -u username claude` to run as another user**

## Uninstallation

```bash
rm ~/.local/bin/claude-bypass-root
# or
rm /usr/local/bin/claude-bypass-root
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

MITNC-1.0 (MIT + NO CLAUDE) - see [LICENSE](LICENSE) file for details.

## Disclaimer

This tool is provided as-is, without any warranties. The authors are not responsible for any damage or security issues that may arise from using this tool. Use at your own risk.

## Related Projects

- [Claude Code](https://github.com/anthropics/claude-code) - The official Anthropic CLI for Claude
- [Anthropic API Documentation](https://docs.anthropic.com/)
