# Partner Program Designer

AI skill for Claude Code that designs a complete partner/referral/affiliate program from scratch in 10 minutes.

## What it does

Takes 6 business inputs (product, price, margin, channels, geo, referral share) and generates a **standalone HTML file** with:

- Interactive commission model switcher (Revenue Share / One-Time / Hybrid)
- Channel comparison vs LinkedIn outreach and cold email
- Partner acquisition funnel calculator with adjustable conversion rates
- Dynamic recommendation engine (explains WHY a model is best)
- 12-month projection tied to funnel output
- Partner segment scorecard with rationale
- 2-month pilot plan with budget and Go/No-Go criteria

Everything recalculates in real-time as you adjust sliders. Zero dependencies — works offline.

## Install

```bash
bash <(curl -s https://raw.githubusercontent.com/agent-growth-architects/partner-program-designer/main/install.sh)
```

Or manually:

```bash
mkdir -p ~/.claude/skills/partner-program-designer
curl -sL https://raw.githubusercontent.com/agent-growth-architects/partner-program-designer/main/SKILL.md -o ~/.claude/skills/partner-program-designer/SKILL.md
curl -sL https://raw.githubusercontent.com/agent-growth-architects/partner-program-designer/main/template-reference.html -o ~/.claude/skills/partner-program-designer/template-reference.html
```

## Use

1. Open Claude Code (CLI, VS Code, or claude.ai/code)
2. Type `/partner-program-designer`
3. Answer 6 questions about your business
4. Get a full HTML with interactive calculator and pilot plan

## Built by

[Agent Growth Architects](https://agascale.com) — we build custom referral and ambassador programs that scale acquisition and lower CAC for B2C brands.

Telegram: [@nikita_syomin](https://t.me/nikita_syomin)
Email: nikita@agascale.com
