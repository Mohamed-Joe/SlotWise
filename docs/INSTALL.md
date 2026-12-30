# Installation

These steps follow each tool's plugin or skill format. Menus and availability depend on the tool's version and your plan.

## Desktop apps, ZIP file
Download [slotwise-plugin.zip](https://github.com/Mohamed-Joe/SlotWise/raw/downloads/slotwise-plugin.zip) and upload it where your app accepts a plugin file. Where it accepts single skills, unzip [slotwise-skills.zip](https://github.com/Mohamed-Joe/SlotWise/raw/downloads/slotwise-skills.zip) and upload the ZIP of each skill you want.

## Scripts
`install.sh`, `install.ps1` and `install.cmd` copy the skills for `claude`, `codex`, `cursor`, `gemini` or `all`. Add `--project DIR` (PowerShell: `-Project DIR`) for one project, and `--uninstall` (`-Uninstall`) to remove.

## Claude app
Open Plugins, choose Add, then Add marketplace, and enter `Mohamed-Joe/SlotWise`.

## Claude Code
```
/plugin marketplace add Mohamed-Joe/SlotWise
/plugin install slotwise@slotwise
```

## Codex
```
codex plugin marketplace add Mohamed-Joe/SlotWise
```
Then install SlotWise from the plugin list.

## Gemini CLI
```
gemini extensions install https://github.com/Mohamed-Joe/SlotWise
```

## Cursor and other tools that read skills
Download the repository and copy the folders inside `plugin/skills` into the tool's skills folder, for example `~/.cursor/skills`.

## ChatGPT
Where your plan offers skills, zip one folder from `plugin/skills` and upload it.

## Any other AI
Paste the content of a `SKILL.md` into the chat or the system prompt, then ask your question.
