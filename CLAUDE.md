# X.com Native Wrapper - Claude Instructions

## Project Overview

This directory contains a native desktop wrapper for X.com (formerly Twitter) built with modern web technologies. The project provides two implementation approaches:

1. **Electron Version** (JavaScript/Node.js) - Fast development, full-featured
2. **Tauri Version** (Rust) - Better performance, smaller bundle size

## Project Structure

```
wrapper/
├── README.md                    # User documentation
├── package.json                 # Electron app configuration
├── package-lock.json           # Dependency lock file
├── main.js                      # Electron main process
├── assets/                      # Icons and static assets
├── tauri-version/              # Rust/Tauri implementation
│   ├── Cargo.toml              # Rust dependencies
│   ├── src/main.rs             # Rust application entry point
│   ├── tauri.conf.json         # Tauri configuration
│   └── build.rs                # Build script
├── run-comparison.sh           # Interactive version chooser
├── test-versions.sh            # Test script for both versions
└── CLAUDE.md                   # This file
```

## Context & Purpose

**Why This Exists:**
- Provides a native desktop experience for X.com
- Better system integration than browser usage
- More efficient than browser-based solutions
- Demonstrates modern cross-platform app development

**Key Features:**
- Native window management and keyboard shortcuts
- Security restrictions (prevents navigation away from X.com)
- External link handling (opens in default browser)
- System tray/dock integration
- Memory-efficient compared to browser tabs

## Implementation Details

### Electron Version
- **Technology**: JavaScript, Node.js, Electron framework
- **Bundle Size**: ~100MB
- **Memory Usage**: ~50-100MB
- **Build Time**: ~3 seconds
- **Best For**: Rapid development, full feature parity

### Tauri Version
- **Technology**: Rust, Tauri framework
- **Bundle Size**: ~10MB
- **Memory Usage**: ~10-30MB
- **Build Time**: ~5 minutes (first time)
- **Best For**: Production deployment, resource efficiency

## Home Manager Integration

The project includes Nix/Home Manager integration:
- **Configuration**: `~/.config/home-manager/x-wrapper.nix`
- **Package Management**: Declarative dependency management
- **Desktop Integration**: Automatic .desktop file creation
- **System Integration**: Available in PATH as `x-wrapper`

## Development Workflow

### Getting Started
```bash
cd ~/dev/shedali/wrapper

# Electron version
npm install
npm start

# Tauri version
cd tauri-version
cargo tauri dev

# Interactive chooser
./run-comparison.sh
```

### Testing
```bash
./test-versions.sh  # Tests both implementations
```

### Building for Production
```bash
# Electron
npm run build-mac

# Tauri
cd tauri-version
cargo tauri build
```

## Security Considerations

**Implemented Security Features:**
- Content Security Policy (CSP) enforcement
- Navigation restrictions (only x.com domain allowed)
- External link validation and redirection
- Process isolation between UI and system access
- No Node.js integration in renderer process
- Context isolation enabled

**Security Philosophy:**
- Minimal attack surface
- Principle of least privilege
- Defense in depth approach

## Common Tasks for Claude

### Code Modifications
- **Main Logic**: Edit `main.js` for Electron, `src/main.rs` for Tauri
- **Configuration**: `package.json` for Electron, `tauri.conf.json` for Tauri
- **Dependencies**: `package.json` for Electron, `Cargo.toml` for Tauri

### Debugging Issues
1. Check logs in terminal output
2. Use developer tools (F12 in Electron version)
3. Verify dependencies are installed
4. Test with `./test-versions.sh`

### Adding Features
- Window management: Modify main process files
- UI enhancements: Limited by X.com's own interface
- System integration: Use respective framework APIs
- Performance optimization: Prefer Tauri for efficiency

### Deployment
- Home Manager: Update paths in `~/.config/home-manager/x-wrapper.nix`
- Standalone: Use build scripts for distributable packages
- Development: Both versions support hot reload/watch modes

## Comparison with Alternatives

**vs Browser Usage:**
- ✅ Native app experience (dock, shortcuts, window management)
- ✅ Better memory isolation and resource management
- ✅ System notifications and integration
- ✅ No browser chrome/UI overhead

**vs Other Wrappers:**
- ✅ Modern, maintained technology stack
- ✅ Cross-platform compatibility
- ✅ Proper security model
- ✅ Declarative configuration management

## Architecture Decisions

**Why Two Implementations?**
- **Electron**: Faster development cycle, easier debugging
- **Tauri**: Better performance, smaller footprint, more secure
- **Choice**: Allows optimization for different use cases

**Why These Technologies?**
- **Electron**: Mature ecosystem, extensive documentation
- **Tauri**: Modern Rust-based alternative with better performance
- **Home Manager**: Declarative system configuration
- **Nix**: Reproducible development environment

## Future Considerations

### Potential Enhancements
- Multiple account support
- Custom themes/appearance
- Advanced keyboard shortcuts
- Offline functionality
- Auto-updater integration

### Technology Evolution
- Monitor Tauri development for new features
- Consider WebView2 on Windows for better integration
- Evaluate Progressive Web App (PWA) capabilities
- Assess native mobile app potential

## Troubleshooting Guide

### Common Issues
1. **App won't start**: Check Node.js/Rust installation
2. **Build failures**: Verify all dependencies installed
3. **Performance issues**: Prefer Tauri version
4. **Home Manager errors**: Check Nix configuration syntax

### Debug Commands
```bash
# Check installations
node --version
npm --version
cargo --version

# Test compilations
npm run build        # Electron
cargo check          # Tauri (in tauri-version/)

# Reset dependencies
rm -rf node_modules package-lock.json && npm install
cargo clean && cargo build  # In tauri-version/
```

## Related Documentation

- **User Guide**: `README.md` in this directory
- **Knowledge Base**: `~/dev/shedali/knowledge/home-media/X-Native-Wrapper.md`
- **Home Manager Config**: `~/.config/home-manager/x-wrapper.nix`
- **Framework Docs**: [Electron](https://electronjs.org/), [Tauri](https://tauri.app/)

## Maintenance Notes

- **Dependencies**: Keep Electron and Tauri versions current for security
- **Security**: Monitor X.com for API/interface changes
- **Performance**: Profile memory usage periodically
- **Compatibility**: Test on macOS system updates

---

*This project demonstrates modern cross-platform desktop application development with both JavaScript and Rust ecosystems, integrated into a declarative system configuration.*