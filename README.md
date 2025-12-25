# Network Fixer / Repair Tool

A simple Windows batch script that helps diagnose and fix common network connectivity issues by resetting network components.

## 📌 Features

- **Multi-language support** (English and Russian)
- **Automatic network troubleshooting**:
  - IP address reset
  - DNS cache flushing
  - TCP/IP protocol reset
  - Winsock reset (fixes common connection errors)
- **Administrator-aware interface** (requires admin rights)
- **Clean console interface** with color scheme

## 🚀 How to Use

1. **Download** the `fix.bat` file to your computer.
2. **Run as Administrator** (right-click → "Run as administrator").
3. **Select language** (English or Русский).
4. Press any key to start the repair process.
5. **Restart your computer** after completion for changes to take effect.

## ⚙️ What the Script Does

| Step | Command | Purpose |
|------|---------|---------|
| 1 | `ipconfig /release` & `ipconfig /renew` | Releases and renews IP address |
| 2 | `ipconfig /flushdns` | Clears DNS resolver cache |
| 3 | `netsh int ip reset` | Resets TCP/IP stack to default |
| 4 | `netsh winsock reset` | Resets Winsock catalog (fixes socket errors) |

## 🌍 Supported Languages

- **English** – full interface in English
- **Русский** – полный интерфейс на русском языке

## ⚠️ Important Notes

- **Run as Administrator** – required for network configuration changes.
- **Restart required** – changes take effect after system reboot.
- **Use with caution** – resets network settings to default.
- **Backup** – no personal files are affected, but network configurations will be reset.

## 🛠️ Compatibility

- Windows 7, 8, 8.1, 10, 11
- Both 32-bit and 64-bit systems
- Home, Pro, and Enterprise editions

## 📜 License

Free to use, modify, and distribute. No warranty provided.

## ⚡ Quick Start for IT Support

```batch
# Save as fix.bat and run as admin
@echo off
netsh winsock reset
netsh int ip reset
ipconfig /flushdns
ipconfig /release
ipconfig /renew
shutdown /r /t 0
