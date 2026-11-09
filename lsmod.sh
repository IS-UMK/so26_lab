#!/bin/bash

if [ $# -eq 0 ] 
then
   lsmod | sed 1d | while read nazwa rozmiar reszta 
   do
      jednostka=B
      if [ $rozmiar -gt 1024 ]
      then
         jednostka=kB
         rozmiar=$((rozmiar / 1024 ))
      fi
      if [ $rozmiar -gt 1024 ]
      then
         jednostka=MB
         rozmiar=$((rozmiar / 1024 ))
      fi
      if [ $rozmiar -gt 1024 ]
      then
         jednostka=GB
         rozmiar=$((rozmiar / 1024 ))
      fi
      printf "%-30s  %5d %s\n" $nazwa $rozmiar $jednostka
   done | sort
else
   echo "name: $1"
   echo "description: $(modinfo -d $1)"
   echo "file:   $(modinfo -n $1)"
  
   katalog="/sys/module/$1/parameters/"
   if [ -d "$katalog" ]
   then
      pliki=$(ls "$katalog")

      for plik in $pliki
      do
         [ -r "$katalog/$plik" ] && echo "${plik}: $(head -n 1 $katalog/$plik)"
      done
   fi
fi
