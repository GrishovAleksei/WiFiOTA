# WiFiOTA

Simple OTA (Over-The-Air) update helper for **Arduino UNO R4 WiFi**.

## Usage

```cpp
#include "arduino_secrets.h"
#include <WiFiOTA.h>

void setup() {
  WiFiOTA::begin();
}

void loop() {
  WiFiOTA::handle();
}
```

Add your Wi-Fi credentials to `arduino_secrets.h`:

```cpp
#define SECRET_SSID "YourWiFiNetwork"
#define SECRET_PASS "YourWiFiPassword"
#define WiFiOTA_PASSWORD "YOUR_OTA_PASSWORD"
```

After the initial USB upload, firmware can be updated over Wi-Fi.

## Requirements

* Arduino UNO R4 WiFi
* Wi-Fi network

## License

MIT
