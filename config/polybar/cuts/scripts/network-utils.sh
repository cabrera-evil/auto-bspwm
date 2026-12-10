#!/usr/bin/env bash
# Usage:
#   network-utils.sh <iface> <name> <icon>   print bar label (IP masked when mask is on)
#   network-utils.sh toggle-mask             toggle IP masking
#   network-utils.sh copy [iface]            copy IP to clipboard (rofi picker when several)

set -euo pipefail

mask_file="${XDG_RUNTIME_DIR:-/tmp}/polybar-ip-mask"

get_ip() {
	ip -o -4 addr show up dev "$1" scope global 2>/dev/null | awk 'NR == 1 {print $4}' | cut -d/ -f1 || true
}

case "${1:-}" in
	toggle-mask)
		if [[ -e "$mask_file" ]]; then rm -f "$mask_file"; else touch "$mask_file"; fi
		exit 0
		;;
	copy)
		if [[ -n "${2:-}" ]]; then
			ip_addr="$(get_ip "$2")"
		else
			# Physical-ish interfaces plus VPNs; skip docker/virbr/k8s bridges.
			mapfile -t lines < <(ip -o -4 addr show up scope global | awk '$2 !~ /^(docker|virbr|cni|flannel|br-|veth)/ {split($4, a, "/"); print $2 " " a[1]}')
			[[ ${#lines[@]} -gt 0 ]] || exit 1
			if [[ ${#lines[@]} -eq 1 ]]; then
				pick="${lines[0]}"
			else
				pick="$(printf '%s\n' "${lines[@]}" | rofi -dmenu -p 'Copy IP' -theme ~/.config/polybar/cuts/scripts/rofi/launcher.rasi)"
			fi
			ip_addr="${pick##* }"
		fi
		[[ -n "$ip_addr" ]] || exit 1
		printf '%s' "$ip_addr" | xclip -selection clipboard
		notify-send -t 2000 "IP copied" "$ip_addr" 2>/dev/null || true
		exit 0
		;;
esac

interface="${1:-}"
name="${2:?network name is required}"
icon="${3:?icon is required}"

# Interface may be empty when the machine has no device of that type.
ip_addr=""
[[ -n "$interface" ]] && ip_addr="$(get_ip "$interface")"

# Do not reserve bar space for interfaces that are absent, down, or unaddressed.
if [[ -n "$ip_addr" ]]; then
	[[ -e "$mask_file" ]] && ip_addr="•••.•••.•••.•••"
	printf '%s %s@%s\n' "$icon" "$name" "$ip_addr"
else
	# Polybar needs an empty line to replace a previous custom-script value.
	printf '\n'
fi
