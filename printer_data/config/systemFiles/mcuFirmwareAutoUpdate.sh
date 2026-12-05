sudo service klipper stop
cd ~/klipper

make clean KCONFIG_CONFIG=btt_skr_mini_e3_v3_klipper.config
make menuconfig KCONFIG_CONFIG=btt_skr_mini_e3_v3_klipper.config
make -j4 KCONFIG_CONFIG=btt_skr_mini_e3_v3_klipper.config
read -p "BTT SKR E3 Mini V3 firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
~/klipper/scripts/flash-sdcard.sh /dev/serial/by-id/usb-Klipper_stm32g0b1xx_490013001850564837383520-if00 btt-skr-mini-e3-v3
read -p "BTT SKR E3 Mini V3 firmware flashed, please check above for any errors. Press [Enter] to continue, or [Ctrl+C] to abort"

make clean KCONFIG_CONFIG=voron_klipper_expander_klipper.config
make menuconfig KCONFIG_CONFIG=voron_klipper_expander_klipper.config
make -j4 KCONFIG_CONFIG=voron_klipper_expander_klipper.config
read -p "Klipper Expander firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"

make -j4 KCONFIG_CONFIG=voron_klipper_expander_klipper.config flash FLASH_DEVICE=0483:df11
read -p "Klipper Expander firmware flashed, please check above for any errors. Press [Enter] to continue, or [Ctrl+C] to abort"


make clean KCONFIG_CONFIG=rpi_klipper.config
make menuconfig KCONFIG_CONFIG=rpi_klipper.config

make -j4 KCONFIG_CONFIG=rpi_klipper.config
read -p "RPi firmware built, please check above for any errors. Press [Enter] to continue flashing, or [Ctrl+C] to abort"
make flash KCONFIG_CONFIG=rpi_klipper.config

sudo service klipper start