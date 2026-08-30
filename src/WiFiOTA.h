#pragma once

#include <Arduino.h>
#include <IPAddress.h>

namespace WiFiOTA {

bool begin(
  const char* ssid,
  const char* wifiPassword,
  const char* otaPassword = ""
);
void handle();
bool connected();
IPAddress localIP();

}
