#!/bin/bash

echo ""
echo "========================================================"
        echo  "         Welcome to ExifTool."
echo "========================================================"
echo ""

Tool="exiftool"

if command -v "$Tool" >/dev/null 2>&1; then
        echo "$Tool is installed. Running....."
        sleep 2
else
        echo "$Tool is not installed. Installing......"

	if command -v  sudo >/dev/null 2>&1; then

        	sudo apt update && sudo apt install  -y libimage-exiftool-perl
	elif [ "$(id -u)" = 0 ]; then
		apt update && apt install -y libimage-exiftool-perl
	else
	echo "Error- Permission denied . Cannot install $Tool without sudo or root. "
	echo "Please install 'linimage-exiftool-perl' manually and run this script again. "
	exit 1
	fi
fi

echo ""
read -rp "Enter The File Path: " file_path
echo ""

file_path="${file_path/#\~/$HOME}"

if [ ! -f "$file_path" ]; then

	echo "File does not exist at '$file_path'."
	exit 1
fi

while true; do

echo ""
echo "-----------------------------------------"
echo  "Please select what you want to show:
-----------------------------------------

1)Location & GPS.
2)Camera & Device Info.
3)Date & Timestamps.
4)Author & Software.
5)Generate Google Map Link.
6)Striping Metadata/Removing Metadata.
7)All.
8)Exit."

echo ""
echo "-----------------------------------------"
read -rp "Enter the choice [1-8]: " show
echo ""
echo "-----------------------------------------"

if [ "$show" != "8" ]; then

	echo ""
	echo "Processing your file. Please wait........."
	echo ""
	sleep 2
fi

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
		lat=$(exiftool -n -s3 -GPSLatitude "$file_path")
		lon=$(exiftool -n -s3 -GPSLongitude "$file_path")
		if [ -z "$lat" ] || [ -z "$lon" ]; then
			echo "No GPS coordinates found to generate a map link."
		else
			echo "Click the link below to open in Google Maps:"
			echo "https://google.com/maps?q=$lat,$lon"
		fi
		;;
	6)
		read -rp "Are you sure you want to remove/wipe all metadata in to a clean copy? (y/n): " confirm
		if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
			exiftool -all= "$file_path" -o "clean_$(basename "$file_path")"
			echo "Metadata wiped! saved as clean_$(basename "$file_path")"
		else
			echo "Operation Cancled."
		fi
		;;

	7)
		result=$(exiftool "$file_path")
		if [ -z "$result" ]; then
			echo "Nothing Found. Please Try Again."
		else
			echo "$result"
		fi
		;;
	8)
		echo "Exiting menu....."
		break
		;;
	*)
		echo "Invalid choice. Please enter the number between 1 and 8."
		;;
esac
done
echo ""
echo "======================================================"
echo "             Thanks for using the tool."
echo "======================================================"
