# devedge.zsh

A Zsh plugin for launching Microsoft Edge with profile and flavor selection on macOS with/without debugging enabled.

Vibe Port of [devedge.fish](https://github.com/scaryrawr/devedge.fish) for Zsh users.

## Reason

Makes it easier to launch edge for use with [chrome devtools mcp](https://github.com/ChromeDevTools/chrome-devtools-mcp/). You can launch an edge flavor with `--debug` to enable remote debugging that the mcp can connect to. Add the MCP server to your user mcp:

```jsonc
"chrome-devtools": {
  "command": "npx",
  "args": [
    "chrome-devtools-mcp@latest",
    // Make sure the port here matches what you specified, 9222 is default
    "--browser-url=http://127.0.0.1:9222"
  ]
}
```

I heavily recommend having multiple browsers installed (either multiple edge flavors, or edge + something else). Your default browser can be used for debugging, but it's a lot nicer to let the MCP server leverage a different browser (on macOS, you have to quit out of the browser to launch it in debug mode).

## Installation

### Using a Plugin Manager

#### [Oh My Zsh](https://ohmyz.sh/)

1. Clone this repository into `$ZSH_CUSTOM/plugins`:

   ```bash
   git clone https://github.com/scaryrawr/devedge.zsh.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/devedge
   ```

2. Add `devedge` to your plugins array in `~/.zshrc`:

   ```zsh
   plugins=(... devedge)
   ```

3. Restart your shell or run `source ~/.zshrc`

#### [antidote](https://getantidote.github.io/)

Add to your `.zsh_plugins.txt`:

```text
scaryrawr/devedge.zsh
```

Then run `antidote update` or restart your shell.

### Manual Installation

1. Clone this repository:

   ```bash
   git clone https://github.com/scaryrawr/devedge.zsh.git ~/.devedge.zsh
   ```

2. Add to your `~/.zshrc`:

   ```zsh
   source ~/.devedge.zsh/edge.plugin.zsh
   fpath=(~/.devedge.zsh/completions $fpath)
   autoload -Uz compinit && compinit
   ```

## Dependencies

This plugin requires the following tools to be installed:

| Dependency                | Purpose                               | Install                                                                                                                                  |
| ------------------------- | ------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| [jq](https://jqlang.org/) | JSON parsing for profile data         | `brew install jq`                                                                                                                        |
| Microsoft Edge            | The browser itself                    | [Download](https://www.microsoft.com/edge)                                                                                               |
| Microsoft Edge Insiders   | Insider builds for additional flavors | [Download](https://www.microsoft.com/en-us/edge/download/insider?cc=1&msockid=22c470265808696d344366595984681f&cs=309244556&form=MA13FJ) |

## Usage

### Basic Usage

```zsh
# Launch Microsoft Edge (stable)
edge

# Open a URL
edge https://github.com
```

### Selecting a Flavor

```zsh
# Launch Edge Canary
edge --flavor 'Microsoft Edge Canary'

# Launch Edge Stable
edge
```

### Selecting a Profile

```zsh
# Launch with a specific profile (by email)
edge --profile user@example.com

# Combine flavor and profile
edge --flavor 'Microsoft Edge Canary' --profile work@company.com
```

### Remote Debugging

```zsh
# Enable remote debugging on default port (9222)
edge --debug

# Enable remote debugging on a custom port
edge --debug 9229
```

### Combining Options

```zsh
edge --flavor 'Microsoft Edge Canary' --profile dev@example.com --debug
```

## Tab Completions

The plugin provides intelligent tab completions:

- `--flavor` — completes with installed Edge flavors
- `--profile` — completes with profile emails (filtered by selected flavor)
- `--debug` — enables remote debugging with optional port number

## Platform Support

Currently, this plugin only supports **macOS**.

## License

MIT
