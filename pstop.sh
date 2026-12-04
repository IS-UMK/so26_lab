#!/bin/bash

dane=$(ps -eo user,uid,pmem,pcpu,comm  | sed 1d  )
cmd="sort -k $sort_key -n -r"
declare -A tpc tcpu tmem

export LC_ALL=C

while getopts ":f:" opt; do
  case $opt in
    f) dane=$(sed 1d "$OPTARG")  ;;
    *) echo "Invalid option: -$OPTARG" ;;
  esac
done

while read name uid pmem pcpu comm
do
   let tpc[$name]++
   tcpu[$name]=$(echo "scale=1; ${tcpu[$name]:-0.0} + $pcpu" | bc)
   tmem[$name]=$(echo "scale=1; ${tmem[$name]:-0.0} + $pcpu" | bc)
done  <<< "${dane}"

for user in ${!tpc[*]}
do
   echo $user ${tpc[$user]} ${tcpu[$user]} ${tmem[$user]}
done  | $cmd
