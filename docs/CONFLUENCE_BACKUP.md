# Confluence Backup

## What is backed up
- Per-run append after successful ingestion (component/version/run type/vm/result/timestamp)
- Weekly summary snapshot (last 7 days) with totals and run table

## When it runs
- Per-run: immediately after successful ingest/upload when `CONFLUENCE_ENABLED=true`
- Weekly snapshot: every Sunday at 03:00 server time when `CONFLUENCE_WEEKLY_ENABLED=true`

## Configuration
Set in `backend/.env`:
- `CONFLUENCE_ENABLED`
- `CONFLUENCE_BASE_URL`
- `CONFLUENCE_SPACE_KEY`
- `CONFLUENCE_PARENT_PAGE_ID`
- `CONFLUENCE_USER_EMAIL`
- `CONFLUENCE_API_TOKEN`
- `CONFLUENCE_WEEKLY_ENABLED`

## Failure handling
- Dashboard ingestion continues even if Confluence update fails
- Errors are logged for retry/manual follow-up
