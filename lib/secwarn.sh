#!/bin/sh
set -eu
# The cursor file makes a restart continue from where the last run stopped.
# Without one, -f alone would start from the last ten entries: a restart would
# report those again and a start late in the boot would miss the earlier ones.
journalctl -b -f -n all -p4..4 -q --cursor-file="$STATE_DIRECTORY"/cursor | sec --debug=4 --syslog=local0 --conf=/etc/sec.d/warn.sec --notail --input=- --intevents
