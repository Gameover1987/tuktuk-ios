MAKEFLAGS += --silent
export SRCROOT := $(dir $(abspath $(firstword $(MAKEFILE_LIST))))

XCODE_USER_TEMPLATES_DIR=~/Library/Developer/Xcode/Templates
TEMPLATES_DIR=Templates/Xcode/TukTukTemplates

TUKTUK_TEMPLATES_DIR=TukTukTemplates

#
# Команда первого запуска проекта
#

init:
	bundle install
	make go

#
# Генерирует проект
#

gen:
	echo "Установка инструментов"
	make niceInstall

	echo "🔨 Генерация проекта"
	.tools/tuist/tuist generate --no-open

#
# Генерирует проект и открывает его
#

go:
	echo "🛠 Закрытие Xcode"
	@-killall Xcode
 
	make gen

	echo "🚀 Запуск проекта"
	open TukTuk.xcodeproj

#
# Устанавливает бинарники, определенные в .nice.toml
#

niceInstall:
	./.tools/nice/nice install

#
# Чистит DerivedData проекта
#

dd:
	echo "🧹 Очистка DerivedData"
	DERIVED_DATA_PATH=$(shell (xcodebuild -showBuildSettings | grep -m 1 "BUILD_DIR" | grep -o "\/.*" | sed 's|/Build/Products||')); \
    rm -rf $$DERIVED_DATA_PATH
