# movienator

A tiny, keyboard-driven movie tracker for your terminal. Search movies on
[TMDB](https://www.themoviedb.org/), keep a watchlist, and mark what you've
watched, all without touching the mouse.

```
 movienator  ▸ All                                          ○ 5  ◐ 1  ● 12   ocean
╭─ Library ────╮╭─ All (18) ────────────────────────╮╭─ Details ────────────────────╮
│ ◆ All     18 ││   TITLE                YEAR TMDB MINE││ Inception                    │
│ ○ Pending  5 ││ ○ Inception            2010  8.4    –││ 2010 · ○ pending             │
│ ◐ Watching 1 ││ ◐ Dune: Part Two       2024  8.2    –││ TMDB 8.4                     │
│ ● Completed12││ ● Parasite             2019  8.5  9.2││                              │
│              ││ ● Spirited Away       2001  8.5   10││ A thief who steals corporate │
│ avg ★ 8.7    ││                                      ││ secrets through dream-…      │
╰──────────────╯╰──────────────────────────────────────╯╰──────────────────────────────╯
 / search  p w c status  r rate  n note  f filter  d delete  t theme  ? help  q quit
```

## Features

- **Three-pane layout**: library filters, movie list and details
- **TMDB search** with one-key adding (`enter` = pending, `c` = already watched)
- **Statuses**: pending, watching, completed
- **Your own rating** from 1 to 10, decimals allowed (`6.3`), next to the TMDB score
- **Watched date** as `DD/MM/YYYY`, or just `MM/YYYY` or the year when you don't remember exactly
- **Rewatch history**: every rewatch is saved with its own date and shown as `↻2` in the list; open the full history to fix or delete any entry
- **Rewatch plan**: mark a completed movie to rewatch someday, or on a date; find them under *Rewatch plan* in the sidebar
- **14 sort orders**: best or lowest rated, recently added or watched, title, release year, TMDB score, most rewatched, rewatch plan
- **Notes** on any movie, **live text filter**, **4 themes**
- **Lightweight**: one Python file, standard library only, data in a single SQLite file
- Adapts to small terminals (panes hide automatically)

## Install

Needs **Python 3.8+** (with `curses`, which ships with Python on Linux and macOS).
Works on Arch, Debian/Ubuntu, Fedora, openSUSE, Alpine, and others.

**One line** (installs to `/usr/local/bin`, so `movienator` works in every terminal):

```sh
curl -fsSL https://raw.githubusercontent.com/norbertvajko/movienator/main/install.sh | sh
```

**Or clone it:**

```sh
git clone https://github.com/norbertvajko/movienator
cd movienator
./install.sh            # system-wide (sudo)
./install.sh --user     # just for you, no root (~/.local/bin)
```

**Or just try it without installing:**

```sh
python3 movienator
```

Uninstall: `./install.sh --uninstall` (your movie data is kept).

## First run

1. Get a free API key at <https://www.themoviedb.org/settings/api>
2. Run `movienator`, press `@`, paste the key
3. Press `/` and search for a movie

The key can also be provided as the `TMDB_API_KEY` environment variable. Both the
v3 API key and the v4 read-access token work.

## Keys

| Key | Action |
|---|---|
| `j` `k` / `↑` `↓` | Move |
| `g` `G` | Top / bottom |
| `ctrl-d` `ctrl-u` | Half page down / up |
| `h` `l` / `tab` | Switch between sidebar and list |
| `1`–`5` | Filter: all, pending, watching, completed, rewatch plan |
| `/` | Search TMDB (`enter` add as pending, `c` add as completed, `esc` close) |
| `p` `w` `c` | Mark pending / watching / completed |
| `e` | Edit everything: status, rating, watched date, note |
| `R` | Add a rewatch (with its own date; empty = today) |
| `P` | Plan a rewatch of a completed movie (date, or empty = someday) |
| `H` | Full rewatch history: add, edit a date, delete a mistake |
| `s` | Sort picker (13 ways, remembered between runs) |
| `r` | Rate 1-10 (decimals ok; `0` clears) |
| `n` | Edit note |
| `d` | Delete (asks for confirmation) |
| `f` / `esc` | Filter by title / clear filter |
| `enter` | Open details (on narrow terminals) |
| `t` | Cycle theme (`ocean`, `forest`, `sunset`, `mono`) |
| `@` | Set TMDB API key |
| `?` | Help |
| `q` | Quit |

## Where things are stored

| What | Where |
|---|---|
| Movies | `~/.local/share/movienator/movienator.db` (SQLite) |
| Settings (theme, TMDB key) | `~/.config/movienator/config.json` |

Use `movienator --db FILE` (or the `MOVIENATOR_DB` variable) to keep the database
somewhere else, for example in a synced folder. Respects `XDG_DATA_HOME` and
`XDG_CONFIG_HOME`.

## Tips

- Use a terminal font that includes `○ ◐ ● ╭ ─` (kitty, alacritty, foot, ghostty and
  most Nerd Fonts do).
- Colors follow your terminal's palette; press `t` to find a theme you like.
- Back up your list by copying the `.db` file.

## License

[MIT](LICENSE)

This product uses the TMDB API but is not endorsed or certified by TMDB.
