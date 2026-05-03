if [ $ENABLE_PREVIEWS == "NO" -a $ACTION != "indexbuild" ]; then
    ${SRCROOT}/.tools/SwiftLint/swiftlint lint --config ${SRCROOT}/.swiftlint.yml
    ${SRCROOT}/.tools/SwiftLint/swiftlint lint --config ${SRCROOT}/.swiftlint_tests.yml
else
  echo "Skipping the script"
fi
