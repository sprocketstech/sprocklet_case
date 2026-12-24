// Sprocklet case builder: pick your boards in chain order, get a two-part snap-fit case.
// Copyright (c) 2026 Sprockets Technology. CC BY-SA 4.0.
//
// Pick the boards in the Customizer (Window > Customizer), press F5 to see them in the case,
// then set `part` to "base" and "lid" in turn, press F6 and export each STL.
// Or from a terminal: ./build-case P-USB-CP C-ESP-12P G-LED-5V S-TRM-01

/* [Chain, in plug order] */
board_1 = "P-USB-CP"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_2 = "C-ESP-12P"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_3 = "G-LED-5V"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_4 = "S-TRM-01"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_5 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_6 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_7 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_8 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_9 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_10 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_11 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_12 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_13 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_14 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_15 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_16 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_17 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_18 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_19 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_20 = "none"; // [none:empty, P-PGM-FT:P-PGM-FT - Programming adapter, P-USB-CP:P-USB-CP - USB-C power board, C-ESP-12:C-ESP-12 - ESP8266 controller USB powered, C-ESP-12P:C-ESP-12P - ESP8266 controller for power boards, C-ESP-H2:C-ESP-H2 - ESP32-H2 controller for Zigbee and Thread, C-RPI-01:C-RPI-01 - Raspberry Pi adapter, G-DHT-01:G-DHT-01 - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V - Single LED cog, G-LED-WS:G-LED-WS - Addressable LED strip cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]

/* [View] */
// "assembly" is for looking at. Export "base", "lid" and "light_pipe" (clear filament), or "print" for base and lid side by side
part = "assembly"; // [assembly, base, lid, light_pipe, print]
// Show the boards inside the case (preview only, never in the exported STL)
show_boards = true;
// Raise the lid in the assembly view (mm)
lift_lid = 0; // [0:5:60]
// How solid the case looks in the assembly view
case_opacity = 0.75; // [0.1:0.05:1]
// How solid the boards look
board_opacity = 0.5; // [0.1:0.05:1]

/* [Board mounting] */
// What goes in the M3 mounting holes. Boards without holes are gripped by their edges
mount = "peg"; // [peg:Press-fit pegs, screw:M3 screws into plastic, insert:M3 heat-set inserts, none:Edge grip only]
// How much wider than the 3.2 mm hole the crush ribs of a peg are. Raise it if the boards are loose
peg_interference = 0.15; // [0:0.05:0.5]
// Space under the boards. Trim soldered leads to at least 1 mm less than this
standoff = 5; // [4.5:0.5:15]

/* [Openings] */
// Cooling slots in both long sides, along every board
side_vents = true;
// Terminal blocks: holes in the side for the wires, and in the lid to reach the screws
terminal_openings = "both"; // [both:Wires and screws, wires:Wires only, none]
// Openings above pin headers
header_openings = true;
// Status LED: a light pipe in a sleeve (print it in clear filament, or cut 5 mm acrylic rod), or just a hole
led = "pipe"; // [pipe:Light pipe, hole:Hole, none]
// Leave the last board's Out socket reachable, to continue the chain outside the case
open_end = false;
// USB plug body that has to fit through the wall
usb_plug_width = 13;
usb_plug_height = 8.5;

/* [Case] */
wall = 2.8; // [2.4:0.1:5]
floor_thickness = 2; // [1.2:0.2:5]
roof_thickness = 2; // [1.2:0.2:5]
// Air above the tallest part
headroom = 1.5; // [0.5:0.5:20]
// Gap between the boards and the walls
clearance = 0.5; // [0.4:0.1:2]

/* [Printer fit] */
// Gap between base and lid. Raise it if they don't go together
lid_fit = 0.2; // [0.1:0.05:0.5]
// Height of the snap ridges, 0 for a plain friction fit
snap = 0.5; // [0:0.05:0.7]

/* [Hidden] */
// A list here (or with -D on the command line) replaces the slots above and may be any length
chain = [];
// The case of a Raspberry Pi has its own file, raspberry_pi_case.scad
pi_model = "none";
cable_height = 0;
chain_direction = "parallel";
square_off = false;

slots = [board_1, board_2, board_3, board_4, board_5, board_6, board_7, board_8, board_9, board_10,
         board_11, board_12, board_13, board_14, board_15, board_16, board_17, board_18, board_19, board_20];

include <lib/boards.scad>
include <lib/pi.scad>
include <lib/case.scad>

sprocklet_case(len(chain) > 0 ? chain : [for (b = slots) if (b != "none" && b != "") b]);
