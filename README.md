# Smart Transport & Fleet Management System

[![CI](https://github.com/SameeulKhondokerJisan/smart-transport-fleet-management-system/actions/workflows/ci.yml/badge.svg)](https://github.com/SameeulKhondokerJisan/smart-transport-fleet-management-system/actions/workflows/ci.yml)

## Overview
The Smart Transport & Fleet Management System is a console-based transportation management application written in C. The system simulates fleet operations including vehicle management, driver records, trip tracking, and transportation cost analytics.

The system also includes authentication, activity logging, and file-based storage to maintain fleet and trip records.

## Features

### Authentication System
- Admin login with username and password
- Passwords stored as djb2 hashes (a simple teaching hash, not secure for real credentials)
- Automatic administrator initialization

### Vehicle Management
- Add vehicles to the fleet
- Store vehicle capacity, fuel efficiency, and maintenance cost
- Maintain vehicle operational records

### Driver Management
- Register drivers
- Store driver license information
- Track driver ratings

### Trip Management
- Record trips with vehicle and driver details
- Calculate fuel consumption automatically
- Estimate trip cost based on fuel usage and maintenance cost
- Store trip records with timestamps

### Trip Cost Analytics
The system analyzes trip data and provides statistical insights including:

- Total number of trips
- Average trip cost
- Variance
- Standard deviation

### Activity Logging
All system operations are logged including:

- Admin login
- Vehicle registration
- Driver registration
- Trip recording
- Analytics generation
- System exit

## Technologies Used
- C Programming Language
- Standard C Libraries
- File-based persistent storage

## System Data Files

| File | Purpose |
|-----|-----|
| transport_users.dat | Authentication records |
| vehicles.dat | Vehicle fleet data |
| drivers.dat | Driver records |
| trips.dat | Trip transaction records |
| transport_logs.txt | System activity logs |

## Build and run

Needs a C compiler (gcc or clang) and make.

```bash
make            # builds ./transport_management_system with -std=c11 -Wall -Wextra -Wpedantic
./transport_management_system
make test       # smoke test: wrong password, invalid menu input, normal exit, CRLF input, overlong entry
```

Without make: `gcc -std=c11 -O2 transport_management_system.c -o transport_management_system -lm`. The program creates its `.dat` data files and its log file on first run.

Every entry is read as a whole line and checked, so typing a letter where a number is expected asks again instead of looping forever. An entry longer than its field is refused and asked for again instead of being cut short, and input with Windows line endings works. GitHub Actions builds the program with gcc and clang, with warnings treated as errors, and runs the smoke test on every push and pull request.

## Project Report

Design and feature walkthrough: [docs/STFMS-project-report.pdf](docs/STFMS-project-report.pdf)

## Default Admin Login

Created automatically on first run.

Username: admin  
Password: admin123

The password is stored as a djb2 hash, which is fine for a classroom exercise but not for real accounts; change the default password before using the program with real data.

## Program Menu

1. Add Vehicle  
2. Add Driver  
3. Record Trip  
4. Trip Analytics  
5. Exit  

## Learning Objectives

This project demonstrates:

- Fleet management system simulation
- Transportation logistics tracking
- File handling in C
- Authentication using hashing
- Cost estimation algorithms
- Statistical analytics
- Console-based transportation management applications

## Author
Jisan
