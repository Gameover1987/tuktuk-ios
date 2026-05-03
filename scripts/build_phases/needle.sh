if [ $ENABLE_PREVIEWS == "NO" -a $ACTION != "indexbuild" ]; then
    $SRCROOT/.tools/Needle/bin/needle generate Demo/TukTuk/Common/Needle+Generated.swift Demo/TukTuk/
else
  echo "Skipping the script"
fi
