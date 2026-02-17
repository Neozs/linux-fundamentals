#!/bin/bash

# --- 1. SETUP GROUPS ---
# Create the groups for our departments
sudo groupadd managers
sudo groupadd devs

# --- 2. CREATE USERS ---
# Sarah: Primary group 'managers' with a home directory
sudo useradd -m -g managers sarah

# Mike: Primary group 'devs' with a home directory
sudo useradd -m -g devs dev_mike

# Visitor: No home directory (-M)
sudo useradd -M visitor

# --- 3. CREATE PRACTICE FILES ---
# Create a folder to hold our practice files
mkdir -p ~/practice_area
cd ~/practice_area

# Create files for each user
touch sarah_notes.txt
touch app_code.sh
touch visitortest.txt

# --- 4. ASSIGN OWNERSHIP AND PERMISSIONS ---

# Sarah's file: Sarah is owner, Managers can read (640)
sudo chown sarah:managers sarah_notes.txt
sudo chmod 640 sarah_notes.txt

# Mike's file: Mike is owner, devs is group
sudo chown dev_mike:devs app_code.sh

# Visitor's file: Visitor is owner, Read-only (400)
sudo chown visitor visitortest.txt
sudo chmod 400 visitortest.txt

echo "Practice setup complete! Use 'ls -l' to check the results."