#!/bin/bash
set -e
sudo apt update
sudo apt install -y openjdk-17-jdk unzip wget curl nodejs npm
cd ~
wget -q https://dl.google.com/android/repository/commandlinetools-linux-latest.zip
unzip -q commandlinetools-linux-latest.zip -d ~/android-sdk
export ANDROID_HOME=$HOME/android-sdk
export PATH=$ANDROID_HOME/cmdline-tools/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH
yes | $ANDROID_HOME/cmdline-tools/bin/sdkmanager --licenses > /dev/null
$ANDROID_HOME/cmdline-tools/bin/sdkmanager "platform-tools" "emulator" "system-images;android-30;google_apis;x86_64"
echo no | $ANDROID_HOME/cmdline-tools/bin/avdmanager create avd -n pocket -k "system-images;android-30;google_apis;x86_64"
echo "ГОТОВО"
