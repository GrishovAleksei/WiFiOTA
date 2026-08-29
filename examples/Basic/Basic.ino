#include "arduino_secrets.h"
#include <WiFiOTA.h>

void setup() {
  WiFiOTA::begin();
}

void loop() {
  WiFiOTA::handle();
}
