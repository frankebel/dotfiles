#!/bin/sh
# Waybar JSON: next timed calendar event today as text,
# all remaining ones as tooltip; nothing if none.

khal list now eod -df '' -f '{start-time}|{end-time}|{cancelled}|{title}' |
    jq -Rnc '
        [inputs | split("|") | select(.[0] != "" and .[2] == "") # skip all-day and cancelled events
            | {start: .[0], end: .[1], title: (.[3:] | join("|"))}]
        | select(length > 0)
        | {text: "\(.[0].start) \(.[0].title)",
           tooltip: (map("\(.start)–\(.end) \(.title)") | join("\n"))}'
