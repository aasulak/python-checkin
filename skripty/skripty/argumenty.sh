#!/usr/bin/env bash

#echo "$0"

echo  "\$*"
echo "$*"

for argument in "$*"; do
	echo"$argument"
done


echo "\$@"
echo "$@"

for argument in "$@";do
	echo "$argument"
done




echo "shift"

while [ -n "$*"]
do 
	echo "$1"
	
	case  "$1" in;
		patterns1)
		#comment
		;;

	case  "$1" in;
		patterns2)
		#comment
		;;
	*)
		#default case
		;;
	esac
done
