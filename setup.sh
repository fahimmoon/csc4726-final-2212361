#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"
SALES_GRP="sales${N}"
HR_GRP="hr${N}"

if ! getent group "$SALES_GRP" >/dev/null; then
    groupadd "$SALES_GRP"
fi

if ! getent group "$HR_GRP" >/dev/null; then
    groupadd "$HR_GRP"
fi

for u in "ali${N}" "sara${N}"; do
    if ! id "$u" >/dev/null 2>&1; then
        useradd -m "$u"
    fi
    usermod -aG "$SALES_GRP" "$u"
done

for u in "omar${N}" "zara${N}"; do
    if ! id "$u" >/dev/null 2>&1; then
        useradd -m "$u"
    fi
    usermod -aG "$HR_GRP" "$u"
done

mkdir -p "/srv/$SALES_GRP" "/srv/$HR_GRP"
chown "root:$SALES_GRP" "/srv/$SALES_GRP"
chown "root:$HR_GRP" "/srv/$HR_GRP"
chmod 2770 "/srv/$SALES_GRP" "/srv/$HR_GRP"

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Setup complete for N=$N"
