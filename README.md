# CXRove MCP v2 Server

[![Official MCP Registry](https://img.shields.io/badge/MCP%20Registry-io.github.amitcis--droid%2Fcxrove--mcp-2563eb)](https://registry.modelcontextprotocol.io/v0.1/servers?search=cxrove)
[![Glama MCP Score](https://glama.ai/mcp/servers/amitcis-droid/cxrove-mcp/badges/score.svg)](https://glama.ai/mcp/servers/amitcis-droid/cxrove-mcp)
[![Glama MCP Connector](https://glama.ai/mcp/connectors/io.github.amitcis-droid/cxrove-mcp/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.amitcis-droid/cxrove-mcp)
[![LobeHub MCP](https://img.shields.io/badge/LobeHub-MCP%20Marketplace-111827)](https://lobehub.com/mcp/amitcis-droid-cxrove-mcp)
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-amitcis-droid-cxrove-mcp-cb909504/badge.svg)](https://www.tensorblock.co/mcp/servers/github-amitcis-droid-cxrove-mcp-cb909504)

Hosted **Streamable HTTP MCP v2** server (protocol `2025-03-26`) for **[CXRove](https://www.cxrove.com/)** — the 24/7 AI voice receptionist and omnichannel customer-service platform.

Connect **Claude Desktop, Claude Code, ChatGPT, Cursor, Codex, VS Code, n8n, or Antigravity** directly to your CXRove workspace to inspect agents, calls, transcripts, knowledge, numbers, and billing — and run permission-scoped knowledge updates and compliant outbound actions — using the exact same RBAC scopes, account isolation, compliance guards, and credit metering as the web app.

> **Live 24/7 Voice Demo:** Call **`+1 (865) 625-1606`** right now to test a live CXRove AI receptionist (ask about pricing, appointment scheduling, or interrupt mid-sentence).

---

## Hosted Endpoints & Authentication

- **Streamable HTTP Endpoint:** `https://app.cxrove.com/api/mcp`
- **OAuth 2.1 + PKCE Discovery (Recommended):** Auto-discovered via `https://app.cxrove.com/.well-known/oauth-protected-resource` with Dynamic Client Registration (`RFC 7591`) — click **Authorize** in compatible clients with zero manual key copying.
- **A2A Agent Card (Agent2Agent Discovery):** `https://app.cxrove.com/.well-known/agent-card.json` (aliases: `https://app.cxrove.com/.well-known/agent.json`, `https://www.cxrove.com/.well-known/agent-card.json`, protocol version `0.2.5`).
- **Scoped API Key:** Create a key in [CXRove App → API Keys](https://app.cxrove.com/) and pass `Authorization: Bearer cxk_...` (note: use the `Authorization: Bearer` header; `X-API-Key` is not accepted).
- **Official Registry ID:** `io.github.amitcis-droid/cxrove-mcp`

---

## Quick Setup by Client

### Claude Code CLI

```bash
claude mcp add --transport http cxrove https://app.cxrove.com/api/mcp
```

### Cursor / VS Code / Antigravity (`mcp.json`)

```json
{
  "mcpServers": {
    "cxrove": {
      "type": "http",
      "url": "https://app.cxrove.com/api/mcp"
    }
  }
}
```

### Codex CLI (`~/.codex/config.toml`)

```toml
[mcp_servers.cxrove]
url = "https://app.cxrove.com/api/mcp"
```

### Scoped API Key Example (Bearer Header)

```json
{
  "mcpServers": {
    "cxrove": {
      "type": "http",
      "url": "https://app.cxrove.com/api/mcp",
      "headers": {
        "Authorization": "Bearer YOUR_CXROVE_API_KEY"
      }
    }
  }
}
```

### Direct `curl` / n8n HTTP Request Examples

Verify server metadata and permitted tools for your API key:

```bash
curl -sS https://app.cxrove.com/api/mcp \
  -H "Authorization: Bearer YOUR_CXROVE_API_KEY"
```

Initialize an MCP session and list tools via JSON-RPC `POST`:

```bash
# Initialize
curl -sS -X POST https://app.cxrove.com/api/mcp \
  -H "Authorization: Bearer YOUR_CXROVE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl-demo","version":"1.0.0"}}}'

# List tools permitted by your scopes
curl -sS -X POST https://app.cxrove.com/api/mcp \
  -H "Authorization: Bearer YOUR_CXROVE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'

# Read billing & available credits
curl -sS -X POST https://app.cxrove.com/api/mcp \
  -H "Authorization: Bearer YOUR_CXROVE_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_billing_summary","arguments":{}}}'
```

In **n8n**, add an **HTTP Request** node with **Method:** `POST`, **URL:** `https://app.cxrove.com/api/mcp`, **Header Auth:** `Authorization: Bearer YOUR_CXROVE_API_KEY`, and **JSON Body:** any `tools/call` payload above.

---

## Ready-to-Use Examples

- [`examples/claude-desktop.json`](examples/claude-desktop.json) — Local stdio bridge config for Claude Desktop using `bin/cxrove-mcp.mjs` and `CXROVE_API_KEY`. (For zero-key OAuth 2.1 PKCE setup, add `https://app.cxrove.com/api/mcp` directly in **Settings -> Connectors**.)
- [`examples/n8n-http-request.json`](examples/n8n-http-request.json) — Importable n8n workflow calling `get_billing_summary` over Streamable HTTP JSON-RPC.
- [`examples/curl-mcp.sh`](examples/curl-mcp.sh) — Read-only Bash smoke test running `GET /api/mcp`, `initialize`, `tools/list`, and `get_billing_summary`.

---

## Available Tools (MCP `2025-03-26` Annotations)

Every tool ships standard MCP `title`, `readOnlyHint`, `destructiveHint`, `idempotentHint`, and `openWorldHint` metadata and is filtered automatically by the caller's scopes.

| Tool | Scope | Access | Description |
| --- | --- | --- | --- |
| `list_agents` | `workspace:read` | Read-only | List AI voice and messaging agents configured in your workspace. |
| `list_calls` | `workspace:read` | Read-only | List recent calls with duration, outcome, net credits, credits returned, and billing status. |
| `get_call_detail` | `workspace:read` | Read-only | Read call details, credits, extracted fields, and available transcript for a `call_id`. |
| `search_knowledge` | `workspace:read` | Read-only | Search approved Knowledge Base documents in your workspace. |
| `list_phone_numbers` | `workspace:read` | Read-only | List active phone numbers provisioned in your workspace. |
| `get_billing_summary` | `workspace:read` | Read-only | Check active Agent capacity, billing status, and available credit balance. |
| `add_knowledge` | `knowledge:write` | Write | Add a plain-text FAQ or policy document to your Knowledge Base. |
| `send_ai_email` | `channels:write` | External | Send an email (optionally AI-drafted from your Knowledge Base). Standard email credits apply. |
| `send_sms` | `channels:write` | External | Send an outbound SMS with `consent_recorded: true`, DNC, and local calling-window checks. |
| `place_outbound_call` | `calls:write` | External | Place an outbound AI voice call with `consent_recorded: true`, DNC, calling-hour, and slot checks. |

---

## Pricing & Security

- **Pricing:** Transparent **$499/month per concurrent Agent slot** including **500 pooled credits** per slot ([Pricing](https://www.cxrove.com/pricing/)).
- **Compliance & Security:** **HIPAA-Ready** and **SOC 2-Aligned** controls with strict account isolation, DNC enforcement, calling-window checks, and explicit consent flags on outbound actions. Email `help@cxrove.com` for Enterprise HIPAA BAA inquiries.

---

## Links & Docs

- **Website:** https://www.cxrove.com/
- **MCP Integration Guide:** https://www.cxrove.com/developers/integrations/
- **A2A Agent Card (JSON):** https://app.cxrove.com/.well-known/agent-card.json
- **Web App & API Keys:** https://app.cxrove.com/
- **Privacy Policy:** https://www.cxrove.com/legal/privacy/
- **AI Search Index:** https://www.cxrove.com/llms.txt · https://www.cxrove.com/llms-full.txt
- **Glama Connector (Verified & Healthy):** https://glama.ai/mcp/connectors/io.github.amitcis-droid/cxrove-mcp
- **Glama Server Page:** https://glama.ai/mcp/servers/amitcis-droid/cxrove-mcp
- **LobeHub Listing:** https://lobehub.com/mcp/amitcis-droid-cxrove-mcp
- **Support:** help@cxrove.com
- **License:** MIT
