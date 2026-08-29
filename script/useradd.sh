#!/bin/bash

set -e

USERNAME="$1"

if [ -z "$USERNAME" ]; then
    echo "Usage: $0 <username>"
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "root権限で実行してください"
    exit 1
fi

# このスクリプトが置かれているディレクトリ
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
USERADD_LIST="$SCRIPT_DIR/useradd-list"

# ユーザーが存在しない場合のみ作成
if ! id "$USERNAME" &>/dev/null; then
    useradd -m -s /bin/bash "$USERNAME"
fi

SSH_DIR="/home/$USERNAME/.ssh"
AUTHORIZED_KEYS="$SSH_DIR/authorized_keys"

mkdir -p "$SSH_DIR"
touch "$AUTHORIZED_KEYS"

# 所有者
chown -R "$USERNAME:$USERNAME" "$SSH_DIR"

# SSHが要求する適切な権限
chmod 700 "$SSH_DIR"
chmod 600 "$AUTHORIZED_KEYS"

# パスワードを設定
passwd "$USERNAME"

# 実行されたユーザー名を記録
echo "$USERNAME" >> "$USERADD_LIST"
