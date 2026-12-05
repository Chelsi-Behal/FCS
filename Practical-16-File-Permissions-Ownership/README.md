# Practical 16 — Linux File Permissions and Ownership Management (chmod, chown, chgrp, umask)

## Objective
Understand permission bits and ownership of files and change them with `chmod`, `chown`, `chgrp` and `umask`.

## Theory
`ls -l` shows e.g. `-rwxr-xr--`: the first character is the type, then three triplets for **owner**, **group** and **others**.

| Permission | Letter | Number |
|---|---|---|
| read | `r` | 4 |
| write | `w` | 2 |
| execute | `x` | 1 |

Example: `755` = `rwxr-xr-x`, `644` = `rw-r--r--`.

## Commands
| Command | Purpose |
|---|---|
| `chmod 755 file` / `chmod u+x file` / `chmod go-w file` | change permissions (numeric / symbolic) |
| `chown user file` | change the owner (needs `sudo`) |
| `chgrp group file` | change the group |
| `umask` / `umask 027` | show / set the default permission mask |

Default permissions = 666 (files) or 777 (directories) minus the umask.

## Files
- `permissions_demo.sh` — runs the demonstration. `chown` to another user needs root, so the script shows it as a comment and demonstrates `chgrp` with your own group.

## How to run
```bash
chmod +x permissions_demo.sh
./permissions_demo.sh
```

## Result
File permissions and ownership were displayed and changed using chmod, chgrp and umask.
