<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner.svg">
    <img src="docs/assets/banner-light.svg" alt="SlotWise: booking systems that never sell a slot twice" width="100%">
  </picture>
</p>

# SlotWise

SlotWise is a set of AI skills for designing and reviewing booking systems: appointments, stays, rentals, restaurants, events, classes, courts, transport and home services.

![Claude](docs/assets/platforms/tile-claude.svg) ![Claude Code](docs/assets/platforms/tile-claude-code.svg) ![Codex](docs/assets/platforms/tile-codex.svg) ![ChatGPT](docs/assets/platforms/tile-chatgpt.svg) ![Cursor](docs/assets/platforms/tile-cursor.svg) ![Gemini](docs/assets/platforms/tile-gemini.svg)

[Skills](#skills) · [Install](#install) · [Try asking](#try-asking) · [What it does](#what-it-does) · [Changelog](CHANGELOG.md)

<a name="skills"></a>

## <img src="docs/assets/icons/section-blocks.svg" width="22" height="22" align="absmiddle" alt=""> Skills

| Skill | Helps with |
| --- | --- |
| <img src="docs/assets/icons/slotwise.svg" width="28" alt=""><br>[slotwise](plugin/skills/slotwise/SKILL.md) | Picks the right skill |
| <img src="docs/assets/icons/booking-design.svg" width="28" alt=""><br>[booking-design](plugin/skills/booking-design/SKILL.md) | Model and lifecycle |
| <img src="docs/assets/icons/sector-blueprints.svg" width="28" alt=""><br>[sector-blueprints](plugin/skills/sector-blueprints/SKILL.md) | Industry patterns |
| <img src="docs/assets/icons/availability-model.svg" width="28" alt=""><br>[availability-model](plugin/skills/availability-model/SKILL.md) | Hours, buffers, capacity |
| <img src="docs/assets/icons/double-booking.svg" width="28" alt=""><br>[double-booking](plugin/skills/double-booking/SKILL.md) | Races and holds |
| <img src="docs/assets/icons/booking-policies.svg" width="28" alt=""><br>[booking-policies](plugin/skills/booking-policies/SKILL.md) | Cancellation and waiting lists |
| <img src="docs/assets/icons/payments.svg" width="28" alt=""><br>[payments](plugin/skills/payments/SKILL.md) | Deposits, refunds, webhooks |
| <img src="docs/assets/icons/channel-sync.svg" width="28" alt=""><br>[channel-sync](plugin/skills/channel-sync/SKILL.md) | Calendars and marketplaces |
| <img src="docs/assets/icons/notifications.svg" width="28" alt=""><br>[notifications](plugin/skills/notifications/SKILL.md) | Confirmations and reminders |
| <img src="docs/assets/icons/privacy-and-access.svg" width="28" alt=""><br>[privacy-and-access](plugin/skills/privacy-and-access/SKILL.md) | Roles and personal data |
| <img src="docs/assets/icons/localization.svg" width="28" alt=""><br>[localization](plugin/skills/localization/SKILL.md) | Languages, RTL, accessibility |
| <img src="docs/assets/icons/time-zones.svg" width="28" alt=""><br>[time-zones](plugin/skills/time-zones/SKILL.md) | UTC and daylight saving |
| <img src="docs/assets/icons/booking-testing.svg" width="28" alt=""><br>[booking-testing](plugin/skills/booking-testing/SKILL.md) | Test plan and release check |

<a name="install"></a>

## <img src="docs/assets/icons/section-download.svg" width="22" height="22" align="absmiddle" alt=""> Install

**Download:** [plugin ZIP](https://github.com/Mohamed-Joe/SlotWise/raw/downloads/slotwise-plugin.zip) · [all skills ZIP](https://github.com/Mohamed-Joe/SlotWise/raw/downloads/slotwise-skills.zip)

**Terminal (macOS, Linux):**
```
git clone https://github.com/Mohamed-Joe/SlotWise
./SlotWise/install.sh all
```
**PowerShell:**
```
git clone https://github.com/Mohamed-Joe/SlotWise
powershell -ExecutionPolicy Bypass -File .\SlotWise\install.ps1
```
**CMD:**
```
git clone https://github.com/Mohamed-Joe/SlotWise
SlotWise\install.cmd
```

Claude, Claude Code, Codex, Gemini CLI, Cursor, ChatGPT or any other assistant: see [Installation](docs/INSTALL.md).

<a name="try-asking"></a>

## <img src="docs/assets/icons/section-message-circle.svg" width="22" height="22" align="absmiddle" alt=""> Try asking

- Design booking for a clinic with three doctors and shared rooms.
- Can two guests get the last room in this code?
- Write cancellation and deposit rules for a padel court.
- Plan calendar sync for an apartment listed on two marketplaces.

<a name="what-it-does"></a>

## <img src="docs/assets/icons/section-shield-check.svg" width="22" height="22" align="absmiddle" alt=""> What it does

| It does | It does not |
|---|---|
| Guide design and review of booking systems | Run a booking system for you |
| Give instructions your assistant follows | Collect data: no server, account or tracking |
| Point out where legal or payment advice is needed | Replace that advice |

The plugin is the `plugin/` folder and contains instructions only. The install scripts run only if you start them.

<a name="more"></a>

## <img src="docs/assets/icons/section-book-open.svg" width="22" height="22" align="absmiddle" alt=""> More

[Installation](docs/INSTALL.md) · [Support](SUPPORT.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [Changelog](CHANGELOG.md)

<a name="license"></a>

## <img src="docs/assets/icons/section-scale.svg" width="22" height="22" align="absmiddle" alt=""> License

[Apache-2.0](LICENSE). Copyright 2026 Mr. Joe. Product names and logos belong to their owners and do not imply endorsement.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/signature-dark.svg?v=2026">
    <img src="docs/assets/signature-light.svg?v=2026" alt="Signature of Mr. Joe, copyright 2026" width="260">
  </picture>
</p>
