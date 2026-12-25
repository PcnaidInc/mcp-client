# Build an AI Agent that acts as an MCP Client

An example of how to build an `Agent` that acts as an MCP Client, so that it can connect to external services via MCP. 

[![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/cloudflare/ai/tree/main/demos/mcp-client)

This demo showcases how to: 
- Connect an AI agent to a remote MCP server
- Handle authentication check using the built-in OAuth flow
- Discover and use tools exposed by remote MCP servers

[Learn more](https://blog.cloudflare.com/building-ai-agents-with-mcp-authn-authz-and-durable-objects/)

## Instructions

First, start an MCP server. A simple example can be found in `examples/mcp`, which already has valid binding setup.

```sh
npm install
npm start
```

Tap "O + enter" to open the front end. It should list out all the tools, prompts, and resources available.

## CI

The `.github/workflows/ci.yml` workflow runs on pull requests and pushes to `main`. It installs dependencies with `npm ci` and runs `npm run type-check` and `npm run build`.

## Worker subdomain flags (d434 containment)

`npm run deploy` calls `get-subdomain.sh` with Bash, curl 7.55 or later and
`jq`. Export `CLOUDFLARE_ACCOUNT_ID`, `CLOUDFLARE_API_TOKEN` and
`WRANGLER_CI_OVERRIDE_NAME` first. The account ID and token must be single-line
values. The helper sends the account URL and header to curl on separate streams.

Wrangler turns `*.workers.dev` and per-version preview URLs back on at every deploy when `workers_dev` / `preview_urls` are missing or true. These configs set both explicitly to match the Cloudflare subdomain sweep (`workers_dev` = recorded state, `preview_urls = false`): `wrangler.json` [top] -> workers_dev=false. Do not remove the keys; probe through routes or custom domains, not `*.workers.dev`.
