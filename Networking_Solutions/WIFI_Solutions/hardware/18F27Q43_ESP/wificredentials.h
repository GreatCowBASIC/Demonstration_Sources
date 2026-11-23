//--------------------------------------------------------------------------------------------------------------------------------
// wificredentials.h - the Wi-Fi network the ESP programs join (PIC18F27Q43 + D1 mini ESP8266, ESP-AT v2.3.0.0)
//
// Included by ESP_STACK\ESP_18F27Q43_8266-11.gcb and the tutorial steps (tutorial\010-060), with #include <wificredentials.h>:
// they find it through #option IncludePath "..\..\libraries;..\hardware\18F27Q43_ESP".
//
// What the programs expect from this file: nothing, or both of these, each a string
//   WIFI_SSID       the network name          #define WIFI_SSID "network"
//   WIFI_PASSWORD   the network's password    #define WIFI_PASSWORD "password"
//
// Both defined: the program joins that network at every start (ESP_Join in ESP_Driver.h: AT+SYSSTORE=0, AT+CWJAP with up to
//   three tries, AT+SYSSTORE=1). The network is used but not stored in the ESP, so a failed join leaves the stored network
//   alone. The values are sent to the ESP, never printed or logged; " and , are escaped for the ESP. A name or password
//   with a backslash does not compile.
// Neither defined (as shipped): the ESP joins the network stored in it. Store one once with
//   ESP_STACK\configuration_tool\ESP_AT_ConfigTool_18F27Q43.gcb: AT+CWMODE=1, then AT+CWJAP="network","password" (kept in
//   the ESP until the ESP-AT firmware is put back).
// Only WIFI_SSID defined: the program does not compile (ESP_Join uses WIFI_PASSWORD with it).
//
// Keep your network out of the repository: this file is committed with the two lines commented out. Once you have typed
// your network in, stop git from picking the change up:
//   git update-index --skip-worktree Networking_Solutions/WIFI_Solutions/hardware/18F27Q43_ESP/wificredentials.h
//
//@date      23/11/2026
//--------------------------------------------------------------------------------------------------------------------------------

    // #define WIFI_SSID "network"
    // #define WIFI_PASSWORD "password"
