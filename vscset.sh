#!/bin/bash

## 情報AI基礎演習 - Visual Studio Code ユーザsettings.conf設定ツール

JQ=/usr/bin/jq

VSCONFDIR=$HOME/.config/Code/User
VSCONF=$VSCONFDIR/settings.json


echo "[[[Visual Studio Code 初期設定ツール (Version 0.88)]]]"

echo ">>> 設定ファイルを更新・バックアップします．<<<"
echo "実行してよろしいですか？ [y/n]"
read ANSWER

if [ ! -e $VSCONFDIR ]; then
    echo "!!! 設定ファイルが見つかりません．Visual Studio Codeを少なくとも1度実行する必要があります．"
    echo "!!! Enterを入力してください．"
    read FIN
    exit 2
fi


case $ANSWER in
    "Y" | "y" | "yes" | "Yes" | "YES" ) echo ">>> 初期設定を始めます．<<<";;
    * ) echo "!!! 初期設定をキャンセルしました．"; echo "!!! Enterを入力してください．"; read FIN; exit 1;;
esac
    
stamp=`date '+%Y%m%d-%H%M%S'`  # time stamp
BACKUPCONF=$VSCONF-${stamp}


if [ ! -e $VSCONF ]; then
     echo "{}" > $VSCONF
else
     cp -f $VSCONF $BACKUPCONF
     echo "+ オリジナルの設定ファイルを ${BACKUPCONF} にバックアップしました．"
fi

# "editor.fontSize": 16,
# "editor.fontWeight": "500",
# "update.mode": "none",
# "extensions.autoUpdate": false,
# "extensions.ignoreRecommendations": true,  
# "telemetry.telemetryLevel": "off",
# "window.confirmBeforeClose": "keyboardOnly",
# "window.autoDetectColorScheme": false,
# "workbench.colorTheme": "Light+",
# "chat.disableAIFeatures": true,
# "workbench.secondarySideBar.defaultVisibility": "hidden"

TMPCONF=$VSCONFDIR/.tmpvsconf$$.json

cat $VSCONF |\
$JQ -r '."editor.fontSize"|=16' |\
$JQ -r '."editor.fontWeight"|="500"' |\
$JQ -r '."update.mode"|="none"' |\
$JQ -r '."extensions.autoUpdate"|=false' |\
$JQ -r '."extensions.ignoreRecommendations"|=true' |\
$JQ -r '."telemetry.telemetryLevel"|="off"' |\
$JQ -r '."window.confirmBeforeClose"|="keyboardOnly"' |\
$JQ -r '."workbench.colorTheme"|="Light+"' |\
$JQ -r '."chat.disableAIFeatures"|=true' |\
$JQ -r '."workbench.secondarySideBar.defaultVisibility"|="hidden"' |\
$JQ -r '."window.confirmBeforeClose"|="keyboardOnly"' > $TMPCONF 

mv -f $TMPCONF $VSCONF
echo "+ 設定ファイルを以下のように更新しました．"
cat $VSCONF

echo "+ LaTeXのPDF埋め込みフォントをharanoajiに設定しています．"
kanji-config-updmap-user --jis2004 haranoaji

echo " "
echo "+ 初期設定が終了しました．Visual Studio Codeを再起動してください．"
echo ">>> この設定プログラムを終了するにはEnterを入力します．"

read FIN

exit 0
