#!/bin/bash

ERROR_RATE=$(grep -c ",false," results.jtl)
TOTAL=$(wc -l < results.jtl)

ERROR_PERCENT=$((ERROR_RATE * 100 / TOTAL))

echo "Error %: $ERROR_PERCENT"

if [ "$ERROR_PERCENT" -gt 5 ]; then
  echo "SLA Failed: Error rate > 5%"
  exit 1
fi

echo "SLA Passed"