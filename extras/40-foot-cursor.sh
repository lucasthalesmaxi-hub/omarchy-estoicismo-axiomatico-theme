#!/bin/bash
# 40-foot-cursor.sh — respeita a chave `cursor` do tema em terminais foot já abertos.
#
# O Omarchy 4.6 resolve cursor = bright_foreground no omarchy-theme-color e no
# OSC 12, ignorando a chave `cursor` do colors.toml. O foot.ini do tema já cobre
# terminais novos; este hook reaplica a cor explícita nos que já estão rodando,
# depois do omarchy-theme-set-foot nativo.
set -u

theme_dir="$HOME/.local/state/omarchy/current/theme"
colors="$theme_dir/colors.toml"
[[ -r $colors ]] || exit 0

cursor=$(sed -nE 's/^[[:space:]]*cursor[[:space:]]*=[[:space:]]*"?(#[0-9a-fA-F]{6})"?.*/\1/p' "$colors" | head -n1)
[[ -n $cursor ]] || exit 0

osc=$(printf '\033]12;%s\007' "$cursor")
foot_pids=$(pgrep -x foot) || exit 0
declare -A seen=()

for pid in $foot_pids; do
  found=false
  for fdinfo in "/proc/$pid/fdinfo"/*; do
    [[ -r $fdinfo ]] || continue
    while IFS=$' \t:' read -r key value _; do
      if [[ $key == "tty-index" && $value =~ ^[0-9]+$ ]]; then
        tty="/dev/pts/$value"
        [[ -n ${seen[$tty]:-} ]] && continue
        seen[$tty]=1
        { printf '%s' "$osc" >"$tty"; } 2>/dev/null || true
        found=true
      fi
    done <"$fdinfo"
  done
  [[ $found == true ]] && continue

  children="/proc/$pid/task/$pid/children"
  if [[ -e $children ]]; then
    { child_pids=$(<"$children"); } 2>/dev/null || child_pids=""
  else
    child_pids=$(pgrep -P "$pid" 2>/dev/null || true)
  fi
  for child in $child_pids; do
    for fd in 1 0 2; do
      tty=$(readlink "/proc/$child/fd/$fd" 2>/dev/null) || continue
      [[ $tty == /dev/pts/* ]] || continue
      [[ -n ${seen[$tty]:-} ]] && continue
      seen[$tty]=1
      { printf '%s' "$osc" >"$tty"; } 2>/dev/null || true
    done
  done
done
