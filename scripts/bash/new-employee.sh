#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

if [[ $# != 1 || ! $1 =~ ^[a-z][a-z0-9]{1,12}$ ]]; then
    echo 'Use a staff ID with 2-13 lowercase letters or digits, starting with a letter.' >&2
    exit 2
fi
if (( EUID != 0 )); then
    echo 'Run this script with sudo on the Ubuntu lab VM.' >&2
    exit 1
fi

login="bilim-$1"
group=bilim-staff
folder="/home/$login"
marker='Bilim lab employee'

exec 9>/run/bilim-onboarding.lock
flock -x 9
created=false
if getent passwd "$login" >/dev/null; then
    record=$(getent -s files passwd "$login")
    IFS=: read -r name _ uid gid comment home shell <<< "$record"
    if [[ $comment != "$marker" || $home != "$folder" || $(id -gn "$login") != "$group" ]]; then
        echo "Refusing to change an unrelated account: $login" >&2
        exit 1
    fi
    # Never reset a previously locked or passwordless account on a retry.
    status=$(passwd -S "$login" | awk '{print $2}')
    if [[ $status != P ]]; then
        echo "Existing $login has password status '$status'. Stop for administrator review." >&2
        exit 1
    fi
else
    if [[ -e $folder || -L $folder ]]; then
        echo "Existing home without a matching account: $folder" >&2
        exit 1
    fi
    if ! getent group "$group" >/dev/null; then
        groupadd "$group"
    fi
    useradd -m -d "$folder" -g "$group" -s /bin/bash -c "$marker" "$login"
    created=true
fi

if [[ -L $folder || ( -e $folder && ! -d $folder ) ]]; then
    echo "Unexpected home path: $folder" >&2
    exit 1
fi
if [[ ! -d $folder ]]; then
    install -d -m 0700 -o "$login" -g "$group" "$folder"
fi
if [[ $(stat -c %U "$folder") != "$login" ]]; then
    echo "Unexpected owner of $folder" >&2
    exit 1
fi
chmod 0700 "$folder"
if [[ $created == true ]]; then
    echo "Set the initial Ubuntu password for $login."
    passwd "$login"
fi
id "$login"
stat -c '%n %U %G %a' "$folder"
