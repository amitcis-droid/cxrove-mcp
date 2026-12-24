# CXRove MCP v2 Server & AI Voice Receptionist Plugin

[![Glama](https://img.shields.io/badge/Glama-Verified%20Connector-0f172a)](https://glama.ai/mcp/connectors/com.cxrove.app/cxrove)
[![MCP Registry](https://img.shields.io/badge/MCP%20Registry-io.github.amitcis--droid%2Fcxrove--mcp-0369a1)](https://registry.modelcontextprotocol.io/v0.1/servers?search=cxrove)
[![Website](https://img.shields.io/badge/CXRove-www.cxrove.com-2563eb)](https://www.cxrove.com/)

Connect **Claude, ChatGPT, Cursor, VS Code, Codex, Gemini CLI, and Antigravity** to the hosted **CXRove MCP v2 server** to deploy and manage 24/7 AI voice receptionists, phone numbers, knowledge bases, outbound campaigns, call logs, transcripts, and omnichannel support workflows with zero per-seat fees.

> **Try the live AI Receptionist right now:** Call **+1 (865) 625-1606**

### One-Click Install

[![Install in Cursor](https://img.shields.io/badge/Cursor-Add%20CXRove%20MCP-0f172a?style=for-the-badge)](cursor://anysphere.cursor-deeplink/mcp/install?name=cxrove&config=eyJ1cmwiOiJodHRwczovL2FwcC5jeHJvdmUuY29tL2FwaS9tY3AifQ%3D%3D)
[![Install in VS Code](https://img.shields.io/badge/VS%20Code-Install%20CXRove%20MCP-007ACC?style=for-the-badge)](vscode:mcp/install?%7B%22name%22%3A%22cxrove%22%2C%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fapp.cxrove.com%2Fapi%2Fmcp%22%7D)

## Live Endpoints

- **Hosted Streamable HTTP MCP v2 Endpoint:** `https://app.cxrove.com/api/mcp`
- **OAuth 2.1 Protected Resource Metadata:** `https://app.cxrove.com/.well-known/oauth-protected-resource`
- **Workspace API Keys & MCP Setup:** `https://app.cxrove.com/keys`
- **LLM Documentation Index:** `https://www.cxrove.com/llms.txt`

## Quick Config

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

Authenticate using OAuth 2.1 (PKCE) or pass `Authorization: Bearer <YOUR_CXROVE_API_KEY>`.

## License

MIT — Copyright (c) 2026 Cyber Infrastructure LLC (CXRove)
