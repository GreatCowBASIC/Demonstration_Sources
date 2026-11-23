//--------------------------------------------------------------------------------------------------------------------------------
// mqttcredentials.h - the MQTT login of ESP_STACK\ESP_18F27Q43_8266-11.gcb (PIC18F27Q43 + D1 mini ESP8266)
//
// Included by the program with #include <mqttcredentials.h>, found through
// #option IncludePath "..\..\libraries;..\hardware\18F27Q43_ESP". The broker's address stays in the program (MQTT_BROKER1-4).
//
// What the program expects from this file: both of these, each a string
//   MQTT_USER       the Home Assistant user for this device        #define MQTT_USER "user"
//   MQTT_PASSWORD   that user's password                           #define MQTT_PASSWORD "password"
// NET_MQTT.h sends them in the MQTT CONNECT; they are never printed or logged. Without them the program does not compile.
// A wrong user or password: the console shows "MQTT refused 5" (not authorised).
//
// Keep your login out of the repository. Commit this file with placeholder values ("user", "password"); once you have
// typed your own in, stop git from picking the change up:
//   git update-index --skip-worktree Networking_Solutions/WIFI_Solutions/hardware/18F27Q43_ESP/mqttcredentials.h
//
//@date      23/11/2026
//--------------------------------------------------------------------------------------------------------------------------------

    #define MQTT_USER "user"
    #define MQTT_PASSWORD "password"
