# X Native Wrapper

A native desktop application wrapper for X.com built with Electron.

## Features

- Native macOS application experience
- Proper menu bar integration
- Keyboard shortcuts
- Security restrictions (prevents navigation away from X.com)
- External link handling (opens in default browser)

## Usage

### Development
```bash
npm install
npm start
```

### Build for Distribution
```bash
npm run build-mac  # Creates .app bundle
```

## Keyboard Shortcuts

- `Cmd+R` - Reload
- `Cmd+Shift+R` - Force reload
- `F12` - Toggle developer tools
- `Cmd+Q` - Quit application
- `Cmd+M` - Minimize window
- `Cmd+W` - Close window

## Security Features

- Prevents navigation away from x.com domain
- Opens external links in default browser
- No node integration in renderer
- Context isolation enabled