#include "arduino_secrets.h"
#include <WiFiOTA.h>

void setup() {
  WiFiOTA::begin(SECRET_SSID, SECRET_PASS, WiFiOTA_PASSWORD);
}

void loop() {
  WiFiOTA::handle();
}
