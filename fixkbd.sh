#!/bin/bash

## VDI環境の日本語キーボードトラブル修正ツール

return_to_exit () {
    echo $1
    echo "** Enterを入力してツールを終了してください． **"
    read FIN
    exit 0
}

ok_to_proceed () {
    echo "＜質問＞$1 [y/n]"
    read ANSWER
    case $ANSWER in
        "Y" | "y" | "yes" | "Yes" | "YES" ) 
            : ;; # nothing to do, continue
        * ) 
            return_to_exit "!!! ツールの実行を中止しました．";;
    esac
}

opening_message () {
    cat <<EOF 
[[[VDI環境の日本語キーボードトラブル修正ツール (Version 0.261225]]]

このツールはVDI環境の日本語キーボードの典型的なトラブル修正のためのツールです．
・日本語キーボード用のツールです． USキーボードなど他のキーボードに適用しないでください．
・＜質問＞への返答は、y/n/1/2/3 等いずれかの半角文字を1文字入力して Enter を押してください．(日本語入力で全角文字を入力しないこと)
EOF
    ok_to_proceed "日本語キーボード(変換キーやかなキーのあるキーボード)を使用していますか？"
}

select_option () {
    cat <<EOF 
＊ どのようなトラブルですか？
[1] キーボードの記号と入力文字が一致しない(意図した記号が入力できない)
[2] 日本語(ひらがなや漢字)変換ができない
[3] その他
あてはまる番号を入力してください [1/2/3] 
EOF
    read ANSWER

    case $ANSWER in
        "1" ) 
            return 1
            ;;
        "2" ) 
            return 2
            ;;
        * ) 
            return 3
            ;;
    esac
}

reset_jpkbd () {
    # force JP106 keyboard
    setxkbmap jp
    #  \ | _
    xmodmap -e 'keycode 133 = backslash bar'
    xmodmap -e 'keycode 106 = backslash underscore'
}

reset_mozc () {
    echo ">>> 日本語変換システムMozcの制御ファイルを複数削除します． <<<"
    echo "削除してよいかどうか聞かれたらすべて y に続けて Enterを押してください．"

    # 次の制御ファイルを順次削除する
    # １点目：~/.mozc/.server.lock
    # 
    /bin/rm -i ${HOME}/.mozc/.server.lock

    # ２点目；~/.mozc/.session.ipc
    # 
    /bin/rm -i ${HOME}/.mozc/.session.ipc

    # ３点目；~/.config/mozc/.server.lock
    # 
    /bin/rm -i ${HOME}/.config/mozc/.server.lock

    # ４点目；~/.config/mozc/.session.ipc
    # 
    /bin/rm -i ${HOME}/.config/mozc/.session.ipc    
}

opening_message

select_option

option="$?"

case $option in
    "1" ) 
        echo ">>> キーボードの記号と入力文字が一致しないトラブルを修正します <<<"
        ok_to_proceed "修正を行いますか？"

        reset_jpkbd

        return_to_exit "修正を行いました。キーボードの記号と入力文字が一致するかどうか確認してください。" 
        ;;
    "2" ) 
        cat <<EOF 
<<< 確認事項 >>> 日本語変換システムが動作しているかどうかを以下のように確認してください。
・VDIの画面右上の A (または あ) の表示をクリックして， [日本語(Mozc)] を選択し右上を あ の表示にしてください．
・もう一度画面右上の A (または あ) の表示をクリックして， 「入力モード」-> 「ひらがな」を選択してください．
EOF
        ok_to_proceed "上記のような操作ができない、あるいはこの操作の後でも日本語変換ができない状態ですか？"

        echo "日本語変換システムMozcが停止しているかもしれません．"
        ok_to_proceed "日本語変換システムの修復を試みますか？(VDIの再ログインが必要になります)"

        reset_mozc

        return_to_exit "【重要】日本語変換システムを完全に修復するには、編集中のデータをセーブし、VDIから一度ログアウトして再度ログインしてください．"
        ;;

    * ) 
        echo "!!! その他のトラブルはこのツールでは修正できません．"
        echo "教員・TAに質問するか、情報環境機構のオンラインサポートに相談してください．"
        return_to_exit "!!! ツールの実行を中止しました．"
        ;;
esac