# Dotfiles

These are my personal configuration files (dotfiles), symlinked with [GNU Stow](https://www.gnu.org/software/stow/).
In the `scripts` directory, you'll find installation scripts for setting up a new machine, including a bootstrap script for automated installation.

## Prerequisites

- **GNU Stow** (`stow`) — required to link the dotfiles
- **Homebrew** (`brew`) — required on macOS

## Installation

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/matthiasu/dotfiles/main/scripts/bootstrap.sh)"
```
