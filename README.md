# CXRove MCP v2 Server

[![Official MCP Registry](https://img.shields.io/badge/MCP%20Registry-io.github.amitcis--droid%2Fcxrove--mcp-2563eb)](https://registry.modelcontextprotocol.io/v0.1/servers?search=cxrove)
[![LobeHub MCP](https://img.shields.io/badge/LobeHub-MCP%20Marketplace-111827)](https://lobehub.com/mcp/amitcis-droid-cxrove-mcp)
[![Glama MCP Connector](https://glama.ai/mcp/connectors/com.cxrove.app/cxrove/badges/score.svg)](https://glama.ai/mcp/connectors/com.cxrove.app/cxrove)

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-amitcis-droid-cxrove-mcp-cb909504/badge.svg)](https://www.tensorblock.co/mcp/servers/github-amitcis-droid-cxrove-mcp-cb909504)

Hosted **Streamable HTTP MCP v2** server for **[CXRove](https://www.cxrove.com/)** — the 24/7 AI voice receptionist and omnichannel customer-service platform.

Connect **Claude Desktop, Claude Code, Cursor, Codex, VS Code, ChatGPT, or Antigravity** directly to your CXRove workspace to manage voice agents, phone numbers, approved knowledge bases, call logs & transcripts, analytics, and authorized outbound follow-ups using the exact same role permissions and credit metering as the web app.

> **Live 24/7 Voice Demo:** Call **`+1 (865) 625-1606`** right now to test a live CXRove AI receptionist (ask about pricing, appointment scheduling, or interrupt mid-sentence).

---

## Hosted Endpoint & Authentication

- **Streamable HTTP Endpoint:** `https://app.cxrove.com/api/mcp`
- **OAuth 2.1 + PKCE Discovery:** Auto-discovered via `/.well-known/oauth-protected-resource` (supports browser sign-in via MCP **Authorize**)
- **Workspace API Key:** Pass `Authorization: Bearer <your-api-key>` or `X-API-Key: <your-api-key>`
- **Official Registry ID:** `io.github.amitcis-droid/cxrove-mcp`

---

## Quick Setup by Client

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

### Claude Code CLI

```bash
claude mcp add --transport http cxrove https://app.cxrove.com/api/mcp
```

### Codex CLI (`~/.codex/config.toml`)

```toml
[mcp_servers.cxrove]
url = "https://app.cxrove.com/api/mcp"
```

### API Key Header Example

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

---

## What Your AI Agent Can Do

- **Voice & Omnichannel Agents:** List, inspect, configure, draft, test, and publish 24/7 AI receptionists across voice, web chat, SMS, and email.
- **Grounded Knowledge Library:** Add, update, and verify approved FAQ, URL, and document sources so agents answer strictly from approved facts.
- **Call Logs, Recordings & Transcripts:** Query recent calls, read full transcripts, and monitor handoffs and resolution metrics.
- **Phone Numbers & Routing:** Inspect provisioned local/international numbers, business hours (workspace timezone), and escalation rules.
- **Compliance & Guardrails:** Respect Do-Not-Call (DNC) suppression lists, max call duration limits, and dual-channel call recording disclosures.

---

## Links

- **Website:** https://www.cxrove.com/
- **Web App & API Keys:** https://app.cxrove.com/
- **AI Search Index:** https://www.cxrove.com/llms.txt · https://www.cxrove.com/llms-full.txt
- **LobeHub Listing:** https://lobehub.com/mcp/amitcis-droid-cxrove-mcp
- **Glama Connector:** https://glama.ai/mcp/connectors/com.cxrove.app/cxrove
- **License:** MIT
