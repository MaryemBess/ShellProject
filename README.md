# Wifi Manager · Bash

A small command-line tool written in Bash to scan, sort and connect to Wi-Fi networks on Linux, with a text menu, a `dialog` interface and command-line options.

I wrote it to practise shell scripting: functions, `case` menus, argument parsing and calling system tools from a script.

## Features

- List the available Wi-Fi access points.
- List them sorted by signal strength.
- Connect to a chosen network with `nmcli`.
- Stop the network manager service.
- Three ways to use it: command-line options, an interactive text menu, or a graphical menu built with `dialog`.

## Usage

```bash
./main.sh -l          # list Wi-Fi networks
./main.sh -lsort      # list networks sorted by signal strength
./main.sh -connect    # connect to a network (asks for the name and password)
./main.sh -d          # stop the network manager
./main.sh -dia        # open the dialog menu
./main.sh -h          # help
./main.sh             # open the interactive text menu
```

## Requirements

Linux with `iwlist` (wireless-tools), `nmcli` (NetworkManager) and `dialog`. Some commands need `sudo`. The wireless interface is set to `wlp3s0`; change it in the scripts if yours has another name.

## Files

| File | Purpose |
|---|---|
| `main.sh` | entry point, parses the command-line option |
| `functions.sh` | menus and actions |
