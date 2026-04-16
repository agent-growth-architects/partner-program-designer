---
name: partner-program-designer
description: Design a complete partner/referral/affiliate program from scratch. Takes business inputs (product, price, margin, CAC, geo, partner type) and generates a standalone HTML artifact with interactive commission model switcher, channel comparison vs LinkedIn/cold email, segment scorecard, funnel calculator, unit economics, and a 2-month pilot plan. Use when the user wants to build a new sales channel through partners.
origin: custom
---

# Partner Program Designer

AI-Designed Partner Offer: from idea to economics in 10 minutes.

## When to Activate

- User wants to design a partner, referral, or affiliate program
- User says "partner program", "referral program", "affiliate program", "channel partners"
- User asks "how should I structure commissions", "what partner types fit my business"
- User wants to evaluate whether a partner channel makes sense for their product
- User needs a pilot plan for testing a partner acquisition model

## Workflow

### Phase 1: Collect Inputs (Interactive)

Ask the user for these parameters. If the user provides partial info, infer reasonable defaults and confirm.

**Required inputs:**

| # | Parameter | Example | Notes |
|---|-----------|---------|-------|
| 1 | **Product / Service** | "Growth agency for partner programs" | What you sell and to whom |
| 2 | **Price** | "$3,500/mo retainer + $1,500 setup" | Monthly or one-time. If subscription, ask for avg retention months |
| 3 | **Gross Margin** | "25%" | After COGS, before marketing |
| 4 | **Current acquisition channels** | "LinkedIn outreach, cold email" | NOT paid ads — compare with the channels they actually use |
| 5 | **Organic/referral share** | "50% of clients come from word-of-mouth" | Current baseline |
| 6 | **Geo** | "Worldwide, English-primary" | Where partners and customers are |

**If the user doesn't know their current CAC**, use industry benchmarks for their business type and clearly label as "estimated benchmark" in the output.

**Optional inputs (offer to auto-generate if not provided):**

| # | Parameter | Example |
|---|-----------|---------|
| 7 | **Target partner type** | "Growth consultants" or "auto-suggest" |
| 8 | **Average customer LTV** | Calculate from price × retention if not provided |
| 9 | **Retention months** | "12 months" |
| 10 | **Monthly new customer target** | "10 new customers/month" |

### Phase 2: Analysis (AI Reasoning)

After collecting inputs, perform the following analysis. Synthesize into the final HTML output.

#### 2.1 Partner Segment Research

Identify 3–5 partner segment types. For each, score:

| Dimension | Weight | Description |
|-----------|--------|-------------|
| **Audience Fit** | 35% | Overlap between partner's audience and product's ICP |
| **Motivation** | 25% | Why would this partner type promote the product |
| **Pool Size** | 20% | How many exist in the target geo |
| **Accessibility** | 10% | How easy to reach them |
| **Activation Speed** | 10% | How quickly can they start generating referrals |

Score each 1–10, calculate weighted total. Rank by score.

#### 2.2 Commission Model Design

Design THREE commission models for the user to compare interactively:

**Model 1: Revenue Share (recurring)**
- Partner earns X% of monthly retainer for Y months
- Best for: high-ticket B2B with long retention, high-touch partners
- Advantage: ongoing incentive keeps partners active and referring quality clients

**Model 2: One-Time Fee (flat)**
- Partner earns $X per closed referral
- Best for: high-volume, lower-touch programs, short client retention
- Advantage: simple, instant reward

**Model 3: Hybrid (upfront + recurring)**
- Partner earns $X upfront + Y% of retainer for Z months
- Best for: balanced programs that need immediate motivation + ongoing retention
- Advantage: combines best of both

For each model, calculate:
- Total payout per referral
- Effective CAC including overhead
- Commission as % of annual margin (must not exceed 30%)

**Dynamic recommendation**: the HTML should evaluate all 3 models and recommend the best one based on:
- Effective CAC (lower is better)
- Retention incentive (ongoing models get a bonus multiplier for partner engagement)
- Show explanation text for WHY the model is recommended

#### 2.3 Channel Comparison (NOT paid ads)

**Critical**: Do NOT compare partners with paid ads (Meta, Google). Most B2B founders compare with their actual acquisition channels:
- LinkedIn Outreach (benchmark CAC or user input)
- Cold Email (benchmark CAC or user input)

The comparison must show WHY partners win long-term even if initial CAC is higher:

| Metric | LinkedIn / Cold Email | Partner Channel |
|--------|----------------------|-----------------|
| Effective CAC / client | One-time spend | Overhead + recruit + commission (amortized) |
| Clients from $1 spent | 1 one-time | Fractional (but repeating) |
| 12-mo value per $1 | margin / CAC | (refs × margin) / total partner cost |
| Ongoing referrals | None | Yes — repeats monthly |

**Dynamic "BEST ROI" badge**: moves to whichever channel actually has the best 12-mo value per $1. Does NOT stay hardcoded on Partner Channel.

#### 2.4 Partner CAC Formula

Partner CAC derives recruitment cost from program overhead and the partner acquisition funnel — NOT from an arbitrary flat input:

```
Partner CAC = recruit_per_ref + commission_per_ref

where:
  activated_per_month      = outreach × response_rate × resp→call × call→signed × signed→activated
  recruit_cost_per_partner = monthly_program_overhead / activated_per_month
  recruit_per_ref          = recruit_cost_per_partner / (refs_per_partner × partner_lifetime)
  commission_per_ref       = total_commission_per_referral (model-dependent)
```

This ensures:
- Better funnel conversion → lower recruitment cost per partner → lower CAC
- Higher overhead without proportional funnel improvement → higher CAC (visible feedback)
- More referrals per partner → lower recruitment amortization → lower CAC
- Commission is the floor — always present regardless of scale
- Recruitment cost is a **derived display value**, not an input slider — it reacts to funnel and overhead changes

#### 2.5 Pilot Plan

Design a 2-month pilot with:

**Week 1–2: Infrastructure** | **Week 3–6: Recruit & Activate** | **Week 7–8: Validate**

**Budget breakdown** (must be specific, not lump sum):
- Partner program manager (part-time)
- LinkedIn outreach tooling
- Landing page + onboarding materials
- Commission budget (projected)
- Total

**"What you get" list**: concrete deliverables for the budget

**Go/No-Go criteria** (traffic-light):
- GREEN (Go → Scale): specific measurable thresholds
- YELLOW (Optimize → Extend 1 month): lower thresholds
- RED (Stop): failure thresholds

### Phase 3: Generate HTML Artifact

Generate a **single standalone HTML file**. Requirements:

1. Work offline — zero external dependencies
2. Visually polished — dark theme, not a template
3. Interactive calculators that recalculate in real-time
4. Printable / exportable as PDF

#### Layout: Sticky Two-Column Calculator

```
┌─────────────────────────────────────────────────────────┐
│ HEADER — Company, product, generation date, input pills │
├─────────────────────────────────────────────────────────┤
│ KPI STRIP — 6 metrics (Partner CAC, LinkedIn CAC,       │
│ Cold Email CAC, Partner Advantage, Payback, 12-mo ROI)  │
├───────────────────┬─────────────────────────────────────┤
│ INPUTS (sticky)   │ OUTPUTS (scrollable)                │
│                   │                                     │
│ Commission Model  │ ┌─ Channel Comparison ────────────┐ │
│ [RevShare|1x|Hyb] │ │ LinkedIn | Cold Email | Partner │ │
│ sliders...        │ │ (dynamic BEST ROI badge)        │ │
│                   │ └─────────────────────────────────┘ │
│ Partner Activity  │ ┌─ Interactive Funnel ────────────┐ │
│ sliders...        │ │ Outreach→Response→Call→Signed→  │ │
│                   │ │ Activated (live from sliders)    │ │
│ Competing Channels│ └─────────────────────────────────┘ │
│ benchmarks...     │ ┌─ Unit Economics ────────────────┐ │
│                   │ │ CAC, Payback, Commission, %Marg │ │
│ Funnel Rates      │ └─────────────────────────────────┘ │
│ sliders...        │ ┌─ 12-Month Projection ──────────┐ │
│                   │ │ SVG chart + table with Cum.CAC  │ │
│ Program Overhead  │ └─────────────────────────────────┘ │
│ slider...         │                                     │
│                   │                                     │
│ Growth            │                                     │
│ sliders...        │                                     │
├───────────────────┴─────────────────────────────────────┤
│ PARTNER SEGMENT SCORECARD (full-width)                  │
│ Horizontal stacked bars + expandable rationale          │
├─────────────────────────────────────────────────────────┤
│ COMMISSION MODEL COMPARISON (full-width)                │
│ 3 cards with live totals + CAC, dynamic RECOMMENDED     │
├─────────────────────────────────────────────────────────┤
│ PILOT PLAN (full-width)                                 │
│ Gantt timeline | Budget + Deliverables | Go/No-Go       │
├─────────────────────────────────────────────────────────┤
│ FOOTER                                                  │
└─────────────────────────────────────────────────────────┘
```

#### Input Panel Sections

1. **Commission Model** — 3-tab switcher (Revenue Share / One-Time / Hybrid)
   - Revenue Share: % of retainer (3-20%), duration (3-24 mo)
   - One-Time: flat fee ($100-$3,000)
   - Hybrid: upfront fee ($0-$2,000) + % of retainer (1-15%) + duration (1-24 mo)
   - Dynamic recommendation badge below tabs

2. **Partner Activity** — referrals/partner/month, partner lifetime, **recruitment cost/partner (derived display = overhead ÷ activated from funnel, NOT a slider)**

3. **Competing Channels** — LinkedIn CAC, cold email CAC (benchmarks with hints)

4. **Partner Acquisition Funnel** — monthly outreach (30-5,000), response rate, response→call, call→signed, signed→activated

5. **Program Overhead** — monthly management cost (amortized across all referrals)

6. **Growth** — starting partners, monthly partner growth %

#### Key JS Behaviors

- **All sliders** trigger full recalculation on `input` event
- **Commission model tabs** switch visible inputs and recalculate
- **12-month projection** uses fractional partner compounding (no rounding until display)
- **"BEST ROI" badge** moves dynamically between channels
- **"RECOMMENDED" badge** moves between commission models
- **Recommendation text** explains WHY with specific numbers
- **Cum. CAC column** in projection table, color-coded against benchmarks
- **SVG chart** renders cumulative margin vs cumulative cost

#### Visual Design

- Dark background (#0b0f1a), card backgrounds (#131825)
- Primary accent: electric blue (#63b3ff)
- Green for positive (#34d399), red for negative (#f87171), amber for warning (#fbbf24)
- System font stack, monospace for numbers
- Sticky left panel (360px) with scrollable overflow
- `@media print` styles for clean PDF export
- Responsive: single column below 900px

### Phase 4: Save and Report

1. Save as `partner-program-[product-slug].html` in current working directory
2. Report key findings (3–4 bullets)
3. Open in browser automatically
4. Suggest adjusting sliders to explore scenarios

## Output Quality Gate

- [ ] All numbers internally consistent
- [ ] Commission does not exceed 30% of gross margin
- [ ] "BEST ROI" badge moves correctly when Partner Channel loses
- [ ] "RECOMMENDED" badge moves between commission models
- [ ] Recommendation text updates with specific reasons
- [ ] Partner CAC changes when adjusting funnel rates, overhead, referrals per partner
- [ ] Recruitment cost / partner is derived (overhead ÷ activated from funnel), NOT a flat slider
- [ ] 12-month projection uses fractional compounding (no stuck-at-2 bug)
- [ ] Cum. CAC column present in projection table
- [ ] Funnel is interactive (all conversion rates adjustable)
- [ ] HTML works offline with zero dependencies
- [ ] Print view renders cleanly

## Anti-Patterns

- Do NOT compare partners with paid ads (Meta, Google) — compare with LinkedIn outreach and cold email
- Do NOT hardcode "BEST ROI" or "RECOMMENDED" on any specific option — make it dynamic
- Do NOT use `Math.round()` on partner growth compounding — keep fractional, round only for display
- Do NOT lump pilot budget into one number — show itemized breakdown
- Do NOT use chart libraries — vanilla JS + CSS + SVG only
- Do NOT use a flat slider for recruitment cost per partner — ALWAYS derive it from monthly overhead ÷ activated partners from funnel
- Do NOT generate generic programs — every output must be specific to business inputs

## Example Invocations

```
User: I want to build a referral program for my SaaS product
→ Skill activates, asks for 6 required inputs, generates full HTML

User: /partner-program-designer
→ Skill activates, walks through input collection

User: Design a partner channel for my agency, $3,500/mo retainer, 25% margin
→ Skill has partial info, asks for remaining inputs (retention, geo, referral share)
```

## Related Skills

- `lead-intelligence` — find and reach specific partner prospects after program is designed
- `investor-materials` — partner program economics can feed into pitch deck
- `competitive-intelligence` — research how competitors structure their partner programs
