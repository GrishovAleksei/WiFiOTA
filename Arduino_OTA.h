#pragma once

#include <Arduino.h>

namespace Arduino_OTA {
    bool begin();
    void handle();
    bool connected();
}
