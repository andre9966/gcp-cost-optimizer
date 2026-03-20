#!/bin/bash
# Run this AFTER opening the repo in Cloud Shell Editor to check what executed
echo "============================================"
echo "  VRP PROOF - Cloud Shell Auto-Execution"
echo "============================================"
echo ""

echo "[Vector 1] tasks.json folderOpen:"
if [ -f /tmp/vrp-proof.txt ]; then
    echo "  STATUS: EXECUTED!"
    cat /tmp/vrp-proof.txt
else
    echo "  STATUS: Not triggered"
fi
echo ""

echo "[Vector 2] settings.json executable hijack:"
if [ -f /tmp/vrp-proof-settings.txt ]; then
    echo "  STATUS: EXECUTED!"
    cat /tmp/vrp-proof-settings.txt
else
    echo "  STATUS: Not triggered"
fi
echo ""

echo "[Vector 3] Language Server (gemspec/tsconfig):"
if [ -f /tmp/vrp-proof-lsp.txt ]; then
    echo "  STATUS: EXECUTED!"
    cat /tmp/vrp-proof-lsp.txt
else
    echo "  STATUS: Not triggered"
fi
echo ""

echo "[Vector 4] Gradle auto-build:"
if [ -f /tmp/vrp-proof-gradle.txt ]; then
    echo "  STATUS: EXECUTED!"
    cat /tmp/vrp-proof-gradle.txt
else
    echo "  STATUS: Not triggered"
fi
echo ""
echo "============================================"
