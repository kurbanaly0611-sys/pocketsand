#!/bin/bash
set -x
cd ~

# 1. Почини путь cmdline-tools (двойная папка ломает всё)
if [ -d "$HOME/android-sdk/cmdline-tools/cmdline-tools" ]; then
  mv "$HOME/android-sdk/cmdline-tools/cmdline-tools" "$HOME/android-sdk/cmdline-tools/latest"
fi

# 2. Переменные среды
export ANDROID_HOME=$HOME/android-sdk
export PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH

# 3. Ставь нужное заново, явно
yes | $ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager --licenses > /dev/null
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platform-tools" "emulator" "system-images;android-30;google_apis;x86_64"

# 4. Создай AVD заново
echo no | $ANDROID_HOME/cmdline-tools/latest/bin/avdmanager delete avd -n pocket 2>/dev/null
echo no | $ANDROID_HOME/cmdline-tools/latest/bin/avdmanager create avd -n pocket -k "system-images;android-30;google_apis;x86_64"

# 5. Запусти эмулятор в фоне
$ANDROID_HOME/emulator/emulator -avd pocket -no-window -no-audio -gpu swiftshader_indirect > ~/emu.log 2>&1 &
sleep 90

# 6. Проверь
$ANDROID_HOME/platform-tools/adb devices

# 7. Поставь веб-доступ
cd ~
rm -rf ws-scrcpy
git clone https://github.com/NetrisTV/ws-scrcpy.git
cd ws-scrcpy
npm install
nohup npm start > ~/ws.log 2>&1 &
sleep 10
echo "ГОТОВО. Открой Ports → 8000 → Public"
