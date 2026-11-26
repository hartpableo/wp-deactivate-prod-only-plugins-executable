# Helper script: Disable prod-only plugins (e.g., caching, analytics, etc.)

I use this when setting up a local WP environment as an executable tool in `~/.local/bin`.

## Set up as executable

Set "execute" permissions:

`chmod +x /absolute/path/to/run.sh`

Set symlink into `~/.local/bin` for convenient execution:

`ln -s /absolute/path/to/run.sh ~/.local/bin/<your-custom-handle-here>`