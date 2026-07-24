# Security

- The installer validates required files, stages a copy, verifies hashes, and only then replaces the active skill.
- Backups are stored outside the discoverable skills directory.
- Uninstall stops by default when the installed skill is modified or unowned.
- `-Force` creates and verifies a recovery backup before destructive removal.
- Review PowerShell scripts and project paths before installation.
- This project provides no absolute security guarantee.

Please do not include secrets or personal data in public issues.
