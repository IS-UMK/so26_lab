#!/bin/bash
#
#
LC_ALL=C
declare -A tpc tcpu tmem

cmd='sort -k 3 -n -r'
dane=$(ps -eo user,uid,pmem,pcpu,comm  | sed 1d  )

# echo "${dane}"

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
