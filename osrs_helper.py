#!/bin/env python3
import os
import sys
import subprocess
import platform
import math

def clear_screen():
    os.system('cls' if os.name == 'nt' else 'clear')

def get_xp_for_level(level):
    if level < 1:
        return 0
    xp = 0
    for i in range(1, level):
        xp += math.floor(i + 300 * math.pow(2, i / 7.0))
    return math.floor(xp / 4)

def ping_host(host):
    param = '-n' if platform.system().lower() == 'windows' else '-c'
    command = ['ping', param, '3', host]
    try:
        output = subprocess.check_output(command, stderr=subprocess.STDOUT, universal_newlines=True)
        for line in output.split('\n'):
            if 'avg' in line or 'Average' in line:
                parts = line.split('/')
                if len(parts) >= 5:
                    return f"{parts[4]} ms"
        return "Connected"
    except subprocess.CalledProcessError:
        return "Offline"

def run_ping_test():
    clear_screen()
    print("==================================================")
    print("          OSRS WORLD PING CHECKER                 ")
    print("==================================================")
    worlds = {
        "US East (World 321)": "oldschool321.runescape.com",
        "US West (World 313)": "oldschool313.runescape.com",
        "UK (World 310)": "oldschool310.runescape.com",
        "Germany (World 314)": "oldschool314.runescape.com",
        "Australia (World 387)": "oldschool387.runescape.com"
    }
    for name, host in worlds.items():
        print(f"Pinging {name}...", end="", flush=True)
        result = ping_host(host)
        print(f"\r{name:25} : {result}")
    input("\nPress Enter to return...")

def run_xp_calculator():
    clear_screen()
    print("==================================================")
    print("             OSRS XP & GOAL CALCULATOR            ")
    print("==================================================")
    try:
        current_xp = int(input("Enter current XP: "))
        target_lvl = int(input("Enter target Level (1-99): "))
        if target_lvl < 1 or target_lvl > 126: return
        target_xp = get_xp_for_level(target_lvl)
        xp_needed = target_xp - current_xp
        if xp_needed <= 0:
            print("Goal already reached!")
        else:
            print(f"XP remaining: {xp_needed:,}")
    except ValueError:
        pass
    input("\nPress Enter to return...")

def main():
    while True:
        clear_screen()
        print("1. Ping Worlds\n2. XP Calc\n3. Exit")
        choice = input("Choice: ").strip()
        if choice == "1": run_ping_test()
        elif choice == "2": run_xp_calculator()
        elif choice == "3": sys.exit(0)

if __name__ == "__main__":
    main()
