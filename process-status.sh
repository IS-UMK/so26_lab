#!/bin/bash


dane=$(ps -e -o user,s,pid,tgid,lwp,nlwp,rss,args)
user=""

while getopts ":f:u:" opt
do
   case $opt in
      u) user="$OPTARG"
      ;;
      f) dane=$(cat "$OPTARG") 
      ;;
   esac
done


if [ -n "$user" ]
then
   dane=$(awk -v user=$user '$1 == user {print }' <<< ${dane})
fi

for state in R S T D I Z
do
   awk -v state=$state -v x=0 '$2 == state {x+=$6}END{print state"="x}' <<< "$dane"
done
