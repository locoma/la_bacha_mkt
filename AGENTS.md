# Agent instructions for coding assistants

This repo is a PoC for La Bacha, an artisan ice cream shop.

## Product goal

Build a safe marketing agent that can:

1. Suggest campaigns based on dates, local events, weather, inventory, and sales goals.
2. Generate video briefs and simple vertical Reels.
3. Fetch and summarize Instagram metrics.

## Non-negotiables

- Default to dry-run.
- Do not publish to Instagram unless an explicit command disables dry-run and the draft is approved.
- Do not commit secrets, tokens, app IDs, or private customer data.
- Do not invent inventory, prices, legal promotions, or opening hours.
- Add tests for every new scoring, calendar, or metrics rule.
- Keep integration code thin and observable.

## Architecture conventions

- `agents/`: reasoning modules that produce structured outputs.
- `tools/`: external or deterministic actions, such as Instagram API and video rendering.
- `schemas.py`: Pydantic contracts. Prefer changing schemas before changing prompts.
- `data/campaign_calendar.yaml`: editable commercial calendar.
- `orchestrator.py`: controls the workflow and should remain easy to read.

## Good next tasks

- Add weather trigger provider.
- Add inventory provider from Google Sheets or a local CSV.
- Add S3/R2 upload for public assets.
- Add approval CLI command.
- Add GitHub Actions CI.
- Add a minimal Streamlit dashboard for metrics.
