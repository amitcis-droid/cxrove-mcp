#!/usr/bin/env bash
set -euo pipefail

# Read-only smoke test for the CXRove hosted Streamable HTTP MCP v2 endpoint.
# Usage:
#   export CXROVE_API_KEY="cxk_..."
#   bash ./examples/curl-mcp.sh

: "${CXROVE_API_KEY:?Set CXROVE_API_KEY to a workspace-scoped API key with workspace:read}"
MCP_URL="${CXROVE_MCP_URL:-https://app.cxrove.com/api/mcp}"

echo "1) GET server metadata and permitted tools"
curl -fsS "${MCP_URL}" \
  -H "Authorization: Bearer ${CXROVE_API_KEY}"
echo

echo "2) POST initialize (MCP 2025-03-26)"
curl -fsS -X POST "${MCP_URL}" \
  -H "Authorization: Bearer ${CXROVE_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl-mcp-example","version":"1.0.0"}}}'
echo

echo "3) POST tools/list"
curl -fsS -X POST "${MCP_URL}" \
  -H "Authorization: Bearer ${CXROVE_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'
echo

echo "4) POST tools/call -> get_billing_summary (read-only)"
curl -fsS -X POST "${MCP_URL}" \
  -H "Authorization: Bearer ${CXROVE_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"get_billing_summary","arguments":{}}}'
echo
