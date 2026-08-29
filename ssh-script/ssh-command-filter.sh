#!/bin/sh

case "$SSH_ORIGINAL_COMMAND" in
    "")
        echo "This server is dedicated to SSH ProxyJump."
        exit 1
        ;;

    keyadd)
        exec /usr/local/bin/keyadd.sh
        ;;

    *)
        echo "Unknown command!"
        exit 1
        ;;
esac
