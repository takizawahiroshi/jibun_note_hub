#!/bin/bash

# 自分ノート セットアップスクリプト

set -e  # エラーで中断

echo "======================================"
echo "自分ノート セットアップ開始"
echo "======================================"
echo ""

# Flutterのバージョン確認
echo "1. Flutter環境の確認..."
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutterがインストールされていません"
    echo "   https://docs.flutter.dev/get-started/install からインストールしてください"
    exit 1
fi

flutter --version
echo "✅ Flutter環境OK"
echo ""

# 依存関係のインストール
echo "2. 依存関係のインストール..."
flutter pub get
echo "✅ 依存関係インストール完了"
echo ""

# コード生成
echo "3. コード生成（Freezed, json_serializable）..."
echo "   これには数分かかる場合があります..."
flutter pub run build_runner build --delete-conflicting-outputs
echo "✅ コード生成完了"
echo ""

# フォントの確認
echo "4. フォントの確認..."
if [ -f "fonts/NotoSansJP-Regular.ttf" ] && [ -f "fonts/NotoSansJP-SemiBold.ttf" ]; then
    echo "✅ フォントファイルが見つかりました"
else
    echo "⚠️  フォントファイルが見つかりません"
    echo "   fonts/ ディレクトリに以下のファイルを配置してください:"
    echo "   - NotoSansJP-Regular.ttf"
    echo "   - NotoSansJP-SemiBold.ttf"
    echo "   Google Fonts: https://fonts.google.com/noto/specimen/Noto+Sans+JP"
    echo ""
    echo "   フォントなしでも動作しますが、システムデフォルトフォントが使用されます"
fi
echo ""

# テストの実行
echo "5. テストの実行..."
flutter test
echo "✅ テスト完了"
echo ""

echo "======================================"
echo "セットアップ完了！"
echo "======================================"
echo ""
echo "アプリを実行するには:"
echo "  flutter run"
echo ""
echo "または、特定のデバイスで実行:"
echo "  flutter devices      # デバイス一覧"
echo "  flutter run -d <id>  # 指定デバイスで実行"
echo ""
echo "詳細は README.md を参照してください"
