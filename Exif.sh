#!/bin/bash

echo "========================================================"
        echo  "         Welcom to ExifTool."
echo "========================================================"


Tool="exiftool"

if command -v "$Tool" >/dev/null 2>&1; then
        echo "$Tool is installed. Running....."
        sleep 2
else
        echo "$Tool is not installed. Installing......"
        sudo apt update && sudo apt install  -y libimage-exiftool-perl
fi

read -rp "Enter The File Path: " file_path
file_path="${file_path/#\~/$HOME}"

echo  "Please select what you want to show:

1)Location & GPS.
2)Camera & Device Info.
3)Date & Timestamps.
4)Author & Software.
5)All."

read show

echo "Processing your file. Please waite........."

sleep 3

case $show in

        1)
                result=$(exiftool "$file_path"  | grep -iE "GPS|Latitude|Longitude|Altitude|Location")
		if [ -z "$result" ]; then
			echo "No result found about Location & GPS."
		else
			echo "$result"
		fi
                ;;

        2)
                result=$(exiftool "$file_path" | grep -iE "Make|Model|Lens|Serial|Device")
		if [ -z "$result" ]; then
			echo "No result found about Camera & Device Info."
		else
			echo "$result"
		fi
                ;;
        3)
                result=$(exiftool "$file_path" | grep -iE "Date|time|Create|Modify")
		if [ -z "$result" ]; then
			echo "No result found about Date & Timestamps."
		else
			echo "$result"
		fi
                ;;
        4)
                result=$(exiftool "$file_path" | grep -iE "Author|Creator|Artist|Copyright|Software|Owner")
		if [ -z "$result" ]; then
			echo "No result found about Author & Software."
		else
			echo "$result"
		fi
                ;;
	5)
		result=$(exiftool "$file_path")
		if [ -z "$result" ]; then
			echo "Nothing Found. Please Try Againe."
		else
			echo "$result"
		fi
		;;
esac

echo "======================================================"
echo "             Thanks for using the tool."
echo "======================================================"
