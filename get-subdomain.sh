#!/bin/bash

set +x
# Keep both the account URL and authorization header out of curl's arguments.
[[ "$CLOUDFLARE_ACCOUNT_ID$CLOUDFLARE_API_TOKEN" != *[$'\r\n']* ]] || exit 1
response=$(curl -s -H @<(printf 'Authorization: Bearer %s\n' "$CLOUDFLARE_API_TOKEN") \
  --config - <<<"url = https://api.cloudflare.com/client/v4/accounts/$CLOUDFLARE_ACCOUNT_ID/workers/subdomain")

# Extract the subdomain using jq
subdomain=$(echo "$response" | jq -r '.result.subdomain')

# Construct and output ONLY the full URL (no other text)
echo "https://$WRANGLER_CI_OVERRIDE_NAME.$subdomain.workers.dev"
