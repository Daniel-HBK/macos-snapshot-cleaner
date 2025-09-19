# macOS Snapshot Cleaner 🧹

A simple bash script to clean up local Time Machine snapshots on macOS and free up disk space.

## 🎯 What it does

This script automatically finds and deletes local Time Machine snapshots, showing you exactly how much disk space is freed with each deletion. Perfect for when your Mac is running low on storage space.

## 🚀 Quick Start

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/macos-snapshot-cleaner.git
   cd macos-snapshot-cleaner
   ```

2. **Make the script executable:**
   ```bash
   chmod +x clean_snapshots.sh
   ```

3. **Run the script:**
   ```bash
   ./clean_snapshots.sh
   ```

## 📋 Prerequisites

- macOS (any version with Time Machine)
- Administrator privileges (script will prompt for sudo password)
- Terminal access

## 🔍 What you'll see

The script provides clear feedback during execution:

```
🧠 Starting local snapshots cleanup...
--------------------------------------
🔍 Snapshot: 2024-01-15-123456
🧹 Freed: 2048 MB
------------------------
🔍 Snapshot: 2024-01-14-087432
🧹 Freed: 1536 MB
------------------------
✅ All done. Total freed: 3584 MB
```

## ⚠️ Important Notes

- **Requires sudo privileges**: The script needs administrator access to delete snapshots
- **Cannot be undone**: Once snapshots are deleted, they cannot be recovered
- **Time Machine backups remain intact**: This only removes local snapshots, not your actual Time Machine backups
- **Safe to run**: Local snapshots are temporary and will be recreated as needed

## 🤔 When to use this

- Your startup disk is running low on space
- You see "System Data" taking up significant storage
- Time Machine is creating many local snapshots
- You need to free up space quickly

## 🛠️ How it works

1. Lists all local Time Machine snapshots using `tmutil listlocalsnapshots`
2. Measures disk space before deletion
3. Deletes each snapshot individually using `tmutil deletelocalsnapshots`
4. Measures disk space after deletion
5. Calculates and displays the space freed

## 📱 Alternative GUI Options

If you prefer a graphical interface, you can also manage snapshots through:
- **System Settings** → **General** → **Storage** → **Recommendations**
- Third-party apps like DaisyDisk or GrandPerspective

## 🐛 Troubleshooting

**Script says "No local snapshots found"**
- This is normal if Time Machine hasn't created local snapshots recently
- Local snapshots are only created when your backup disk isn't available

**Permission denied errors**
- Make sure you're running the script with `./clean_snapshots.sh`
- Ensure the script has execute permissions: `chmod +x clean_snapshots.sh`

**Script hangs or takes a long time**
- Large snapshots can take time to delete
- The script includes a 2-second delay between operations for accuracy

## 🤝 Contributing

Feel free to submit issues, fork the repository, and create pull requests for any improvements.

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## ⭐ Show your support

If this script helped free up space on your Mac, give it a star! ⭐

---

**Disclaimer**: Always ensure you have proper backups before running disk cleanup utilities. While this script only removes local snapshots (which are temporary), it's good practice to verify your Time Machine backups are working properly.