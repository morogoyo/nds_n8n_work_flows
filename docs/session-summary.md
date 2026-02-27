# REMAX Agent Scraper Session Summary

## Project Overview
- **Purpose**: Automated REMAX agent scraper using n8n with Playwright
- **Target**: Scrape REMAX agent data from specific locations (e.g., orlando-fl, miami-fl)
- **Repository**: github.com/morogoyo/nds_n8n_work_flows (dev branch)

## Architecture

### n8n Setup
- Runs in Docker (n8nio/n8n:latest on Alpine Linux)
- Custom Dockerfile with Playwright and Chromium support
- Workflow: Set Location → Run Scraper (Execute Command) → Read File → Parse JSON

### Scraper
- **Location**: `/home/rtorres/n8n/n8n_data/custom/scraper.js`
- Uses Playwright with system Chromium (`/usr/bin/chromium-browser`)
- Args: `['--no-sandbox', '--disable-setuid-sandbox']`
- Accepts location parameter (e.g., `orlando-fl`)
- Outputs JSON to file

### n8n Workflow
- **ID**: `uEhaOjdmrrtoJ6si`
- **Name**: REMAX Agent Scraper
- **Nodes**:
  1. Set node - sets location
  2. Execute Command - runs scraper
  3. Read File - reads JSON output
  4. Parse JSON - parses output

## Git Security
- `.gitignore` excludes: `n8n_data/`, `.env`, `*.sqlite`, `*.db`
- **Important**: `n8n_data/database.sqlite` contained Google OAuth tokens that triggered GitHub push protection
- **Resolution**: Rewrote git history using `git filter-branch` to remove `n8n_data/` from all commits
- Database is now in `.gitignore` and was force-pushed to remove history

## Key Files

| File | Purpose |
|------|---------|
| `Dockerfile` | Custom n8n Dockerfile with Playwright |
| `docker-compose.yml` | Docker compose config |
| `.gitignore` | Git ignore rules |
| `.env` | Environment variables template |
| `n8n_data/custom/scraper.js` | Playwright scraper script |

## Next Steps
1. Test the workflow in n8n with different locations
2. Add more data fields to scrape (phone, brokerage, etc.)
3. Push workflow changes to GitHub

## Notes
- n8n's Code node blocks `require('playwright')`, `require('child_process')` - use Execute Command node instead
- Playwright's bundled Chromium doesn't work on Alpine ARM64, use system Chromium
- n8n API uses X-N8N-API-KEY header
