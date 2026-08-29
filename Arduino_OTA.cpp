#include "Arduino_OTA.h"
#include <WiFiS3.h>
#include <ArduinoOTA.h>
#include <InternalStorage.h>
#include "arduino_secrets.h"

#ifndef SECRET_SSID
    #define SECRET_SSID ""
#endif

#ifndef SECRET_PASS
    #define SECRET_PASS ""
#endif

#ifndef Arduino_OTA_PASSWORD
    #define Arduino_OTA_PASSWORD ""
#endif

namespace Arduino_OTA {

bool begin() {
    WiFi.begin(SECRET_SSID, SECRET_PASS);

    Serial.print("Connecting to WiFi");

    unsigned long start = millis();

    while (WiFi.status() != WL_CONNECTED) {
        delay(500);
        Serial.print(".");

        if (millis() - start > 30000) {
            Serial.println();
            Serial.println("WiFi connection failed");
            return false;
        }
    }

    Serial.println();
    Serial.println("WiFi connected");

    Serial.print("IP: ");
    Serial.println(WiFi.localIP());

    ArduinoOTA.begin(
        WiFi.localIP(),
        "UNO-R4-WIFI",
        Arduino_OTA_PASSWORD,
        InternalStorage
    );

    Serial.println("OTA ready");

    return true;
}

void handle() {
    ArduinoOTA.poll();
}

bool connected() {
    return WiFi.status() == WL_CONNECTED;
}

}
