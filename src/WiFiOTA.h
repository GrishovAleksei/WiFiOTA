#pragma once

#include <Arduino.h>

namespace WiFiOTA {

bool begin();
void handle();
bool connected();

}
