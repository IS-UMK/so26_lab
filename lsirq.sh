#!/bin/bash

plik=/proc/interrupts

cmd=cat
while getopts ":sf:" opt
do
  case $opt in
    s)  cmd='sort -k 1 -n -r'
       ;;
    f) plik="$OPTARG" 
       ;;
    \?) echo "Nieznana opcja: -$OPTARG" >&2
       ;;
  esac
done

shift $((OPTIND -1))

# echo plik=$plik
# echo cmd=$cmd
# echo '$*'=$*
# echo '$#'=$#

ncpu=$(head -n 1  "$plik" | wc -w)

while read -a linia
do
   if [[ ${linia[0]} =~ [0-9]+: ]]
   then
      let nirq=0
      for x in ${linia[*]:1:ncpu}
      do
         let nirq+=$x
      done

      name=${linia[*]:ncpu+3}
      irg=${linia[0]%:}
      printf "%-10d %-3d %s\n" "$nirq" "$irg" "$name"
   fi
done < "$plik" | $cmd

loc=$(grep LOC: $plik) 

read -a linia <<< "${loc}"
let nirq=0
for x in ${linia[*]:1:ncpu}
do
   let nirq+=$x
done

printf "%-10d Local timer interrupts\n" "$nirq"







