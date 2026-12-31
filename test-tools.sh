#!/usr/bin/env bash
# Opens every theme in its real app and checks that a palette color shows up.
# Run: ./test-tools.sh   Tools you don't have are skipped, but not in CI.
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
export HOME
HOME=$(mktemp -d)
export XDG_CONFIG_HOME=$HOME/.config XDG_CACHE_HOME=$HOME/.cache XDG_STATE_HOME=$HOME/.state XDG_DATA_HOME=$HOME/.data
export COLORTERM=truecolor GIT_CONFIG_GLOBAL=$HOME/.gitconfig GIT_CONFIG_NOSYSTEM=1
unset TMUX BAT_THEME BAT_CONFIG_DIR BAT_CONFIG_PATH BAT_CACHE_PATH DELTA_FEATURES FZF_DEFAULT_OPTS LG_CONFIG_FILE YAZI_CONFIG_HOME
socket=vespertine-test-$$
trap 'tmux -L "$socket" kill-server 2>/dev/null || true; tmux -L "$socket-inner" kill-server 2>/dev/null || true; rm -rf "$HOME"' EXIT
failed=0

has() {
  command -v "$1" >/dev/null && return
  if [ -n "${CI:-}" ]; then
    echo "FAIL $1 is not installed"
    failed=1
  else
    echo "skip $1"
  fi
  return 1
}

# "38;2;R;G;B" (text) or "48;2;R;G;B" (background) of a palette color
color() {
  local hex
  hex=$(nvim --clean --headless -c "lua io.write(dofile('$root/lua/vespertine/palette.lua')['$mode']['$2'])" +qa 2>&1)
  printf '%s;2;%d;%d;%d' "$1" "0x${hex:1:2}" "0x${hex:3:2}" "0x${hex:5:2}"
}

# expect <name> <color code> <command>: run it in a terminal until the color appears
expect() {
  local name="$1 $mode" want=$2 screen=
  tmux -L "$socket" -f /dev/null new-session -d -x 100 -y 30 "$3; sleep 30"
  for _ in $(seq 50); do
    screen=$(tmux -L "$socket" capture-pane -ep 2>/dev/null || true)
    [[ $screen == *"$want"* ]] && break
    sleep 0.1
  done
  if [[ $screen == *"$want"* ]]; then
    echo "ok   $name"
  else
    printf 'FAIL %s: color %s is not on screen:\n%s\n' "$name" "$want" "$(tmux -L "$socket" capture-pane -p)"
    failed=1
  fi
  tmux -L "$socket" kill-server
}

has tmux || exit "$failed"
mkdir -p "$HOME/repo" "$XDG_CONFIG_HOME/bat/themes"
git init -q "$HOME/repo"
echo 'local volume = 10' >"$HOME/repo/radio.lua"
git -C "$HOME/repo" add .
echo 'local volume = 11' >"$HOME/repo/radio.lua"
cp bat/*.tmTheme "$XDG_CONFIG_HOME/bat/themes/"
if has bat; then bat cache --build >/dev/null; fi

for theme in nightdrive:dark daybreak:light; do
  mode=${theme#*:}
  theme=vespertine-${theme%:*}

  tmux -L "$socket-inner" -f "$root/tmux/$theme.conf" new-session -d
  expect tmux "$(color 48 pink)" "TMUX= tmux -L $socket-inner attach"
  tmux -L "$socket-inner" set -g status-right '#[fg=#{@vespertine_teal}]teal'
  expect "tmux colors" "$(color 38 teal)" "TMUX= tmux -L $socket-inner attach"
  tmux -L "$socket-inner" kill-server

  if has bat; then
    expect bat "$(color 38 pink)" "bat --paging=never --color=always --theme=$theme '$HOME/repo/radio.lua'"
  fi

  if has delta && has bat; then
    printf '[include]\n  path = %s\n[delta]\n  features = %s\n' "$root/delta/vespertine.gitconfig" "$theme" >"$GIT_CONFIG_GLOBAL"
    expect delta "$(color 48 diff_add_bg)" "cd '$HOME/repo' && git diff | delta --paging=never"
    expect "delta syntax" "$(color 38 pink)" "cd '$HOME/repo' && git diff | delta --paging=never"
    rm "$GIT_CONFIG_GLOBAL"
  fi

  if has fzf; then
    expect fzf "$(color 48 bg_selection)" "seq 5 | FZF_DEFAULT_OPTS=\"\$(cat '$root/fzf/$theme.opts')\" fzf"
  fi

  if has lazygit; then
    printf 'gui:\n  colorScheme: %s\ndisableStartupPopups: true\n' "$mode" >"$HOME/lazygit.yml"
    expect lazygit "$(color 38 border_focus)" "cd '$HOME/repo' && lazygit --use-config-file='$root/lazygit/vespertine.yml,$HOME/lazygit.yml'"
  fi

  if has yazi; then
    # as theme.toml: yazi only loads a flavor once the terminal reports its background
    mkdir -p "$HOME/yazi"
    cp "yazi/$theme.yazi/flavor.toml" "$HOME/yazi/theme.toml"
    expect yazi "$(color 48 pink)" "YAZI_CONFIG_HOME='$HOME/yazi' yazi '$HOME/repo'"
  fi

  if has wezterm; then
    # no window needed: it reports an error when it can't load the scheme
    name=$([ "$mode" = dark ] && echo Nightdrive || echo Daybreak)
    echo "return { color_scheme = 'vespertine-84: $name', color_scheme_dirs = { '$root/wezterm' } }" >"$HOME/wezterm.lua"
    if output=$(wezterm --config-file "$HOME/wezterm.lua" show-keys 2>&1) && ! grep -qE 'ERROR|WARN' <<<"$output"; then
      echo "ok   wezterm $mode"
    else
      printf 'FAIL wezterm %s:\n%s\n' "$mode" "$(head -20 <<<"$output")"
      failed=1
    fi
  fi
done

python3 - <<'PY' || failed=1
import glob, json, plistlib, re, tomllib

hexcolor = re.compile(r"#[0-9A-Fa-f]{6}")
for f in glob.glob("wezterm/*.toml"):
    colors = tomllib.load(open(f, "rb"))["colors"]
    assert len(colors["ansi"]) == len(colors["brights"]) == 8, f
for f in glob.glob("yazi/*/flavor.toml"):
    tomllib.load(open(f, "rb"))
for f in glob.glob("bat/*.tmTheme") + glob.glob("yazi/*/tmtheme.xml"):
    plistlib.load(open(f, "rb"))
for f in glob.glob("ghostty/*"):
    lines = open(f).read().splitlines()
    assert len(lines) == 22, f
    for line in lines:
        assert re.fullmatch(r"([a-z-]+ = |palette = \d+=)" + hexcolor.pattern, line), f"{f}: {line}"
manifest = json.load(open("manifest.json"))  # Obsidian needs it in the root
assert {"name", "author", "minAppVersion"} <= manifest.keys()
assert re.fullmatch(r"\d+\.\d+\.\d+", manifest["version"]), "manifest.json: the version must look like 1.0.0"
css = re.sub(r"/\*.*?\*/", "", open("obsidian/theme.css").read(), flags=re.S)
for rule in filter(str.strip, css.split("}")):
    selector, body = rule.split("{")
    for line in filter(None, map(str.strip, body.splitlines())):
        assert re.fullmatch(r"[a-z0-9-]+: [^:;{}]+;", line), f"obsidian/theme.css: {line}"
print("ok   file formats")
PY

exit "$failed"
