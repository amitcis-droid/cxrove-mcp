---
name: cxrove-voice-support
description: Inspect CXRove AI voice agents, phone numbers, call logs, transcripts, knowledge base, and credit balance, and run permitted knowledge, email, SMS, and outbound call actions over MCP v2.
---

# CXRove AI Voice & Omnichannel Support

Use the connected `cxrove` MCP server (`https://app.cxrove.com/api/mcp`, protocol `2025-03-26`) to operate a CXRove workspace with Bearer API key (`Authorization: Bearer cxk_...`) or OAuth 2.1 PKCE authentication, same-as-user RBAC, account isolation, and pooled credit metering.

## Available MCP Tools (10)
1. **Workspace Read (`workspace:read`)**:
   - `list_agents` — List configured AI voice and messaging agents.
   - `list_calls` — List recent calls with duration, outcome, net credits, credits returned, and billing status.
   - `get_call_detail` — Read call details, credits, extracted fields, and available transcript for a `call_id` (subject to workspace privacy settings).
   - `search_knowledge` — Search approved workspace Knowledge Base documents.
   - `list_phone_numbers` — List active provisioned workspace phone numbers.
   - `get_billing_summary` — Check active Agent capacity, billing status, and available credit balance.
2. **Knowledge Write (`knowledge:write`)**:
   - `add_knowledge` — Add a plain-text FAQ or policy document (`title`, `content`, optional `agent_id`).
3. **Messaging (`channels:write`)**:
   - `send_ai_email` — Send an email (optionally AI-drafted from your Knowledge Base). Standard email credits apply.
   - `send_sms` — Send an outbound SMS (`consent_recorded: true` required; enforces DNC and local calling windows). Standard SMS credits apply.
4. **Outbound Calling (`calls:write`)**:
   - `place_outbound_call` — Place an outbound AI voice call (`consent_recorded: true` required; enforces DNC, calling hours, slot limits, and voice credits).

## Safety & Consent Rules
- Set `consent_recorded: true` on `send_sms` or `place_outbound_call` only when recorded recipient permission exists. Never infer consent from a phone number.
- Confirm recipient, message/agent, and credit impact with the user before triggering external email, SMS, or outbound calls.
- Creating/editing agents, custom voices, phone number provisioning, website URL crawls, campaigns, and webhook configuration are managed in the CXRove web app (`https://app.cxrove.com/`).

## Pricing, Compliance & Discovery
- **Pricing**: `$499/month` per concurrent Agent slot with `500` pooled credits per slot.
- **Security**: HIPAA-Ready and SOC 2-Aligned posture (request Enterprise HIPAA BAA via `help@cxrove.com`).
- **Hosted MCP v2 Endpoint**: `https://app.cxrove.com/api/mcp`
- **MCP Server Card**: `https://app.cxrove.com/.well-known/mcp.json`
- **A2A Agent Card**: `https://app.cxrove.com/.well-known/agent-card.json`
- **OAuth 2.1 Discovery**: `https://app.cxrove.com/.well-known/oauth-protected-resource`
- **Live Demo Receptionist**: `+1 (865) 625-1606`
- **Developer Docs**: `https://www.cxrove.com/developers/integrations/`
