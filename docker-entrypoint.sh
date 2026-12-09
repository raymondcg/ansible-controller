#!/bin/sh
set -e

# Host .ssh mount is optional (password auth via --ask-pass does not need it).
if [ -d /tmp/.ssh ]; then
	cp -R /tmp/.ssh /root/.ssh
	chmod 700 /root/.ssh

	# Public keys
	for key in /root/.ssh/*.pub; do
		[ -f "$key" ] || continue
		chmod 644 "$key"
	done

	# Private keys (common names and anything that is not .pub)
	for key in /root/.ssh/id_rsa /root/.ssh/id_ed25519 /root/.ssh/id_ecdsa /root/.ssh/id_dsa; do
		if [ -f "$key" ]; then
			chmod 600 "$key"
		fi
	done

	for key in /root/.ssh/*; do
		[ -f "$key" ] || continue
		case "$key" in
			*.pub|*/config|*/known_hosts|*/known_hosts.old|*/authorized_keys) continue ;;
		esac
		chmod 600 "$key" 2>/dev/null || true
	done

	if [ -f /root/.ssh/config ]; then
		chmod 600 /root/.ssh/config
	fi
fi

exec "$@"
