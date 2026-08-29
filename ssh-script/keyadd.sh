#!/bin/sh

KEY=$(cat)

case "$KEY" in
    ssh-ed25519\ *|ssh-rsa\ *|ecdsa-sha2-*\ *)
        ;;
    *)
        echo "Invalid SSH public key."
        echo "The permitted key types are ssh-ed25519, ssh-rsa, or ecdsa-sha2."
        exit 1
        ;;
esac

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

grep -qxF "$KEY" "$HOME/.ssh/authorized_keys" 2>/dev/null ||
    echo "$KEY" >> "$HOME/.ssh/authorized_keys"

chmod 600 "$HOME/.ssh/authorized_keys"

echo "Key added successfully."
