// Raspberry Pi case builder: pick your Pi and the boards of the chain, get one two-part snap-fit case for all of it.
// Copyright (c) 2026 Sprockets Technology. CC BY-SA 4.0.
//
// The chain starts with the C-RPI-01 adapter, which a ribbon cable inside the case joins to the Pi. It runs parallel
// to the Pi or straight away from it. For a second row of a parallel chain turn left first (S-LCN-*), away from the Pi.
// Pick the boards in the Customizer (Window > Customizer), press F5 to see them in the case,
// then set `part` to "base" and "lid" in turn, press F6 and export each STL.
// Or from a terminal: ./build-case --pi 5 G-LED-5V G-GPIO-01 S-TRM-01

/* [Raspberry Pi] */
pi_model = "5"; // [5:Raspberry Pi 5, 4B:Raspberry Pi 4 B, 3B:Raspberry Pi 3 B or B+, 3A+:Raspberry Pi 3 A+, Zero:Raspberry Pi Zero or Zero W or Zero 2 W]
// Room above the Pi's board for the plug on its GPIO header and the cable bent over it. An estimate: measure yours
cable_height = 19; // [12:0.5:60]
// How the chain runs from the Pi: along its GPIO header, or straight away from it
chain_direction = "parallel"; // [parallel:Parallel to the Pi, perpendicular:Perpendicular to the Pi]
// Make the case a plain rectangle. If the chain reaches further than the Pi, the SD card ends up inside, except on a Zero
square_off = false;

/* [Chain, in plug order] */
// Board 1 is always C-RPI-01
board_2 = "G-LED-5V"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_3 = "G-GPIO-01"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_4 = "S-TRM-01"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_5 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_6 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_7 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_8 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_9 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_10 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_11 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_12 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_13 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_14 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_15 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_16 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_17 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_18 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_19 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]
board_20 = "none"; // [none:empty, G-DHT-01:G-DHT-01 THT - Temperature and humidity cog, G-DHT-01-smt_0402:G-DHT-01 SMD - Temperature and humidity cog, G-GPIO-01:G-GPIO-01 THT - Two-pin I/O cog, G-GPIO-01-smt_0402:G-GPIO-01 SMD - Two-pin I/O cog, G-I2C-01:G-I2C-01 - I2C breakout cog, G-LED-5V:G-LED-5V THT - Single LED cog, G-LED-5V-smt_0402:G-LED-5V SMD - Single LED cog, G-LED-WS:G-LED-WS THT - Addressable LED strip cog, G-LED-WS-smt_0402:G-LED-WS SMD - Addressable LED strip cog, G-SHT-01:G-SHT-01 - Precise temperature and humidity cog, S-LCN-01:S-LCN-01 - Left corner short, S-LCN-02:S-LCN-02 - Left corner long, S-RCN-01:S-RCN-01 - Right corner short, S-RCN-02:S-RCN-02 - Right corner long, S-SPC-02:S-SPC-02 - Spacer, S-TRM-01:S-TRM-01 - End piece short, S-TRM-02:S-TRM-02 - End piece long]

/* [View] */
// "assembly" is for looking at. Export "base" and "lid", or "print" for base and lid side by side
part = "assembly"; // [assembly, base, lid, print]
// Show the boards inside the case (preview only, never in the exported STL)
show_boards = true;
// Raise the lid in the assembly view (mm)
lift_lid = 0; // [0:5:60]
// How solid the case looks in the assembly view
case_opacity = 0.75; // [0.1:0.05:1]
// How solid the boards look
board_opacity = 0.5; // [0.1:0.05:1]

/* [Board mounting] */
// What goes in the mounting holes: M3, and M2.5 for the Pi. Boards without holes are gripped by their edges, and the Pi always gets pegs or screws
mount = "peg"; // [peg:Press-fit pegs, screw:Screws into plastic, insert:Heat-set inserts, none:Edge grip only]
// How much wider than the hole the crush ribs of a peg are. Raise it if the boards are loose
peg_interference = 0.15; // [0:0.05:0.5]
// Space under the boards. Trim soldered leads to at least 1 mm less than this
standoff = 5; // [4.5:0.5:15]

/* [Openings] */
// Cooling slots in both long sides along every board, and in the lid above the Pi
side_vents = true;
// Terminal blocks: holes in the side for the wires, and in the lid to reach the screws
terminal_openings = "both"; // [both:Wires and screws, wires:Wires only, none]
// Openings above the pin headers of cogs
header_openings = true;
// Leave the last board's Out socket reachable, to continue the chain outside the case
open_end = false;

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
// A list here (or with -D on the command line) replaces the slots above and may be any length. Without C-RPI-01
chain = [];
// Only P-USB-CP has a status LED, and only controllers with a module have a USB port: neither fits in this chain
led = "none";
usb_plug_width = 13;
usb_plug_height = 8.5;

slots = [board_2, board_3, board_4, board_5, board_6, board_7, board_8, board_9, board_10, board_11,
         board_12, board_13, board_14, board_15, board_16, board_17, board_18, board_19, board_20];

include <lib/boards.scad>
include <lib/pi.scad>
include <lib/case.scad>

sprocklet_case(concat(["C-RPI-01"], len(chain) > 0 ? chain : [for (b = slots) if (b != "none" && b != "") b]));
