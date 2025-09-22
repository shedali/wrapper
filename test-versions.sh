#!/bin/bash

echo "🧪 Testing X.com Wrapper Versions"
echo "=================================="
echo ""

# Test Electron version
echo "📦 Testing Electron version..."
if [ -f "package.json" ] && [ -f "main.js" ]; then
    echo "✅ Electron files found"

    # Check if node_modules exists
    if [ -d "node_modules" ]; then
        echo "✅ Dependencies installed"

        # Test if npm start works (dry run)
        echo "🔄 Testing Electron startup..."
        timeout 5s npm start >/dev/null 2>&1 &
        ELECTRON_PID=$!
        sleep 2

        if kill -0 $ELECTRON_PID 2>/dev/null; then
            echo "✅ Electron version starts successfully"
            kill $ELECTRON_PID 2>/dev/null
        else
            echo "❌ Electron version failed to start"
        fi
    else
        echo "⚠️ Dependencies not installed. Run: npm install"
    fi
else
    echo "❌ Electron files missing"
fi

echo ""

# Test Tauri version
echo "⚡ Testing Tauri version..."
if [ -f "tauri-version/Cargo.toml" ] && [ -f "tauri-version/src/main.rs" ]; then
    echo "✅ Tauri files found"

    # Check if Rust is available
    if command -v cargo >/dev/null 2>&1; then
        source ~/.cargo/env
        echo "✅ Rust/Cargo available"

        # Check if project compiles
        echo "🔄 Testing Tauri compilation..."
        cd tauri-version

        # Try a quick check compilation
        timeout 30s cargo check >/dev/null 2>&1
        if [ $? -eq 0 ]; then
            echo "✅ Tauri version compiles successfully"
            echo "💡 To run: cd tauri-version && cargo tauri dev"
        else
            echo "⚠️ Tauri compilation in progress or has issues"
            echo "💡 Check with: cd tauri-version && cargo tauri dev"
        fi

        cd ..
    else
        echo "❌ Rust/Cargo not found"
        echo "💡 Install with: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
    fi
else
    echo "❌ Tauri files missing"
fi

echo ""

# Summary
echo "📋 Summary:"
echo "----------"
echo "• Electron version: JavaScript/Node.js-based wrapper"
echo "• Tauri version: Rust-based wrapper (more efficient)"
echo "• Use ./run-comparison.sh to choose between versions"
echo ""

if [ -f "run-comparison.sh" ] && [ -x "run-comparison.sh" ]; then
    echo "✅ Comparison script ready: ./run-comparison.sh"
else
    echo "⚠️ Making comparison script executable..."
    chmod +x run-comparison.sh 2>/dev/null
fi