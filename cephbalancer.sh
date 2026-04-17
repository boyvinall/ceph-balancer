#!/bin/bash

## check if ceph is degraded, if so, exit

command="$( ceph health detail | grep PG_DEGRADED )"
if [ -n "$command" ] ; then exit; fi

DUMP_LOCATION="/tmp/cephbalance.sh"


while ! placementoptimizer.py balance --max-pg-moves 400 --ensure-variance-decrease --allow-move-below-target-pgcount > $DUMP_LOCATION; do
    sleep 10 # Wait for 10 second before trying again
done

source $DUMP_LOCATION
rm -rf $DUMP_LOCATION





