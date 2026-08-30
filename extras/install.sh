#!/usr/bin/env bash

set -e

echo "================================"
echo " WiFiOTA installer"
echo "================================"
echo

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$SCRIPT_DIR/platform.local.txt"

# --------------------------------------------------
# Detect Arduino data directory
# --------------------------------------------------

case "$(uname -s)" in
    Darwin)
        ARDUINO_DATA="$HOME/Library/Arduino15"
        ;;
    Linux)
        ARDUINO_DATA="$HOME/.arduino15"
        ;;
    *)
        echo "Error: Unsupported operating system."
        echo "Use install.ps1 on Windows."
        exit 1
        ;;
esac

echo "Arduino data directory:"
echo "  $ARDUINO_DATA"
echo

if [[ ! -d "$ARDUINO_DATA" ]]; then
    echo "Error: Arduino data directory not found."
    echo
    echo "Start Arduino IDE and install the Arduino UNO R4 board package first."
    exit 1
fi

# --------------------------------------------------
# Find Renesas core
# --------------------------------------------------

CORE_ROOT="$ARDUINO_DATA/packages/arduino/hardware/renesas_uno"

if [[ ! -d "$CORE_ROOT" ]]; then
    echo "Error: Arduino Renesas core not found."
    echo
    echo "Expected:"
    echo "  $CORE_ROOT"
    echo
    echo "Install 'Arduino UNO R4 Boards' from Boards Manager."
    exit 1
fi

# --------------------------------------------------
# Find latest core version
# --------------------------------------------------

CORE_VERSION="$(
    find "$CORE_ROOT" \
        -mindepth 1 \
        -maxdepth 1 \
        -type d \
        -exec basename {} \; |
    sort -V |
    tail -n 1
)"

if [[ -z "$CORE_VERSION" ]]; then
    echo "Error: No Renesas core versions found."
    exit 1
fi

CORE_DIR="$CORE_ROOT/$CORE_VERSION"

echo "Renesas core:"
echo "  version: $CORE_VERSION"
echo "  path:    $CORE_DIR"
echo

# --------------------------------------------------
# Check arduinoOTA
# --------------------------------------------------

ARDUINO_OTA_ROOT="$ARDUINO_DATA/packages/arduino/tools/arduinoOTA"

if [[ ! -d "$ARDUINO_OTA_ROOT" ]]; then
    echo "Error: arduinoOTA tool not found."
    echo
    echo "Expected:"
    echo "  $ARDUINO_OTA_ROOT"
    echo
    echo "Make sure the UNO R4 WiFi board package is installed correctly."
    exit 1
fi

ARDUINO_OTA_VERSION="$(
    find "$ARDUINO_OTA_ROOT" \
        -mindepth 1 \
        -maxdepth 1 \
        -type d \
        -exec basename {} \; |
    sort -V |
    tail -n 1
)"

ARDUINO_OTA_BIN="$ARDUINO_OTA_ROOT/$ARDUINO_OTA_VERSION/bin/arduinoOTA"

if [[ ! -x "$ARDUINO_OTA_BIN" ]]; then
    echo "Error: arduinoOTA executable not found:"
    echo "  $ARDUINO_OTA_BIN"
    exit 1
fi

echo "arduinoOTA:"
echo "  version: $ARDUINO_OTA_VERSION"
echo

# --------------------------------------------------
# Check source file
# --------------------------------------------------

if [[ ! -f "$SOURCE_FILE" ]]; then
    echo "Error: platform.local.txt not found:"
    echo "  $SOURCE_FILE"
    exit 1
fi

# --------------------------------------------------
# Install platform.local.txt
# --------------------------------------------------

TARGET_FILE="$CORE_DIR/platform.local.txt"

if [[ -f "$TARGET_FILE" ]]; then

    echo "platform.local.txt already exists:"
    echo "  $TARGET_FILE"
    echo

    if cmp -s "$SOURCE_FILE" "$TARGET_FILE"; then
        echo "Configuration is already up to date."
        echo
        echo "Nothing to do."
        exit 0
    fi

    echo "Warning: Existing platform.local.txt is different."
    echo
    echo "The existing file will NOT be overwritten."
    echo
    echo "If you want to update it manually:"
    echo "  $SOURCE_FILE"
    echo
    exit 0
fi

cp "$SOURCE_FILE" "$TARGET_FILE"

echo "Installed:"
echo "  $TARGET_FILE"
echo
echo "================================"
echo " WiFiOTA setup completed"
echo "================================"