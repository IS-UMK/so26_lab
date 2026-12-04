#!/bin/bash
#

function signal_handler
{
   echo "Received signal" $1 $(kill -l $1)
}

for signal in {1..31}
do
   trap "signal_handler $signal" $signal
done

while true
do
   sleep infinity &
   pid=$!
   while kill -0 $pid 2> /dev/null
   do
      wait $pid 
   done
done


