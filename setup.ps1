# 自分ノート セットアップスクリプト (Windows PowerShell)

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "自分ノート セットアップ開始" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Flutterのバージョン確認
Write-Host "1. Flutter環境の確認..." -ForegroundColor Yellow
try {
    $flutterVersion = flutter --version
    Write-Host $flutterVersion
    Write-Host "✅ Flutter環境OK" -ForegroundColor Green
} catch {
    Write-Host "❌ Flutterがインストールされていません" -ForegroundColor Red
    Write-Host "   https://docs.flutter.dev/get-started/install/windows からインストールしてください" -ForegroundColor Red
    exit 1
}
Write-Host ""

# 依存関係のインストール
Write-Host "2. 依存関係のインストール..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ 依存関係インストール完了" -ForegroundColor Green
} else {
    Write-Host "❌ 依存関係のインストールに失敗しました" -ForegroundColor Red
    exit 1
}
Write-Host ""

# コード生成
Write-Host "3. コード生成（Freezed, json_serializable）..." -ForegroundColor Yellow
Write-Host "   これには数分かかる場合があります..." -ForegroundColor Gray
flutter pub run build_runner build --delete-conflicting-outputs
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ コード生成完了" -ForegroundColor Green
} else {
    Write-Host "❌ コード生成に失敗しました" -ForegroundColor Red
    exit 1
}
Write-Host ""

# フォントの確認
Write-Host "4. フォントの確認..." -ForegroundColor Yellow
$fontRegular = Test-Path "fonts\NotoSansJP-Regular.ttf"
$fontSemiBold = Test-Path "fonts\NotoSansJP-SemiBold.ttf"

if ($fontRegular -and $fontSemiBold) {
    Write-Host "✅ フォントファイルが見つかりました" -ForegroundColor Green
} else {
    Write-Host "⚠️  フォントファイルが見つかりません" -ForegroundColor Yellow
    Write-Host "   fonts\ ディレクトリに以下のファイルを配置してください:" -ForegroundColor Yellow
    Write-Host "   - NotoSansJP-Regular.ttf"
    Write-Host "   - NotoSansJP-SemiBold.ttf"
    Write-Host "   Google Fonts: https://fonts.google.com/noto/specimen/Noto+Sans+JP"
    Write-Host ""
    Write-Host "   フォントなしでも動作しますが、システムデフォルトフォントが使用されます" -ForegroundColor Gray
}
Write-Host ""

# テストの実行
Write-Host "5. テストの実行..." -ForegroundColor Yellow
flutter test
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ テスト完了" -ForegroundColor Green
} else {
    Write-Host "⚠️  一部のテストが失敗しましたが、続行します" -ForegroundColor Yellow
}
Write-Host ""

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "セットアップ完了！" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "アプリを実行するには:" -ForegroundColor White
Write-Host "  flutter run" -ForegroundColor Green
Write-Host ""
Write-Host "または、特定のデバイスで実行:" -ForegroundColor White
Write-Host "  flutter devices      # デバイス一覧" -ForegroundColor Green
Write-Host "  flutter run -d <id>  # 指定デバイスで実行" -ForegroundColor Green
Write-Host ""
Write-Host "詳細は README.md を参照してください" -ForegroundColor Gray
