#!/bin/bash

echo "========================================================"
	echo  "		Welcom to ExifTool."
echo "========================================================"

read -rp "Enter The File Path: " file_path

file_path="${file_path/#\~/$HOME}"
exiftool $file_path
