::开源协议：脚本开源仅供学习，请勿基于本脚本二改发布，这是对作者的侮辱
@echo off
color 1F
title 格行SP970-V13优化工具_支持新版和旧版系统（酷铵水遍yyds）
mode con cols=100 lines=24
ECHO. 格行SP970-V13优化工具_支持新版和旧版系统
ECHO. 
ECHO. 
ECHO. 
ECHO. 
ECHO. 
ECHO.    1.本工具将执行刷入开启adb的boot实现开起adb和usb网络共享共存
ECHO. 
ECHO. 
ECHO. 
ECHO.    2.执行降低4倍分辨率，达到投屏操控流畅体验
ECHO. 
ECHO. 
ECHO. 
ECHO.    3.自动替换桌面为6K桌面
ECHO. 
ECHO. 
ECHO. 
ECHO.    4.新版本后台切卡密码999999  旧版本用sp970工具箱切卡
ECHO. 
ECHO. 
ECHO. 
pause
ECHO. 
ECHO. 
ECHO. 
ECHO.请按住棒子的按钮插入电脑不松手，直到脚本开始执行在松手...
fastboot oem device-info >nul 2>nul
ECHO. 
ECHO. 
ECHO.以检测到设备fastboot，请选择要对应版本的BOOT刷入...
cd files
:kasb
ECHO.                                                                         
ECHO. 
ECHO. 
ECHO. 
set /p n= 请选择【1：新版本SP970V13          2:旧版本SP970V13】: 
if "%n%"=="" cls&goto :主页
if "%n%"=="1" call :新SP970V13
if "%n%"=="2" call :旧SP970V13
goto:kasb
:新SP970V13
fastboot flash boot 新sp970v13boot.img
goto:yyds
:旧SP970V13
fastboot flash boot 旧sp970v13boot.img
:yyds
ECHO. 
ECHO. 
fastboot reboot
ECHO.boot刷入完成，等待adb设备连接后继续执行...
adb wait-for-device eg://windows >nul 2>nul
ECHO. 
ECHO. 
ECHO.以检测到adb设备（开启adb成功），脚本自动延迟40秒等待完全开机后自动执行..
ping 127.0.0.1 -n 40>nul
ECHO. 
ECHO. 
ECHO.开始替换桌面为6K桌面..
adb shell su -c chmod 777 /system >nul 2>nul
adb shell su -c mount -o remount,rw /system >nul 2>nul
adb shell su -c chmod 777 /system/priv-app/ >nul 2>nul
adb shell su -c mount -o remount,rw /system >nul 2>nul
adb shell su -c setenforce 0 >nul 2>nul
adb push 6K.apk /system/priv-app/
adb push lltj.apk /system/priv-app/
adb shell rm /system/priv-app/Launcher3.apk
ECHO. 
ECHO. 
ECHO.桌面替换完成，开始执行降低4倍分辨率...
adb shell su -c chmod 777 /data >nul 2>nul
adb shell su -c mount -o remount,rw /system >nul 2>nul
adb shell su -c chmod 777 /system/etc
adb shell su -c mount -o remount,rw /system >nul 2>nul
adb shell su -c sh /sdcard/setup.sh > clean-log.txt
del clean-log.txt
adb push init.qcom.post_boot.sh /etc/ >nul 2>nul
adb push init.hsdbql.startup_helper.sh /etc/ >nul 2>nul
adb shell su -c chmod 644 /etc/init.hsdbql.startup_helper.sh /etc/init.qcom.post_boot.sh >nul 2>nul
adb shell su -c chown root:root /etc/init.hsdbql.startup_helper.sh /etc/init.qcom.post_boot.sh >nul 2>nul
adb push .startup /sdcard/ >nul 2>nul
adb shell su -c mkdir /data/startup
adb shell su -c chmod 777 /data/startup
adb shell su -c chown root:sdcard_r /data/startup
adb shell su -c ln -s /data/startup/ /data/rw
adb shell su -c ln -snf /data/startup/ /data/rw
adb reboot
ECHO. 
ECHO. 
ECHO. 
ECHO. 
ECHO.大功告成...按任意键关闭本窗口（就问你爱不爱我？？？只因）..
pause >nul 2>nul


















