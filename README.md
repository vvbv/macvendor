# macvendor

A simple Python 3 tool to identify the vendor of a MAC address using the official IEEE database. Quickly look up MAC address prefixes and retrieve vendor information from your terminal.

## Installation

Run the installer from the repository directory. It chooses the destination based on the effective user.

| Command | Installation | Executable |
| --- | --- | --- |
| `./install.sh` | Current user | `~/.local/bin/macvendor` |
| `sudo ./install.sh` | All users | `/usr/local/bin/macvendor` |

If `~/.local/bin` is missing from your `PATH`, add this line to `~/.zshrc` or `~/.bashrc` and open a new terminal.

```sh
export PATH="$HOME/.local/bin:$PATH"
```

## Usage

From the repository directory, run the Python script directly with `./macvendor` or `python3 macvendor`. Running `bash macvendor` makes Bash interpret Python code as shell commands.

### With the latest vendors list:

```sh
$ macvendor --update B0:EA:BC:00:00:00
```

Downloads use HTTPS by default. Use `--unsafe` to start the download over unencrypted HTTP. The client follows redirects, including redirects to HTTPS.

```sh
$ macvendor --update --unsafe B0:EA:BC:00:00:00
```

### With the last downloaded vendors list:

```sh
$ macvendor --no-update B0:EA:BC:00:00:00
```

### Output Example

```
B0:EA:BC:00:00:00, ASKEY COMPUTER CORP
```

For a shared prefix, the command prints one line per organization in IEEE registry order. It preserves spacing within each name.

```text
08:00:30:00:00:00, NETWORK RESEARCH CORPORATION
08:00:30:00:00:00, ROYAL MELBOURNE INST OF TECH
08:00:30:00:00:00, CERN
```

## Notes

- A local installation copies the bundled list to `~/.macvendors/oui.txt` only if the file is missing.
- A system installation places the bundled list in `/usr/local/share/macvendor/oui.txt`.
- `--update` always writes to the current user's `~/.macvendors/oui.txt`. Run it without `sudo`.
- `--no-update` uses the user's list first, then the system list. It downloads a list only if neither exists.

## License

The macvendor source code is distributed under the [MIT License](LICENSE).
