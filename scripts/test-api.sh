#!/bin/bash
# test-api.sh - Test the APIM Gateway and Inbound rate limiting

APIM_GATEWAY_URL=$1
API_PATH=${2:-"v1/pets"}

if [ -z "$APIM_GATEWAY_URL" ]; then
    echo "Usage: ./test-api.sh <apim-gateway-url> [api-path]"
    echo "Example: ./test-api.sh https://apim-apim-platform-dev-eus.azure-api.net"
    exit 1
fi

echo "========================================="
echo "Testing APIM Endpoint: $APIM_GATEWAY_URL/$API_PATH"
echo "========================================="

# Call endpoint
response=$(curl -s -w "\nHTTP_STATUS:%{http_code}" "$APIM_GATEWAY_URL/$API_PATH")

body=$(echo "$response" | grep -v "HTTP_STATUS:")
status=$(echo "$response" | grep "HTTP_STATUS:" | cut -d':' -f2)

echo "Response Body:"
echo "$body"
echo "HTTP Status Code: $status"
echo "========================================="
