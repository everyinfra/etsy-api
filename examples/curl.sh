#!/usr/bin/env bash
# Etsy API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Etsy API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh search "handmade mug"
#   bash examples/curl.sh product_detail "<listing url>" # search 结果里的 url / the url from a search result
#   bash examples/curl.sh shop GlassMystique             # 店铺短名 / a shop name
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <search|product_detail|shop> <value>"}
value=${2:?"value: a keyword, a listing url or a shop name"}

case "$action" in
  search)         params="{\"keyword\":\"$value\"}" ;;
  product_detail) params="{\"url\":\"$value\"}" ;;
  shop)           params="{\"shop\":\"$value\"}" ;;
  *) echo "unknown action: $action (use search, product_detail or shop)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"etsy\",\"action\":\"$action\",\"params\":$params}"
echo
