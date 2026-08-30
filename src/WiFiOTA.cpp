#include "WiFiOTA.h"
#include <WiFiS3.h>
#include <ArduinoOTA.h>

namespace WiFiOTA {

bool begin(
	const char* ssid,
  const char* wifiPassword,
  const char* otaPassword
) {
	WiFi.setTimeout(10000);

  Serial.print("Connecting to WiFi");

  int status = WiFi.begin(ssid, wifiPassword);

  if (status != WL_CONNECTED) {
    Serial.println();
    Serial.println("WiFi connection failed");
    return false;
  }

  Serial.println();
  Serial.println("WiFi connected");

  Serial.print("IP: ");
  Serial.println(WiFi.localIP());

  ArduinoOTA.begin(
    WiFi.localIP(),
    "UNO-R4-WIFI",
    otaPassword,
    InternalStorage
  );

  Serial.println("OTA ready");

  return true;
}

void handle() {
  if (WiFi.status() == WL_CONNECTED) {
    ArduinoOTA.poll();
  }
}

bool connected() {
  return WiFi.status() == WL_CONNECTED;
}

IPAddress localIP() {
  return WiFi.localIP();
}
}
