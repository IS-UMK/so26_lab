#!/bin/bash

function zombie
{
   sleep 1
}

function create_zombies 
{
   n=$1
   
   for i in  $(seq $n)
   do
      zombie &
   done

   wait 
}

create_zombies ${1-10} &

sleep 0.1
pid=$!

kill -n 19 $pid

sleep 10
