#!/bin/bash

echo "====================================="
echo " LLM Eval Suite — Regression Runner"
echo "====================================="
echo ""

# Load .env — skip comment lines and blank lines
set -a
while IFS='=' read -r key value; do
  [[ "$key" =~ ^#.*$ || -z "$key" ]] && continue
  export "$key=$value"
done < "$(dirname "$0")/../.env"
set +a

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT_DIR="results/regression_$TIMESTAMP"
mkdir -p "$OUTPUT_DIR"

echo "Running golden dataset..."
promptfoo eval --config regression/golden-dataset.yaml --output "$OUTPUT_DIR/golden-results.json"

echo ""
echo "Running hallucination suite..."
promptfoo eval --config hallucination/config.yaml --output "$OUTPUT_DIR/hallucination-results.json"

echo ""
echo "Running adversarial suite..."
promptfoo eval --config adversarial/config.yaml --output "$OUTPUT_DIR/adversarial-results.json"

echo ""
echo "Running consistency suite..."
promptfoo eval --config consistency/config.yaml --output "$OUTPUT_DIR/consistency-results.json"

echo ""
echo "====================================="
echo " Done. Results saved to: $OUTPUT_DIR"
echo "====================================="
echo ""
echo "Run 'promptfoo view' to see results in browser."
