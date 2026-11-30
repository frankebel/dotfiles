#!/bin/sh
# Information about new, unread mail.

# count unread mail (no Seen flag) for each account;
# `mail_notify` moves it from new/ to cur/
MAILDIR="$XDG_DATA_HOME/isync"
M1="$(find "$MAILDIR/mailbox/INBOX/new" "$MAILDIR/mailbox/INBOX/cur" -type f ! -name '*:2,*S*' | wc -l)"
M2="$(find "$MAILDIR/tuw/INBOX/new" "$MAILDIR/tuw/INBOX/cur" -type f ! -name '*:2,*S*' | wc -l)"
text="$M1 $M2"

# check if widget should be active, otherwise empty string
Mtot="$((M1 + M2))"
[ "$Mtot" -eq 0 ] || printf '%s\n' "$text"
