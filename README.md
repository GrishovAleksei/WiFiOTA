# WiFiOTA

Simple OTA (Over-The-Air) update helper for **Arduino UNO R4 WiFi**.

## Usage

Include your Wi-Fi credentials in `arduino_secrets.h`:

```cpp
#define SECRET_SSID "YourWiFiNetwork"
#define SECRET_PASS "YourWiFiPassword"
#define WiFiOTA_PASSWORD "YOUR_OTA_PASSWORD"
```

Then use WiFiOTA in your sketch:

```cpp
#include "arduino_secrets.h"
#include <WiFiOTA.h>

void setup() {
  Serial.begin(9600);

  WiFiOTA::begin(
    SECRET_SSID,
    SECRET_PASS,
    WiFiOTA_PASSWORD
  );
}

void loop() {
  WiFiOTA::handle();
}
```

After the initial USB upload, firmware can be updated over Wi-Fi.

## Requirements

* Arduino UNO R4 WiFi
* Wi-Fi network
* Arduino IDE 1.x or 2.x

## Setup

Install the **WiFiOTA** library using Arduino IDE.

Then run the setup script once to enable network uploads.

### macOS / Linux

```bash
bash ~/Documents/Arduino/libraries/WiFiOTA/extras/install.sh
```

### Windows

```powershell
powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\Documents\Arduino\libraries\WiFiOTA\extras\install.ps1"
```

The installer adds the required `platform.local.txt` configuration to the Arduino UNO R4 WiFi board package.

The existing `platform.local.txt` is never overwritten.

## OTA Upload

After setup:

1. Connect the UNO R4 WiFi to your Wi-Fi network.
2. Upload the sketch once using USB.
3. Select the board's **Network Port** in Arduino IDE.
4. Upload normally.

The firmware will then be transferred over Wi-Fi.

## License

MIT
