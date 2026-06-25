# PowerShell Chinese Encoding Fix

One-click fix for Chinese character garbled display (mojibake) in Windows PowerShell.

## Problem

On Chinese Windows systems, PowerShell often displays Chinese characters as garbled text because:

- System ACP/OEMCP defaults to 936 (GBK)
- `[Console]::InputEncoding` and `$OutputEncoding` are not set to UTF-8
- Console code page is 936 instead of 65001 (UTF-8)

## What This Script Does

1. **Sets system locale to UTF-8** - Changes registry `ACP`/`OEMCP` from 936 to 65001
2. **Writes PowerShell Profile** - Adds UTF-8 encoding settings to `$PROFILE`
3. **Sets console font** - Configures Consolas font for proper CJK rendering
4. **Supports PowerShell 7** - Also writes profile for `pwsh` if installed

## Usage

1. **Right-click** `fix-chinese-encoding.bat` and select **"Run as administrator"**
2. Wait for the script to complete
3. **Restart your computer** (required for registry changes to take effect)

## Requirements

- Windows 10 / 11
- Administrator privileges

## License

MIT
