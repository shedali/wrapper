#!/bin/bash

echo "🐦 X.com Native Wrapper Comparison"
echo "==================================="
echo ""
echo "Available options:"
echo "1. 📦 Electron version (JavaScript/Node.js)"
echo "   • Fast to start (~3 seconds)"
echo "   • Bundle size: ~100MB"
echo "   • Memory usage: Medium"
echo ""
echo "2. ⚡ Tauri version (Rust)"
echo "   • Native performance"
echo "   • Bundle size: ~10MB"
echo "   • Memory usage: Low"
echo "   • First build takes ~5 minutes"
echo ""

read -p "Choose version (1 or 2): " choice

case $choice in
    1)
        echo "🚀 Starting Electron version..."
        npm start
        ;;
    2)
        echo "⚡ Starting Tauri version..."
        if command -v cargo &> /dev/null; then
            source ~/.cargo/env
            cd tauri-version
            echo "📦 Building Rust dependencies (this may take a few minutes first time)..."
            cargo tauri dev
        else
            echo "❌ Rust/Cargo not found. Please install Rust first."
            echo "📥 Run: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
        fi
        ;;
    *)
        echo "❌ Invalid choice. Exiting."
        exit 1
        ;;
esac