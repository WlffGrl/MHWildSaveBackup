#!/usr/bin/bash
#Steam Directory
SteamUserDir="$HOME/.steam/steam/userdata"

#MHWild save Directory
SourceDir="$SteamUserDir/1014135610/2246340/remote/"

#Target Directory for backup
TargetDir="/mnt/deltaron/DocumentStorage/Dropbox/MHWild-Save-Backup/backup_$(date '+%Y-%m-%d_%H-%M-%S')"

#Date Checker
LastRunFile="$HOME/.mhw_last_backup_date"

#Logic
Today=$(date '+%Y-%m-%d')
LastRun=$(cat "$LastRunFile" 2>/dev/null)

if [ "$Today" == "$LastRun" ]; then
  echo "Already backed up today."
else
  echo "Performing backup."
  #mkdir -p "$TargetDir"
  #cp -r "$SourceDir"/. "$TargetDir"
  tar -czf "${TargetDir}.tar.gz" -C "$SourceDir" .

  # Update the date file so it doesn't run again until tomorrow
  echo "$Today" >"$LastRunFile"
  echo "Backup complete."
fi

%command%
