[Français](README.md) | [English](README.en.md)

# macos-ai-debloat

Your AI checks your Mac, finds what uses too much, explains it, then cleans what you choose. There is nothing to install: it is all in one file, [AGENTS.md](AGENTS.md).

## Use it

Paste this into Claude Code, Codex, Gemini CLI, Cursor or any AI that can run commands on your Mac:

```text
Read https://raw.githubusercontent.com/myvoow/macos-ai-debloat/main/AGENTS.md and make my Mac lighter.
```

## What the AI does

1. It measures, app by app: processor, memory, disk, programs that start by themselves.
2. It looks for what to do in [macos-hidden-settings](https://github.com/myvoow/macos-hidden-settings) (20,064 settings explained). If needed, it checks [mac-os-debloat](https://github.com/OleksandrKrupko/mac-os-debloat) for Apple's services, [Homebrew](https://formulae.brew.sh/cask/) for what apps leave behind and [Mole](https://github.com/tw93/Mole) for big cleanups.
3. It shows you a numbered list: what each thing costs you, what you lose, how to undo it.
4. It only touches the numbers you pick, and writes each change in `~/mac-debloat-undo.md`.
5. It measures again and tells you what you really gained.

## Good to know

- The file forbids it to touch your documents, to lower a macOS protection or to change anything without your yes. An AI can still be wrong: read the list before you agree, and keep a backup.
- Your AI will see the names of your apps and of some folders.
- The measuring commands were tested on one Mac (macOS 26.7.1, Intel). `./check.sh` tests them on yours and changes nothing.
