# Demo

Create GIFs from shell script demos using [demo-magic](https://github.com/paxtonhare/demo-magic), [asciinema](https://github.com/asciinema/asciinema), and [agg](https://github.com/asciinema/agg).

- [demo-magic](https://github.com/paxtonhare/demo-magic) - simulates typing and executing commands in a terminal
- [asciinema](https://github.com/asciinema/asciinema) - records terminal sessions to `.cast` files
- [agg](https://github.com/asciinema/agg) - converts asciinema recordings to GIFs
- [pv](https://codeberg.org/ivarch/pv) - pipe viewer used by demo-magic to simulate typing speed

## Setup

1. Clone the repo with submodules:

    ```bash
    git clone --recurse-submodules https://github.com/aljohri/demo-maker.git
    ```

2. Install `mise` and activate it in your shell (https://mise.jdx.dev/getting-started.html):

    ```bash
    curl https://mise.run | sh
    ```

    Then add `mise activate` to your shell profile (e.g. `~/.bashrc` or `~/.zshrc`):

    ```bash
    # bash
    echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc

    # zsh
    echo 'eval "$(~/.local/bin/mise activate zsh)"' >> ~/.zshrc

    # fish
    echo '~/.local/bin/mise activate fish | source' >> ~/.config/fish/config.fish
    ```

    Restart your shell after adding this.

3. Install dependencies ([asciinema](https://github.com/asciinema/asciinema), [agg](https://github.com/asciinema/agg), [pv](https://codeberg.org/ivarch/pv)):

    ```bash
    mise install
    ```

4. Initialize the [demo-magic](https://github.com/paxtonhare/demo-magic) submodule (only needed if you didn't use `--recurse-submodules` when cloning):

    ```bash
    git submodule update --init
    ```

## Usage

1. Edit `demo.sh` to run the commands you want to demo.

2. Record it with asciinema:

```bash
asciinema rec demo.cast --overwrite -c ./demo.sh
```

3. Convert to GIF with agg:

```bash
agg demo.cast demo.gif
```
