if [ $ENABLE_PREVIEWS == "NO" -a $ACTION != "indexbuild" ]; then
    cd .tools/SwiftFormat
    $SRCROOT/.tools/swiftformat/swiftformat $SRCROOT
else
  echo "Skipping the script"
fi
