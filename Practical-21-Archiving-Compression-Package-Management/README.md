# Practical 21 — Archiving, Compression and Package Management in Linux (tar, gzip, gunzip, zip, unzip, apt, dpkg)

## Objective
Create and extract archives, compress files and manage software packages.

## Theory
- **Archiving** combines many files into one file (`tar`).
- **Compression** reduces file size (`gzip`, `zip`).
- **Package management** installs, updates and removes software (`apt` for repositories, `dpkg` for `.deb` files).

## Commands
| Command | Purpose |
|---|---|
| `tar -cvf a.tar dir/` | create an archive |
| `tar -tvf a.tar` | list contents |
| `tar -xvf a.tar` | extract |
| `tar -czvf a.tar.gz dir/` / `tar -xzvf a.tar.gz` | create / extract gzip-compressed tar |
| `gzip file` / `gunzip file.gz` | compress / decompress a single file |
| `zip -r a.zip dir/` / `unzip a.zip` | create / extract a zip archive |
| `sudo apt update` | refresh the package list |
| `sudo apt install pkg` / `sudo apt remove pkg` | install / remove a package |
| `apt search`, `apt show pkg`, `apt list --installed` | find and inspect packages |
| `dpkg -l`, `dpkg -L pkg`, `dpkg -s pkg` | list packages / files of a package / status |
| `sudo dpkg -i file.deb` | install a local `.deb` file |

## Files
- `archive_demo.sh` — archiving and compression demo (works offline).
- `package_commands.sh` — package-management commands (`apt install/remove` need `sudo` and Internet, so they are listed as comments).

## How to run
```bash
chmod +x archive_demo.sh package_commands.sh
./archive_demo.sh
./package_commands.sh
```

## Result
Files were archived, compressed and extracted, and software packages were queried and managed using apt and dpkg.
