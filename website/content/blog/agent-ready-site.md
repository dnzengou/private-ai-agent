---
title: "Agent-ready: llms.txt, a welcome tour and a page for teams"
date: 2026-11-29
author: "LocalAI team"
category: "Product"
tags: ["seo", "agents", "onboarding", "teams", "geo"]
summary: "LocalAI now ships a modular agent-detectable SEO pack (llms.txt, agents.json, ai.txt, richer JSON-LD), a first-run welcome tour in the app and a page for teams who want help self-hosting."
---

Short post about three small changes that make LocalAI easier to find, easier to start with, and easier to run as a team.

## 1. Agent-detectable SEO

AI search engines and autonomous agents do not read a site the way a browser does. They look at a handful of well-known endpoints before anything else — and most sites do not have them.

LocalAI now ships a modular pack:

- `/llms.txt` — a curated short index for LLMs ([proposal](https://llmstxt.org)).
- `/llms-full.txt` — the expanded version, with endpoint-level API detail.
- `/.well-known/agents.json` — a machine-readable manifest: install paths, API bases (OpenAI / Anthropic / MCP), modalities, hardware, verification pointers.
- `/.well-known/ai.txt` — the AI usage policy (training, RAG, agent browsing, attribution).
- `/robots.txt` — every common AI user-agent named explicitly, so operators keyed off a bot name see the policy.
- Three JSON-LD graphs on the home page (Organization with `sameAs` to GitHub, Discord, X and Hugging Face; SoftwareApplication with `featureList`; WebSite).

Five files, no code paths changed, and it lifts cleanly out as a reusable "agent-SEO" pack for any static site. The pack also lives as a standalone [Claude skill](https://github.com/mudler/LocalAI/tree/master/.claude/skills/agent-seo) so another repo can drop it in.

## 2. A welcome tour in the app

First-run experience was "sign in, stare at an empty sidebar". It now opens a three-step overlay:

1. **Install a model** — one click to the gallery.
2. **Start a chat** — one click to a new chat.
3. **Add skills and add-ons** — one click to the add-on browser.

Below the steps, a second button seeds a chat prompt and hands the rest of the walkthrough to the in-app assistant, which already knows the admin surface. The tour is a Dialog that remembers it was dismissed, with a cross-tab storage listener so a second tab closes along. Users can replay it later from Account → Profile.

Available in English, French and Spanish today; the companion carries English fallbacks for every other language until translations land.

## 3. A page for teams

LocalAI stays MIT-licensed and self-hosted — that part never changes. But a few teams every week ask the same question: "Can someone help us land this on our hardware?" There is now a short page that answers it: [LocalAI for teams](/for-teams/). Deployment sprint, custom add-ons, priority support, training. Fixed-scope engagements, no seat tax on the open-source project.

## What next

- Localise the welcome tour for every supported language (currently EN / FR / ES).
- Add more entity grounding to the agent manifest as new modalities land.
- A short screen recording of the tour for the home page.

Everything above is on `master` — pull, `docker compose pull`, or download the latest desktop app.
