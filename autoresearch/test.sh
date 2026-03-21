#!/bin/bash
# Testa a performance com Lighthouse

export CHROME_PATH=/usr/bin/chromium
URL="https://pascoayume.vercel.app"

echo "🔍 Testando performance..."
lighthouse "$URL" \
  --output=json \
  --output-path=./lighthouse-report.json \
  --chrome-flags="--headless --no-sandbox --disable-gpu --disable-dev-shm-usage" \
  --only-categories=performance 2>/dev/null

if [ -f ./lighthouse-report.json ]; then
  SCORE=$(cat ./lighthouse-report.json | jq '.categories.performance.score * 100 | floor' 2>/dev/null || echo "0")
  LCP=$(cat ./lighthouse-report.json | jq '.audits["largest-contentful-paint"].numericValue / 1000' 2>/dev/null || echo "999")
  FCP=$(cat ./lighthouse-report.json | jq '.audits["first-contentful-paint"].numericValue / 1000' 2>/dev/null || echo "999")
  CLS=$(cat ./lighthouse-report.json | jq '.audits["cumulative-layout-shift"].numericValue' 2>/dev/null || echo "999")
  TBT=$(cat ./lighthouse-report.json | jq '.audits["total-blocking-time"].numericValue' 2>/dev/null || echo "999")
  
  echo "{\"score\": $SCORE, \"lcp\": $LCP, \"fcp\": $FCP, \"cls\": $CLS, \"tbt\": $TBT}"
else
  echo "{\"score\": 0, \"lcp\": 999, \"fcp\": 999, \"cls\": 999, \"tbt\": 999}"
fi
