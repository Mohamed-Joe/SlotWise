# Installation

These steps follow each tool's plugin or skill format. Menus and availability depend on the tool's version and your plan.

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
