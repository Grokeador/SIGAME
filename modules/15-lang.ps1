# SIGAME - texts in Japanese, Korean, Simplified Chinese, Russian and Hindi.
# Same keys as the English tables; a missing key falls back to English.
# SIHudText is built later in SI-GAME-AUTO.ps1: its texts wait in $script:SIHudTextMore.

$script:SIHudTextMore = @{}

$script:SIText['ja'] = @{
    Advanced = "詳細設定"
    AutoBoost = "AUTO-BOOST"
    BoostDiscord = "Discord のオーバーレイは閉じません。"
    BoostDone = "GAME BOOST がオンです。"
    BoostHint = "プレイ中に閉じるプログラムにチェックを入れてください。最初は何もチェックされていません。"
    BoostNoApps = "チェックされたプログラムがないため、何も閉じません。"
    BoostNothing = "よくあるバックグラウンドプログラムは今動いていません。"
    BoostPickFirst = "何もチェックされていません。BOOST LIST で閉じたいプログラムにチェックを入れ、もう一度 GAME BOOST を押してください。"
    BoostPickLabel = "BOOST LIST のプログラムにチェックを入れてください。"
    BoostPlan = "電源プラン: {0}"
    BoostResult = "+{0} MB の空き RAM"
    BottleneckDetails = "CPU {0} - GPU {1} - RAM {2} - ディスク {3}"
    BottleneckLine = "一番の制限: {0}"
    BottleneckOk = "一番の制限: なし。この PC は問題なさそうです。"
    BtnApplyChecked = "チェックを適用"
    BtnBoost = "GAME BOOST"
    BtnGameOver = "GAME OVER"
    BtnGaming = "ゲーミングプリセット"
    BtnMeasure = "測定"
    BtnOpenLog = "ログフォルダを開く"
    BtnOptimize = "最適化"
    BtnPickGame = "ゲームを追加"
    BtnRefresh = "状態を更新"
    BtnRestorePoint = "復元ポイント"
    BtnSaveCard = "結果を保存"
    BtnUndoAll = "すべて元に戻す"
    CardAfter = "後"
    CardBefore = "前"
    CardMade = "SIGAME で作成 - YouTube @SINEWS-q5x"
    CardNoMeasure = "まだ測定なし"
    CardSaved = "シェアカードを保存しました: {0}"
    CardTitle = "SIGAME - 私の結果"
    FooterBase = "SIGAME by SI NEWS。ログ: {0}"
    GameEpic = "Epic Games"
    GameFullscreen = "全画面最適化オフ"
    GameGpu = "GPU 高パフォーマンス"
    GameNothing = "この PC に Steam または Epic のゲームが見つかりませんでした。"
    GameOverDone = "電源プランと閉じたプログラムが元に戻りました。"
    GameSteam = "Steam"
    LabelDns = "DNS 応答"
    LabelFreeRam = "空き RAM"
    LabelSpeed = "ダウンロード速度"
    LabelStartupApps = "有効なスタートアップアプリ"
    LimitDisk = "システムディスクの空き容量が 15% 未満"
    LimitGpu = "内蔵グラフィックス"
    LimitHdd = "システムディスクがハードディスク (HDD)"
    LimitNone = "大きな問題なし: {0}"
    LimitRam = "RAM {0} GB"
    OptimizeHint = "ワンクリックで、この PC に安全な調整をすべて適用。"
    ProveIt = "証明する"
    SectionBoost = "BOOST LIST"
    SectionGames = "あなたのゲーム"
    SectionMachine = "あなたの PC"
    SectionNetwork = "ネットワークとダウンロード"
    SectionPerGame = "ゲームごと"
    SectionStartup = "スタートアップアプリ"
    SectionTemp = "一時ファイル"
    StatusDone = "完了"
    StatusMeasuring = "測定中 ..."
    StatusPreparing = "システムの復元ポイントと JSON バックアップを作成し、各調整の実際の状態を読み取っています ..."
    StatusProgress = "{0} / {1}"
    StatusReady = "準備完了。調整にチェックを入れて適用を押すか、ゲーミングプリセットを使ってください。"
    StatusStarting = "SIGAME を起動中 ..."
    StatusWorking = "SIGAME はまだ起動中です。少しお待ちください。"
    Subtitle = "Windows 10 / Windows 11 のゲーミング調整"
    TrustFooter = "オープンソース。すべての変更は元に戻せます。作成した復元ポイント: {0}"
    TrustFooterWaiting = "オープンソース。すべての変更は元に戻せます。復元ポイント: 待機中 ..."
}
$script:SICommunityText['ja'] = @{
    AddDone = "ゲームをリストに追加しました: {0}。最適化 または プレイ を押して最適化してください。"
    AddFail = "ゲームを追加できませんでした: {0}"
    AddLauncher = "{0} はゲームではなくランチャーのようです。SIGAME にはゲーム本体の exe が必要です (ゲームフォルダ内、多くは Bin または Binaries フォルダ)。`n`nそれでも {0} を追加しますか?"
    AddTitle = "追加するゲームの実行ファイル (.exe) を選んでください"
    AskAfterAdd = "ゲームを追加しました: {0}。SI NEWS にこのゲームの究極 SI PRESET を作ってほしいですか?"
    BtnFeedback = "ゲームのリクエスト / フィードバック"
    BtnPreset = "SI PRESET"
    BtnPresets = "SI PRESETS"
    BtnRequest = "リクエスト"
    GamesScanning = "この PC のゲームを探しています..."
    PresetApplied = "適用済み"
    PresetApply = "適用"
    PresetConfirm = "{0} - {1}`n`n{2}`n`n今すぐ適用しますか?"
    PresetDone = "SI PRESET {0} を適用しました。詳細は SI-GAME.log にあります。"
    PresetFail = "SI PRESET {0} は適用されませんでした: {1}"
    PresetPickGame = "{0} がこの PC で見つかりませんでした。`n`n{1}`n`nはい = ゲームの .exe の場所を SIGAME に教えて、もう一度適用`nいいえ = 閉じる"
    PresetPickTitle = "{0} の .exe はどこですか?"
    PresetRunning   = "{0} が起動しています。`n`n{1}`n`n今ゲームを閉じてから:`nはい = もう一度適用`nいいえ = キャンセル"
    PresetFound = "この PC で見つかりました"
    PresetNotFound = "見つかりません"
    PresetUndoAsk = "SI PRESET {0} はすでに適用されています。`n`nはい = 元の設定に戻す (元に戻す)`nいいえ = もう一度適用する"
    PresetsAuto = "新しい SI PRESETS をダウンロードしました: {0}"
    PresetsGot = "SI PRESETS を {0} 件ダウンロードしました。"
    PresetsIntro = "SI NEWS の動画で作った究極の設定です。見つかった = そのゲームがこの PC にあります。"
    PresetsNew = "新規または更新された SI PRESETS が GitHub に {0} 件あります:`n`n{1}`n`n今すぐダウンロードしますか?"
    PresetsNone = "この検索に合うプリセットはありません。"
    PresetsOffline = "GitHub に接続できませんでした: {0}"
    PresetsSearch = "ゲームを検索..."
    PresetsTitle = "SI PRESETS"
    PresetsUpToDate = "プリセットは最新です ({0})。"
    PresetsUpdate = "新しいプリセットを確認"
    ReqCancel = "キャンセル"
    ReqGame = "ゲーム (SIGAME が見つけていないものも可):"
    ReqIntro = "調整してほしいゲームと、その目的を SI NEWS に教えてください。リクエストの多いゲームは SIGAME に究極プリセットが入ります。"
    ReqMessage = "ほかに何かありますか? (任意)"
    ReqNoGame = "まずゲーム名を書いてください。"
    ReqPreview = "送信される内容:"
    ReqSend = "送信"
    ReqSent = "SI NEWS にリクエストを送りました: {0}。ありがとうございます!"
    ReqTitle = "SI PRESET をリクエスト"
    ReqWants = "何をしたいですか?"
    TelemetryOff = "匿名統計 オフ。"
    TelemetryOn = "匿名統計 オン: 週に一度、SI NEWS はあなたのゲーム名と CPU/GPU のモデル、RAM を受け取ります (ID なし、ファイルなし)。次の SI PRESETS を選ぶためです。"
    TelemetryTurnOff = "オフにする"
    TelemetryTurnOn = "オンにする"
    TrayText = "Auto-Boost がバックグラウンドでゲームを見張っています。"
    TrayTitle = "SIGAME はトレイで動作中です"
    UpdateAsk = "GitHub に SIGAME {0} があります (このコピーは {1})。`n`n{2}`n`n今すぐ更新しますか? 設定、バックアップ、プリセットはそのまま残ります。"
    UpdateBusy = "SIGAME {0} をダウンロード中..."
    UpdateDone = "SIGAME {0} をインストールしました。SIGAME を再起動します。"
    UpdateFail = "更新はインストールされず、何も変更されていません: {0}"
    UpdatedTo = "SIGAME は {0} に自動更新されました。"
    WantFps = "FPS を上げたい"
    WantLoad = "読み込みを速く"
    WantLowEnd = "低スペック PC で遊べるように"
    WantStutter = "カクつき / クラッシュを直す"
    WantUltra = "メニューの上限を超えるグラフィック"
    WantWide = "ウルトラワイド / 144 Hz 以上"
    WhatsNew = "SIGAME は {0} に自動更新されました。`n`n新機能:`n{1}"
}
$script:SIFpsText['ja'] = @{
    BtnFps = "FPS"
    FpsAutoAsk = "プレイ でゲームを起動するたびに FPS を自動測定しますか?`n`nSIGAME はゲームの読み込みを 90 秒待ち、ポップアップなしで 60 秒測定し、短い通知を出して結果カードを保存します。はい = オン、いいえ = オフ (FPS ボタンは引き続き使えます)。"
    FpsAutoDone = "{0}: 平均 {1} FPS、1% low {2} FPS。"
    FpsAutoVBetter = "前回より速い。"
    FpsAutoVMixed = "前回と比べてまちまち。"
    FpsAutoVNoise = "前回と比べて実質的な変化なし。"
    FpsAutoVWorse = "前回より遅い: ゲームを閉じると、それ以降に追加したプリセットを元に戻すか SIGAME が尋ねます。"
    FpsBest = "`n`n直近 {0} 回の測定で最高: 平均 {1} FPS、1% low {2} FPS ({3}){4}"
    FpsBestSet = "、SI PRESETS: {0}"
    FpsBoundBal = "`n`nボトルネック: バランス良好 (グラフィックカードは各フレームの {0}% 稼働)。"
    FpsBoundCPU = "`n`nボトルネック: CPU または FPS 上限 (グラフィックカードは各フレームの {0}% しか稼働していません)。まず FPS 上限 / V-Sync を確認してください。ここではグラフィック設定を上げても FPS はほぼ落ちません。"
    FpsBoundGPU = "`n`nボトルネック: GPU (グラフィックカードは各フレームの {0}% 稼働)。FPS を上げるには解像度、影、アップスケーリング品質を下げてください。CPU の調整は効きません。"
    FpsBusy = "FPS 測定はすでに実行中です。"
    FpsCard = "`n`n結果カードを {0} に保存してコピーしました: Discord や Reddit に Ctrl+V で貼り付けてください。"
    FpsCompare = "`n`n前回の測定 ({0}): 平均 {1} FPS、1% low {2} FPS`n変化: 平均 {3}、1% low {4}"
    FpsGetTool = "FPS を測定するため、SIGAME は PresentMon (Intel、オープンソース MIT、1 MB) を公式 GitHub ページからダウンロードし、SHA-256 フィンガープリントを確認します。`n`n今すぐダウンロードしますか?"
    FpsInput = "`n入力から表示まで: {0} ms (中央値、測定中のキーとマウス操作から)。"
    FpsKeyNoGame = "SIGAME リストのゲームは動いていません。"
    FpsKeyNoTool = "PresentMon を取得するため、まず SIGAME で FPS を一度押してください。"
    FpsKeyStart = "{0}: {1} 秒測定中、プレイを続けてください。"
    FpsNoFrames = "{0} からフレームが来ません: 測定中はゲームを画面に表示したまま、もう一度試してください。"
    FpsNotRun = "{0} は動いていません。`n`nゲームを起動してから FPS をクリックしてください: SIGAME はゲームに戻れるよう {1} 秒待ち、プレイ中に {2} 秒測定します。"
    FpsPresets = "`n`n有効な SI PRESETS: {0}"
    FpsPro = "`n0.1% low: {0} FPS`n最も遅いフレーム: {1} ms`nカクつき: {2} (中央値の 2 倍より遅いフレーム)"
    FpsProShort = "`n最も遅いフレーム: {0} ms`nカクつき: {1} (中央値の 2 倍より遅いフレーム)"
    FpsResult = "{0}`n`n平均: {1} FPS`n1% low: {2} FPS`n({4} 秒で {3} フレーム)"
    FpsShared = "`n`n匿名統計 オン: この数値は CPU/GPU のモデルと一緒に SI NEWS に送られます (ファイルなし、ID なし)。"
    FpsStart = "{0} の FPS 測定`n`n今すぐゲームに戻って普通にプレイしてください。{1} 秒後に始まり {2} 秒続きます。終わると SIGAME が結果を表示します。"
    FpsStatus = "{0} の FPS を測定中... ゲームに戻ってプレイしてください。"
    FpsStutCmp = "`n以前のカクつき: {0}、今: {1}"
    FpsTip = "プレイ中にこのゲームの FPS を測定します (60 秒)。SI PRESET の前後で測定してください。"
    FpsTitle = "SIGAME FPS"
    FpsToolBad = "PresentMon のダウンロードに失敗したか、フィンガープリントが一致しません: 何も実行していません。"
    FpsUndoAsk = "SI PRESET {0} の後に FPS が下がりました。`n`n今すぐ元の設定に戻しますか (元に戻す)? その後ゲームを再起動して、もう一度測定してください。"
    FpsUndoDone = "SI PRESET {0} を元に戻しました: 元の設定に戻っています。ゲームを再起動して、もう一度測定してください。"
    FpsVBetter = "`n`n判定: 前回の測定より速い。"
    FpsVMixed = "`n`n判定: まちまち。平均と 1% low が逆方向に動きました: ゲームの同じ場所でもう一度測定してください。"
    FpsVNoise = "`n`n判定: 実質的な変化なし。SIGAME は平均または 1% low で {0}% 以上の変化だけを数えます。"
    FpsVUnsteady = "`n`n判定: はっきりした変化なし。何も変えていない 1 回の測定の中でも、平均は {0}%、1% low は {1}% 動きました: それより小さい差は数えません。ほかに何も開かず、同じ場面でもう一度測定してください。"
    FpsVWorse = "`n`n判定: 前回の測定より遅い。最後のプリセットか調整を元に戻して、もう一度測定してください。"
}
$script:SIGuardText['ja'] = @{
    Line = "GUARD: {0} 件の最適化が無効になっています ({1})。{2} を押して再適用してください。"
    Title = "SIGAME GUARD"
}
$script:SIProText['ja'] = @{
    BtnDriver = "{0} のドライバーページ"
    BtnExport = "プロファイルを書き出す"
    BtnImport = "プロファイルを読み込む"
    BtnWhatsNew = "新機能"
    BtnZip = "サポート zip"
    DriverTip = "GPU メーカーの公式ドライバーダウンロードページを開きます。"
    ExportDone = "プロファイルを保存しました:`n{0}"
    Gpu = "GPU: {0}  -  ドライバー {1} ({2})"
    HintBattery = "{0} がバッテリーで起動しました。フルスピードにするには充電器をつないでください。"
    HintPreset = "{0} の SI PRESET `"{1}`" が準備できていて、まだ適用されていません。SIGAME > SI PRESETS を開いてください。"
    ImportBad = "このファイルは SIGAME のプロファイルではありません。"
    ImportDone = "プロファイルを読み込みました: ブーストリストに {0} 本のゲーム。"
    ImportPreset = "このプロファイルには、ここで見つかってまだ適用されていないゲームの SI PRESETS が {0} 件あります。今すぐ適用しますか? それぞれ先に確認します。"
    LaunchOpt = "{0} にはあと 1 ステップ: 起動オプション {1} をコピーしました。`n`nSteam で: ゲームを右クリック > プロパティ > 起動オプション に貼り付けてください (Ctrl+V)。"
    NoNotes = "まだメモはありません: 次の更新の後に表示されます。"
    PowerAc = "電源: AC 電源に接続。"
    PowerBat = "電源: バッテリー駆動 ({0}%)。プレイ前に充電器をつないでください: 多くのノート PC はバッテリーで CPU と GPU を制限します。"
    PowerNone = "電源: バッテリーなし (デスクトップ)。"
    ProfileTip = "ブーストリスト、適用済みの SI PRESETS、匿名統計の選択を 1 つのファイルに: 保管するか、新しいインストールの後に読み込んでください。"
    Title = "PC チェックと PRO ツール"
    VoteDown = "このプリセットは合わない"
    VoteLocal = "{0} への投票はここに保存しました。匿名統計がオフなので送信されません。"
    VoteThanks = "ありがとう、{0} への投票を送信しました。"
    VoteUp = "このプリセットは効果あり"
    ZipDone = "デスクトップに保存しました:`n{0}`n`nSIGAME のレポートとログが入っています。パスワードは入っていません。ログにはフォルダのパスが含まれることがあります: 共有する前に確認してください。"
    ZipFail = "サポート zip を作れませんでした: {0}"
    ZipTip = "SIGAME のレポートとログを 1 つの zip にしてデスクトップに置きます。GitHub の issue に添付できます。"
}
$script:SIHudTextMore['ja'] = @{
    AuditInitSub = "システム調整、ネットワーク遅延、インストール済みゲームを確認中..."
    AuditInitTitle = "PC をスキャン中..."
    AuditNeedFmt = "PC の状態: 最適化が必要 ({0}% - 調整 {1}/{2}、ゲーム {3}/{4})"
    AuditOptFmt = "PC の状態: {0}% 最適化済み (調整 {1}/{2}、ゲーム {3}/{4})"
    AuditPartFmt = "PC の状態: 一部最適化済み ({0}% - 調整 {1}/{2}、ゲーム {3}/{4})"
    AuditSubNeedFmt = "検出したプロファイル: {0}。{1} 件の最適化が準備できています。{2} を押すとすべて自動で最適化します。"
    AuditSubOptFmt = "有効なプロファイル: {0}。PC とゲームは最高のパフォーマンスに調整されています。"
    AutoStartWindows = "Windows と一緒に起動 (Auto-Boost 付きでシステムトレイに最小化)"
    BadgeActive = "[有効]"
    BadgePending = "[保留中]"
    BarGames = "ゲームと GPU 最大"
    BarKernel = "カーネルとシステム"
    BtnAddGame = "+ ゲームを追加 (.exe)"
    BtnInspect = "調べる"
    BtnOptimize = "最適化"
    BtnPlay = "プレイ"
    BtnRebootNow = "今すぐ再起動"
    BtnTest = "テスト"
    BtnUndo = "すべて元に戻す"
    Card1Title = "1. フレームタイム測定と有効なカーネル調整"
    Card2Sub = "最適化で、すべてのゲームに高パフォーマンス GPU、高い CPU/IO 優先度、全画面の遅延なし、RAM Auto-Boost が適用されます。"
    Card2Title = "2. 検出した PC ゲーム"
    Card2TitleFmt = "2. 検出した PC ゲーム ({0} 件、{1} 件最適化済み)"
    DiskFreeFmt = "{0} (空き {1} GB)"
    GameNeedBadge = "[最適化が必要]"
    GameOptBadge = "[最適化済み]"
    GamesEmpty = "ストアからゲームは自動検出されませんでした。`"+ ゲームを追加 (.exe)`" で好きなゲームを追加できます。"
    GaugePing = "PING MS"
    GaugeReactivity = "反応性 %"
    GaugeTimer = "タイマー MS"
    HeaderBackupInit = "バックアップ: 確認中..."
    HeaderRestoreInit = "復元ポイント: 確認中..."
    HealthChecking = "ゲーミングの健全性を確認中 (GPU ドライバー、VBS、ページファイル)..."
    HwDetecting = "ハードウェアを検出中..."
    HwSummaryFmt = "CPU: {0}`nGPU: {1}`nRAM: {2}  |  ディスク: {3}  |  プロファイル: {4}"
    LeftHudHeader = "システム測定 // PC の状態"
    LogHeader = "詳細ログを表示 (ログ)"
    MetricStartup = "  |  スタートアップ: "
    ModeMaxFps = "最大 FPS"
    ModeSession = "このセッションのみ (レジストリなし)"
    ModeStreaming = "配信"
    RamDoneFmt = "RAM Panic Boost 完了: +{0} MB 解放 (スタンバイリスト + ワーキングセット)、タイマー 0.5ms。"
    ReadyStatusFmt = "準備完了。{0} を押すと PC、ネットワーク、ゲームを自動で最適化します。"
    RebootBannerText = "HAGS、BCD、CPU 優先度 26hex を有効にするには再起動をおすすめします。"
    RebootConfirmMsg = "すべてのハードウェアとネットワークの最適化を適用するため、今すぐ Windows を再起動しますか?"
    RebootConfirmTitle = "Windows を再起動"
    RightHudHeader = "ハードウェア診断とゲーミングモード"
    StatusStarting = "起動中..."
    SubHeader = "CYBER-HUD カーネル & eスポーツ オプティマイザー"
    TabDashboard = "ダッシュボード HUD"
    TabInspect = "透明性とアンチチート"
    TabKernel = "カーネルと調整"
    TabRam = "RAM 解放"
    TrustInit = "SIGAME セキュリティシールド: 自動 JSON バックアップ + 復元ポイント + アンチチート 100% 安全"
    UndoConfirmMsg = "バックアップから PC とゲームの元の設定をすべて戻しますか?"
    UndoConfirmTitle = "すべて元に戻す"
    UndoDoneMsg = "すべての変更 (Hard/BCD 調整を含む) を元に戻しました。"
}
$script:SITweakText['ja'] = @{
    GameMode = @("ゲームモード", "Windows が実行中のゲームを優先し、リソースを回します。")
    MouseAcceleration = @("マウスの加速", "マウスの加速をオフにし、ポインターが狙いを通り過ぎないようにします。")
    BackgroundApps = @("バックグラウンドアプリ", "Microsoft Store アプリがバックグラウンドで動くのを止めます。")
    VisualEffects = @("視覚効果", "視覚効果をパフォーマンス優先に設定します。")
    DeliveryOptimization = @("配信の最適化", "Windows があなたの回線を使って他の PC に更新を送るのを止めます。")
    Telemetry = @("テレメトリ", "Microsoft のテレメトリ、エラー報告サービス、広告 ID をオフにします。")
    ActivityHistory = @("アクティビティの履歴", "Windows がアクティビティを公開・送信するのを止めます。")
    MultiplaneOverlay = @("Multiplane Overlay", "一部のグラフィックカードは Windows のオーバーレイと相性が悪いです。MPO の動作を選んでください。")
    Widgets = @("ウィジェット", "タスクバーからウィジェットパネルを削除します。元に戻すで戻ります。")
    WindowsAI = @("Windows AI / Recall", "AI 設定を隠し、Recall 機能と AI サービスをオフにします。")
    UltimatePerformance = @("究極のパフォーマンス", "電源プラン「究極のパフォーマンス」を追加して有効にします。ノート PC ではスキップします。")
    GameDVR = @("Game Bar のキャプチャ", "Game Bar のバックグラウンド録画をオフにし、ゲームが裏で録画されないようにします。")
    HAGS = @("ハードウェア アクセラレータによる GPU スケジューリング", "ハードウェア アクセラレータによる GPU スケジューリング (HAGS)。再起動が必要です。")
    WindowedGameOptimizations = @("ウィンドウゲームの最適化", "Windows が全画面最適化をウィンドウモードのゲームにも適用します。")
    MemoryIntegrity = @("メモリ整合性", "コア分離 (HVCI)。表示のみで、SIGAME は変更しません。")
    TCPAutoTuning = @("TCP 受信ウィンドウの自動調整", "TCP 受信ウィンドウがほぼすべての状況で大きくなれるようにします。Windows の既定は `"normal`" です。")
    DNSServer = @("DNS サーバー", "今使っているネットワークアダプターの DNS を設定します。先に詳細設定の DNS テストをしてください。")
    NetworkThrottling = @("ネットワーク調整インデックス", "Windows はネットワークの 10% をバックグラウンド用に確保しています。この確保をなくします。再起動が必要です。")
    SystemResponsiveness = @("システムの応答性", "Windows はプロセッサの 20% をバックグラウンド用に確保しています。これを 10% にし、ゲームの取り分を増やします。再起動が必要です。")
    TransparencyEffects = @("透明効果", "ウィンドウの透明効果をオフにします。設定 > 個人用設定 > 色 と同じ項目です。")
    HibernationOff = @("休止状態", "休止状態をオフにし、hiberfil.sys の容量を解放します。ノート PC にはおすすめしません。")
    TaskbarEndTask = @("タスクバーのタスクの終了", "タスクバーの右クリックメニューに「タスクの終了」を追加し、固まったゲームを 1 クリックで閉じられます。Windows 11 のみ。")
    MmcssGamesTask = @("Games タスクの優先度 (MMCSS)", "Windows の Games タスクに High カテゴリ、優先度 6、高い I/O 優先度を設定します。元に戻すであなたの値に戻ります。再起動が必要です。")
    LongPaths = @("長いファイルパス (260 文字超)", "対応する Windows とアプリで 260 文字を超えるパスを使えるようにし、深い MOD やゲームのフォルダーがパスが長すぎるエラーで失敗しなくなります。元に戻すであなたの値に戻ります。")
    VerboseStatus = @("起動とシャットダウンの詳細メッセージ", "起動、シャットダウン、サインイン、サインアウト時に Windows が何をしているかを表示し、どの手順が遅いか止まっているかがわかります。元に戻すであなたの値に戻ります。")
    CrashNoAutoReboot = @("クラッシュ後にブルースクリーンで止める", "システムがクラッシュしたとき、すぐに再起動せずブルースクリーンで止まり、ゲームのクラッシュの原因ドライバーを示す停止コードを読めます。元に戻すであなたの値に戻ります。")
    AccessHotkeysOff = @("ゲーム中の固定キーのショートカットをオフ", "固定キー (SHIFT を 5 回)、フィルターキー (右 SHIFT を 8 秒)、切り替えキー (NUM LOCK 長押し) を開くショートカットをオフにし、ゲームがデスクトップに戻されることがなくなります。機能自体はそのままです。元に戻すでショートカットが戻ります。")
    NtfsLastAccessOff = @("NTFS 最終アクセス日時の更新をオフ", "NTFS ドライブでフォルダーを一覧表示するとき、Windows が各フォルダーの最終アクセス日時を更新しなくなり、大きなゲームや MOD のフォルダーの一覧表示でディスクへの書き込みが減ります。元に戻すであなたの値に戻ります。再起動が必要です。")
    PcieAspmOff = @("PCIe リンクの省電力をオフ", "アクティブな電源プランの PCI Express リンク状態の電源管理を、電源接続時とバッテリー時の両方でオフにします。アイドル中の PCIe リンク (グラフィックス カード、NVMe ドライブ) が低電力状態に入りません。消費電力は増え、特にノート PC で目立ちます。UNDO で元の値に戻ります。")
    DiskIdleOff = @("ハードディスクを停止しない", "アクティブな電源プランの「次の時間が経過後ハード ディスクの電源を切る」を、電源接続時とバッテリー時の両方で 0 = なし にします。ゲームが読み込み中にハードディスクが停止して再び回転し始めることがありません。消費電力は増え、特にノート PC で目立ちます。UNDO で元の値に戻ります。")
    CoreParkingOff = @("CPU コアパーキングをオフ", "アクティブな電源プランのパーキングされない最小コア数 (CPMinCores) を、電源接続時とバッテリー時の両方で 100% にします。Microsoft は 100% でコアパーキングのアルゴリズムが無効になると説明しているため、すべての論理プロセッサがアクティブのままになります。2 種類のコアを持つ CPU では 2 つ目のクラスにも適用します。消費電力は増えます。UNDO で元の値に戻ります。")
    MinProcessorState100 = @("電源接続時の最小プロセッサの状態 100%", "電源接続時に、アクティブな電源プランの最小プロセッサの状態を 100% にします。プレイ中に CPU が最大パフォーマンス状態より下がりません。2 種類のコアを持つ CPU では 2 つ目のクラスにも適用します。バッテリー時の値はそのままです。消費電力と発熱が増えます。UNDO で元の値に戻ります。")
    BoostAggressive = @("電源接続時のプロセッサ ブースト モードを積極的に", "電源接続時に、アクティブな電源プランのプロセッサ パフォーマンスのブースト モードを「積極的」にします。Microsoft は、積極的では CPPC プロセッサで OS が最大ブーストを選び、有効では目標ブーストを選ぶと説明しています。バッテリー時の値はそのままです。消費電力と発熱が増えます。UNDO で元の値に戻ります。")
    AhciLinkActive = @("電源接続時に SATA リンクの省電力をオフ", "電源接続時に、アクティブな電源プランの AHCI リンク電源管理 - HIPM/DIPM を「アクティブ」にします。Microsoft は、アクティブでは AHCI (SATA) 接続のディスクと SSD にリンク電源管理が使われないと説明しています。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    DeviceIdlePerformance = @("電源接続時のデバイス アイドル ポリシーをパフォーマンスに", "電源接続時に、アクティブな電源プランのデバイス アイドル ポリシーを「パフォーマンス」にします。Microsoft は、パフォーマンスでは Windows カーネルの電源マネージャーが監視するデバイスに省電力用ではなくパフォーマンス用のアイドル タイムアウトが使われると説明しています。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    EnergyPreferencePerformance = @("電源接続時に CPU のエネルギー設定をパフォーマンス優先に", "電源接続時に、アクティブな電源プランの PerfEnergyPreference をすべてのプロセッサ クラスで 0 にします。Microsoft は、0 ではエネルギー パフォーマンス設定レジスタがパフォーマンス優先に設定されると説明しています。CPPC バージョン 2 で自律モードが有効なシステムで動作します。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    IncreasePolicyRocket = @("電源接続時に CPU の速度を一気に最高状態へ", "電源接続時に、アクティブな電源プランの PerfIncreasePolicy をすべてのプロセッサ クラスで Rocket にします。Microsoft は、この値では CPU がより高い性能を必要とするときに段階的ではなく最速のパフォーマンス状態が選ばれると説明しています。自律パフォーマンス状態が有効なシステムには適用されないと Microsoft は記載しています。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    LatencyHintMax = @("電源接続時にクリックとタッチで CPU を全速に", "電源接続時に、アクティブな電源プランの PerfLatencyHint をすべてのプロセッサ クラスで 100% にします。Microsoft は、遅延感度ヒントはマウス ボタンを離す操作やタッチ ジェスチャなどのイベントで生成され、そのときシステム全体の性能が設定したレベルまで上がると説明しています。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    DutyCyclingOff = @("電源接続時に CPU のデューティ サイクリングをオフ", "電源接続時に、アクティブな電源プランの DutyCycling を「無効」にします。Microsoft は、無効ではプロセッサのデューティ サイクリングが許可されないと説明しています (対応システムのみ)。バッテリー時の値はそのままです。UNDO で元の値に戻ります。")
    WakeTimersOff = @("スリープ解除タイマーをオフ (電源プラン)", "アクティブな電源プランの「スリープ解除タイマーの許可」(RTCWAKE) を電源接続時とバッテリー駆動時の両方で「無効」に設定し、スケジュールされたタスクが PC をスリープから起こさないようにします。Windows の値: 0 = 無効、1 = 有効、2 = 重要なスリープ解除タイマーのみ。Microsoft は msched.admx で、OS のスリープ解除ポリシーが明示的に無効な場合、自動メンテナンスのスリープ解除ポリシーは効果がないと説明しています。UNDO で元の値に戻します。")
    FastStartupOff = @("高速スタートアップをオフ", "HiberbootEnabled を 0 にします。これは Microsoft が高速スタートアップを無効にする値として説明しているもので、シャットダウン時に高速スタートアップが使われなくなります。UNDO で元の値に戻ります。")
    PowerThrottlingOff = @("Power Throttling をオフ", "Microsoft のポリシー Turn off Power Throttling を有効にします。Microsoft の説明: このポリシーを有効にすると Power Throttling はオフになります。無効または未構成の場合は、ユーザーがこの設定を制御します。Microsoft はこのポリシーを Pro、Enterprise、Education エディション向けとしています。UNDO で元の値に戻ります。")
    FeedbackNotificationsOff = @("フィードバック通知なし", "Microsoft のポリシー Do not show feedback notifications を有効にします。Microsoft の説明: このポリシーを有効にすると、ユーザーにはフィードバック Hub アプリによるフィードバック通知が表示されなくなります。UNDO で元の値に戻ります。")
    TailoredExperiencesOff = @("診断データによるカスタマイズなし", "Microsoft のポリシー Do not use diagnostic data for tailored experiences をあなたのユーザーで有効にします。Microsoft の説明: このポリシーを有効にすると、Windows はこのデバイスの診断データを使ってロック画面のコンテンツ、Windows のヒント、Microsoft のコンシューマー機能などをカスタマイズしません。ヒントやオファーは表示されますが、関連性が低くなる場合があります。UNDO で元の値に戻ります。")
    ThirdPartySuggestionsOff = @("Windows スポットライトでサードパーティの提案なし", "Microsoft のポリシー Do not suggest third-party content in Windows spotlight をあなたのユーザーで有効にします。Microsoft の説明: このポリシーは、ロック画面のスポットライト、スタート メニューのおすすめアプリ、Windows のヒントなど Windows スポットライト機能でのサードパーティ発行元のアプリやコンテンツの提案を制御します。Microsoft の機能、アプリ、サービスの提案は表示される場合があります。UNDO で元の値に戻ります。")
    SearchLocationOff = @("検索で位置情報を使わない", "Microsoft のポリシー Allow search and Cortana to use location を許可しない (0) に設定します。Microsoft の説明: このポリシーは検索と Cortana が位置情報に基づく結果を提供できるかを決め、0 が最も制限の強い値です。検索は位置情報を使いません。UNDO で元の値に戻ります。")
    RemovableDriveIndexingOff = @("リムーバブル ドライブをインデックスしない", "Microsoft のポリシー Do not allow locations on removable drives to be added to libraries を有効にします。Microsoft の説明: このポリシーを有効にすると、リムーバブル ドライブ上の場所はライブラリに追加できず、インデックスも作成できません。UNDO で元の値に戻ります。")
    ClipboardHistoryOff = @("クリップボードの履歴オフ", "Microsoft のポリシー Allow Clipboard History を許可しない (0) に設定します。Microsoft の説明: このポリシーはクリップボードの内容の履歴をメモリに保存できるかを決め、無効にすると履歴は保存されません。変更はすぐに有効になります。Win+V に履歴は表示されません。UNDO で元の値に戻ります。")
    CrossDeviceClipboardOff = @("デバイス間でクリップボードを同期しない", "Microsoft のポリシー Allow Clipboard synchronization across devices を許可しない (0) に設定します。Microsoft の説明: このポリシーを無効にすると、デバイス同士でクリップボードの内容を共有できません。0 が最も制限の強い値で、変更はすぐに有効になります。UNDO で元の値に戻ります。")
    CortanaOff = @("Cortana オフ", "Microsoft のポリシー Allow Cortana を許可しない (0) に設定します。Microsoft の説明: この設定を無効にすると Cortana はオフになり、デバイス上の検索は引き続き使えます。UNDO で元の値に戻ります。")
    FindMyDeviceOff = @("デバイスの検索をオフ", "Microsoft のポリシー Turn On/Off Find My Device を許可しない (0) に設定します。Microsoft の説明: デバイスの検索がオンのとき、デバイスとその位置はクラウドに登録されます。オフのときは登録されず、デバイスの検索機能は動作しません。UNDO で元の値に戻ります。")
    BrowserSyncOff = @("ブラウザー設定を同期しない", "Microsoft のポリシー Do not sync browser settings を Disable Syncing (2) に設定します。Microsoft の説明: この PC との間で「ブラウザー」グループが同期されなくなり、履歴やお気に入りなどの情報は同期されず、「設定の同期」ページでオフになります。UNDO で元の値に戻ります。")
    OnlineSpeechOff = @("オンライン音声認識オフ", "Microsoft のポリシー Allow users to enable online speech recognition services を許可しない (0) に設定します。Microsoft の説明: このポリシーを無効にすると音声サービスは無効になり、ユーザーは設定から有効にできません。0 が最も制限の強い値です。UNDO で元の値に戻ります。")
    AdvertisingIdPolicyOff = @("広告 ID を全員でオフ (ポリシー)", "Microsoft のポリシー Turn off the advertising ID を PC 全体で有効 (1) にします。Microsoft の説明: このポリシーを有効にすると広告 ID はオフになり、アプリはアプリ間のエクスペリエンスに ID を使えません。通常の広告 ID の tweak はあなたのユーザーだけを変更し、これはデバイスのポリシーです。UNDO で元の値に戻ります。")
    SearchHighlightsOff = @("検索のハイライトをオフ", "Microsoft のポリシー Allow search highlights をオフ (0) にします。Microsoft の説明: この設定を無効にすると、検索ホームとタスクバーの検索ボックス (Windows 10) またはスタート メニューの検索ボックス (Windows 11) の検索のハイライトがオフになります。UNDO で元の値に戻ります。")
    WebSearchResultsOff = @("Windows 検索で Web の結果なし", "Microsoft のポリシー Do not search the web or display web results in Search を許可しない (0) に設定します。Microsoft の説明: ユーザーが検索でクエリを実行しても Web では検索されず、Web の結果は表示されません。UNDO で元の値に戻ります。")
    MapsAutoUpdateOff = @("マップの自動ダウンロードなし", "Microsoft のポリシー Turn off Automatic Download and Update of Map Data を強制オフ (0) にします。Microsoft の説明: マップ データの自動ダウンロードと更新を無効にします。システム > オフライン マップ で確認できます。UNDO で元の値に戻ります。")
    WerPolicyOff = @("Windows エラー報告をオフ (ポリシー)", "Microsoft のポリシー Disable Windows Error Reporting を有効 (1) にします。Microsoft の説明: ソフトウェアが動作を停止したり失敗したりしても、レポートは収集されず Microsoft に送信されません。また、コントロール パネルのセキュリティとメンテナンスで解決策の情報は利用できません。UNDO で元の値に戻ります。")
    WerAdditionalDataOff = @("エラー報告の追加データなし", "Microsoft のポリシー Do not send additional data を有効 (1) にします。Microsoft の説明: Windows エラー報告のレポートに対する Microsoft からの追加データ要求は、ユーザーに通知せずに自動的に拒否されます。UNDO で元の値に戻ります。")
    TileNotificationsOff = @("ライブ タイル通知をオフ", "Microsoft のポリシー Turn off tile notifications をあなたのユーザーで有効 (1) にします。Microsoft の説明: アプリとシステム機能はスタート画面のタイルとタイル バッジを更新できなくなります。再起動は不要です。UNDO で元の値に戻ります。")
    LinguisticDataOff = @("手書きと入力のデータを Microsoft に送らない", "Microsoft のポリシー Improve inking and typing recognition を許可しない (0) に設定します。Microsoft の説明: このポリシーは、Windows で動作するアプリとサービスの言語認識と候補機能を改善するために、手書きと入力のデータを Microsoft に送信する機能を制御します。UNDO で元の値に戻ります。")
    GameDvrPolicyOff = @("ゲームの録画を全員でオフ (ポリシー)", "Microsoft のポリシー Enables or disables Windows Game Recording and Broadcasting を PC 全体で許可しない (0) に設定します。Microsoft の説明: この設定を無効にすると Windows のゲーム録画は許可されません。通常の Game DVR の tweak はあなたのユーザーだけを変更し、これはデバイスのポリシーです。UNDO で元の値に戻ります。")
    FontProvidersOff = @("オンラインのフォントをダウンロードしない", "Microsoft のポリシー Enable Font Providers を許可しない (0) に設定します。Microsoft の説明: fs.microsoft.com への通信はなく、ローカルにインストールされたフォントだけが使えます。再起動後 (または FontCache サービスの再起動後) に有効です。UNDO で元の値に戻ります。")
    PhoneLinkOff = @("スマートフォンと PC のリンクをオフ", "Microsoft のポリシー Phone-PC linking on this device をリンクしない (0) に設定します。Microsoft の説明: このデバイスはスマートフォンにリンクできず、リンク済みスマートフォンのデバイス一覧から自身を削除し、PC で続行のエクスペリエンスに参加できません。再起動後に有効です。UNDO で元の値に戻ります。")
    SpeechModelUpdateOff = @("音声モデルをバックグラウンドでダウンロードしない", "Microsoft のポリシー Allow automatic update of Speech Data を許可しない (0) に設定します。Microsoft の説明: 有効 (既定) の場合、デバイスは更新された音声認識と音声合成のモデルを定期的に確認し、BITS で Microsoft のサービスからダウンロードします。0 でこの更新が止まります。UNDO で元の値に戻ります。")
    NotificationMirroringOff = @("通知のミラーリングをオフ", "Microsoft のポリシー Turn off notification mirroring をあなたのユーザーで有効 (1) にします。Microsoft の説明: アプリとシステムの通知はあなたの他のデバイスにミラーリングされません。再起動は不要です。UNDO で元の値に戻ります。")
    WiFiSenseOff = @("おすすめのオープン ホットスポットに自動接続しない", "Microsoft のポリシー Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services を許可しない (0) に設定します。Microsoft の説明: おすすめのオープン ホットスポットへの接続、連絡先が共有するネットワークへの接続、有料サービスの有効化がオフになり、ユーザーは有効にできません。UNDO で元の値に戻ります。")
    InkSuggestedAppsOff = @("Windows Ink ワークスペースにおすすめアプリを表示しない", "Microsoft のポリシー Allow suggested apps in Windows Ink Workspace を許可しない (0) に設定します。Microsoft は値 0 許可しない、1 (既定) 許可 を記載しています。UNDO で元の値に戻ります。")
    CortanaAboveLockOff = @("ロック画面で Cortana の音声操作をしない", "Microsoft のポリシー Allow Cortana above lock screen を許可しない (0) に設定します。Microsoft の説明: 無効にすると、ユーザーが音声で Cortana を操作するにはシステムのロック解除が必要になります。UNDO で元の値に戻ります。")
    PeopleBarOff = @("People バーをオフ", "Microsoft のポリシー Remove the People Bar from the taskbar をあなたのユーザーで有効 (1) にします。Microsoft の説明: タスクバーから People アイコンが削除され、タスクバー設定の対応するスイッチもなくなり、ユーザーは連絡先をタスクバーにピン留めできません。UNDO で元の値に戻ります。")
    DriverUpdatesOff = @("ドライバーを Windows Update から除外 (ポリシー)", "Microsoft のポリシー Do not include drivers with Windows Updates を PC 全体で有効 (1) にします。Microsoft の説明: 有効にすると、Windows の品質更新プログラムにドライバーが含まれません。Microsoft の対象は Pro、Enterprise、Education です (Home は対象外)。グラフィックドライバーをメーカーから自分で入れる場合に便利です。UNDO で元の値に戻します。")
    RecallSnapshotsOff = @("Recall のスナップショットなし (ポリシー)", "Microsoft のポリシー Turn off saving snapshots for use with Recall を PC 全体で 1 にします。Microsoft の説明: 1 にすると Recall 用のスナップショットは保存されません。Microsoft の対象は Pro、Enterprise、Education (Home は対象外)、KB5055627 以降の Windows 11 24H2 です。Windows AI / Recall の調整は AI の設定を隠すもので、こちらはデバイスの公式ポリシーです。UNDO で元の値に戻します。")
    WidgetsPolicyOff = @("PC 全体でウィジェットをオフ (ポリシー)", "Microsoft のポリシー Allow widgets を PC 全体で 0 (許可しない) にします。Microsoft の説明: タスクバー上のコンテンツを含む、ウィジェット機能全体に適用されます。Microsoft の対象は Pro、Enterprise、Education (Home は対象外)、Windows 11 です。Widgets の調整はあなたのユーザーのボタンを隠すだけで、こちらはデバイスの公式ポリシーです。UNDO で元の値に戻します。")
    SearchBoxHistoryOff = @("エクスプローラーの検索履歴なし (ポリシー)", "Microsoft のポリシー Turn off display of recent search entries in the File Explorer search box をあなたのユーザーで有効 (1) にします。Microsoft の説明: エクスプローラーは検索ボックスへの入力中に候補を表示せず、検索ボックスの入力をレジストリに保存しません。Microsoft の対象は Pro、Enterprise、Education です (Home は対象外)。UNDO で元の値に戻します。")
    BackgroundAppsPolicyOff = @("Windows アプリのバックグラウンド実行を禁止 (ポリシー)", "Microsoft のポリシー Let Windows apps run in the background を PC 全体で Force Deny (2) にします。Microsoft は 2 を最も制限の強い値とし、Windows アプリのテキスト、メール、ボイスメールの通知が止まる場合があると警告しています。Microsoft の対象は Pro、Enterprise、Education です (Home は対象外)。バックグラウンドアプリの調整はあなたのユーザー設定だけを変え、こちらはデバイスの公式ポリシーです。UNDO で元の値に戻します。")
    CloudSearchOff = @("Windows 検索でクラウドを使わない (ポリシー)", "Microsoft のポリシー Allow Cloud Search を PC 全体で 0 (許可しない) にします。Microsoft の説明: このポリシーは、検索が OneDrive や SharePoint などのクラウドソースを検索できるかどうかを決めます。Microsoft の対象は Pro、Enterprise、Education です (Home は対象外)。UNDO で元の値に戻します。")
    IndexerBatteryPause = @("バッテリー時はインデックス作成を停止 (ポリシー)", "Microsoft のグループ ポリシー Prevent indexing when running on battery power to conserve energy を PC 全体で有効 (1) にします。Microsoft の Search.admx の説明: 有効にすると、コンピューターがバッテリーで動作しているときはインデクサーが一時停止します。既定は無効です。ノート PC 向け。UNDO で元の値に戻します。")
    NoAutoRebootLoggedOn = @("サインイン中は更新で自動再起動しない (ポリシー)", "Microsoft のグループ ポリシー NoAutoRebootWithLoggedOnUsers を PC 全体で有効 (1) にします。Microsoft の WindowsUpdate.admx の説明: 有効にすると、ユーザーがサインインしている間は、自動更新がスケジュールされたインストール中にコンピューターを自動的に再起動せず、代わりにユーザーに再起動を通知します。Microsoft によると、自動更新がインストールをスケジュールする設定 (Configure Automatic Updates) の場合にのみ適用され、それ以外では効果がありません。UNDO で元の値に戻します。")
    AccountNotifStartOff = @("スタートのアカウント通知をオフ (ポリシー)", "Microsoft のポリシー Turn off account notifications in Start (DisableAccountNotifications) をあなたのユーザーで 1 にします。Microsoft の説明: 有効にすると、Windows は Microsoft アカウントとローカル ユーザーについて、スタートのユーザー タイルにアカウント関連の通知を送りません。Microsoft の対象は Windows 11 24H2 以降の Pro、Enterprise、Education です (Home は対象外)。UNDO で元の値に戻します。")
    SettingsOnlineTipsOff = @("設定アプリのオンライン ヒントをオフ (ポリシー)", "Microsoft のグループ ポリシー Allow Online Tips (AllowOnlineTips) を PC 全体で無効 (0) にします。Microsoft の ControlPanel.admx の説明: 無効にすると、設定アプリはヒントとヘルプのコンテンツを取得するために Microsoft のコンテンツ サービスに接続しません。UNDO で元の値に戻します。")
    NewsFeedsPolicyOff = @("タスクバーのニュースと関心事項をオフ (Windows 10 ポリシー)", "Microsoft のグループ ポリシー EnableFeeds (タスクバーのニュースと関心事項) を PC 全体で無効 (0) にします。Microsoft の Feeds.admx の説明: このポリシーは、デバイスでニュースと関心事項を許可するかどうかを決めます。これは Windows 10 のタスクバーのフィードで、Windows 11 はウィジェットのポリシー調整が対応します。UNDO で元の値に戻します。")
    LockScreenToastsOff = @("ロック画面のトースト通知をオフ (ポリシー)", "Microsoft のグループ ポリシー NoToastApplicationNotificationOnLockScreen をあなたのユーザーで有効 (1) にします。Microsoft の WPN.admx の説明: 有効にすると、アプリはロック画面にトースト通知を表示できません。コンピューターやサービスの再起動は不要です。UNDO で元の値に戻します。")
    CloudNotificationsOff = @("通知にネットワークを使わない (WNS、ポリシー)", "Microsoft のグループ ポリシー NoCloudApplicationNotification を PC 全体で有効 (1) にします。Microsoft の WPN.admx の説明: Windows と Windows プッシュ通知サービス (WNS) の接続をオフにします。アプリとシステム機能は WNS や通知ポーリング API を通じてネットワークから通知を受け取れず、アプリはタイル更新のためにサービスをポーリングできません。PC 上のアプリがローカル API 呼び出しで出す通知は引き続き動作します。再起動は不要です。注意: Store アプリのプッシュ通知は止まります。UNDO で元の値に戻します。")
    AppTelemetryOff = @("アプリケーション テレメトリをオフ (ポリシー)", "Microsoft のグループ ポリシー「アプリケーション テレメトリをオフにする」(AITEnable = 0) を PC 全体に設定します。Microsoft の AppCompat.admx の説明: アプリケーション テレメトリは、アプリによる特定の Windows システム コンポーネントの匿名の使用状況を追跡する仕組みで、このポリシーはその使用状況データの収集を停止します。新しく起動したアプリに適用され、すべてのアプリで止めるには PC を再起動するよう Microsoft は説明しています。UNDO で元の値に戻します。")
    StepsRecorderOff = @("ステップ記録ツールをオフ (ポリシー)", "Microsoft のグループ ポリシー「ステップ記録ツールをオフにする」(DisableUAR = 1) を PC 全体に設定します。Microsoft の AppCompat.admx の説明: ステップ記録ツールはユーザーが行った手順を記録し、キーボードとマウスの入力、ユーザー インターフェイスのデータ、スクリーンショットを含みます。このデータは Windows エラー報告などのフィードバック システムで使われることがあります。このポリシーを有効にすると、ステップ記録ツールは無効になります。UNDO で元の値に戻します。")
    CeipOff = @("カスタマー エクスペリエンス向上プログラムをオフ (ポリシー)", "Microsoft のグループ ポリシー「Windows カスタマー エクスペリエンス向上プログラムをオフにする」(CEIPEnable = 0) を PC 全体に設定します。Microsoft の ICM.admx の説明: このプログラムはハードウェア構成とソフトウェアやサービスの使用状況の情報を収集して傾向や使用パターンを調べます。このポリシーを有効にすると、すべてのユーザーが不参加になります。AppCompat.admx でも、このプログラムがオフならアプリケーション テレメトリもオフになると説明されています。UNDO で元の値に戻します。")
    AutoPlayOffAllDrives = @("すべてのドライブで自動再生をオフ (ポリシー)", "Microsoft のグループ ポリシー「自動再生機能をオフにする」を「すべてのドライブ」(NoDriveTypeAutoRun = 255) で PC 全体に設定します。Microsoft の AutoPlay.admx の説明: 自動再生はメディアを入れるとすぐにドライブの読み取りを始めるため、プログラムのセットアップ ファイルや音楽・オーディオ メディアがすぐに起動します。このポリシーはリムーバブル ドライブと CD-ROM ドライブ、またはすべてのドライブで自動再生をオフにし、この調整は「すべてのドライブ」を使います。既定でオフのドライブで自動再生をオンにはできません。UNDO で元の値に戻します。")
    AutorunCommandsOff = @("AutoRun コマンドを実行しない (ポリシー)", "Microsoft のグループ ポリシー「AutoRun の既定の動作を設定する」を「AutoRun コマンドを実行しない」(NoAutorun = 1) で PC 全体に設定します。Microsoft の AutoPlay.admx の説明: AutoRun コマンドは通常 autorun.inf ファイルにあり、セットアップ プログラムなどを起動します。ユーザーが知らないうちにコードが実行されるのはセキュリティ上の問題で、Windows Vista 以降の既定ではユーザーに確認します。この選択では AutoRun コマンドが完全にオフになります。UNDO で元の値に戻します。")
    HandwritingSharingOff = @("手書きサンプルを共有しない (ポリシー)", "Microsoft のグループ ポリシー「手書き認識の個人用設定データの共有を無効にする」(PreventHandwritingDataSharing = 1) を PC 全体に設定します。Microsoft の ShapeCollector.admx の説明: 手書き認識の個人用設定ツールでは、タブレット PC のユーザーが手書きサンプルを提供して認識を自分の書き方に合わせられます。このツールはサンプルを任意で Microsoft と共有でき、セキュリティで保護された接続でレポートを Microsoft に送信します。このポリシーを有効にすると、ユーザーはサンプルを Microsoft と共有することを選べません。UNDO で元の値に戻します。")
    HandwritingErrorReportsOff = @("手書き認識のエラー報告をオフ (ポリシー)", "Microsoft のグループ ポリシー「手書き認識のエラー報告を無効にする」(PreventHandwritingErrorReports = 1) を PC 全体に設定します。Microsoft の InkWatson.admx の説明: このツールではタブレット PC 入力パネルで見つかったエラーを報告でき、エラー報告を作成してセキュリティで保護された接続で Microsoft に送信します。このポリシーを有効にすると、ユーザーはツールを起動することも Microsoft にエラー報告を送ることもできません。UNDO で元の値に戻します。")
    WebWizardDownloadOff = @("Web ウィザードのプロバイダーをダウンロードしない (ポリシー)", "Microsoft のグループ ポリシー「Web 発行とオンライン注文ウィザードのインターネット ダウンロードを無効にする」(NoWebServices = 1) を PC 全体に設定します。Microsoft の ICM.admx の説明: これらのウィザードでは、オンライン ストレージや写真印刷などのサービス会社を選べます。既定では Windows は Windows の Web サイトからダウンロードしたプロバイダーとレジストリのプロバイダーを表示します。このポリシーを有効にすると Windows はプロバイダーをダウンロードせず、ローカル レジストリにキャッシュされたプロバイダーだけを表示します。UNDO で元の値に戻します。")
    WebWizardTasksOff = @("「プリントの注文」と「Web に公開」タスクをオフ (ポリシー)", "Microsoft のグループ ポリシー 2 つを PC 全体に設定します:「画像の［プリントの注文］タスクを無効にする」(NoOnlinePrintsWizard = 1) と「ファイルとフォルダーの［Web に公開］タスクを無効にする」(NoPublishingWizard = 1)。Microsoft の ICM.admx の説明: オンライン プリント注文ウィザードと Web 発行ウィザードは、ユーザーがプリントを注文したりコンテンツを Web に公開したりできるようにプロバイダーの一覧をダウンロードします。これらのポリシーを有効にすると、これらのタスクが Windows のフォルダーから削除されます。UNDO で元の値に戻します。")
    LockScreenCameraOff = @("ロック画面でカメラを使わない (ポリシー)", "Microsoft のグループ ポリシー「ロック画面カメラを有効にできないようにする」(NoLockScreenCamera = 1) を PC 全体に設定します。Microsoft の ControlPanelDisplay.admx の説明: 既定ではユーザーはロック画面で使用可能なカメラの呼び出しを有効にできます。このポリシーを有効にすると、PC 設定のロック画面カメラの切り替えスイッチが無効になり、ロック画面でカメラを呼び出せなくなります。UNDO で元の値に戻します。")
    LockScreenSlideshowOff = @("ロック画面のスライド ショーをオフ (ポリシー)", "Microsoft のグループ ポリシー「ロック画面スライド ショーを有効にできないようにする」(NoLockScreenSlideshow = 1) を PC 全体に設定します。Microsoft の ControlPanelDisplay.admx の説明: 既定ではユーザーは PC のロック後に実行されるスライド ショーを有効にできます。このポリシーを有効にすると、ユーザーは PC 設定でスライド ショーの設定を変更できず、スライド ショーは開始されません。UNDO で元の値に戻します。")
    StoreOpenWithOff = @("「プログラムから開く」で Store を検索しない (ポリシー)", "Microsoft のグループ ポリシー「Store へのアクセスをオフにする」(NoUseStoreOpenWith = 1) を PC 全体に設定します。Microsoft の ICM.admx の説明: コンピューター上のどのアプリにも関連付けられていないファイルの種類やプロトコルを開くと、ユーザーはローカルのアプリを選ぶか Store サービスでアプリを探すことができます。このポリシーを有効にすると、「プログラムから開く」ダイアログの「Store でアプリを探す」項目が削除されます。UNDO で元の値に戻します。")
    HttpPrintingOff = @("HTTP 経由で印刷しない (ポリシー)", "Microsoft のグループ ポリシー「HTTP 経由の印刷をオフにする」(DisableHTTPPrinting = 1) を PC 全体に設定します。Microsoft の ICM.admx の説明: HTTP 経由の印刷により、クライアントはイントラネットやインターネット上のプリンターに印刷できます。このポリシーはクライアント側のみに影響し、有効にするとクライアントは HTTP 経由でインターネット プリンターに印刷できなくなります。UNDO で元の値に戻します。")
    WebPnPDownloadOff = @("HTTP 経由で印刷ドライバーをダウンロードしない (ポリシー)", "Microsoft のグループ ポリシー「HTTP 経由での印刷ドライバーのダウンロードをオフにする」(DisableWebPnPDownload = 1) を PC 全体に設定します。Microsoft の ICM.admx の説明: このポリシーはクライアントが HTTP 経由で印刷ドライバー パッケージをダウンロードできるかを指定します。ローカルにまだインストールされていないドライバーのダウンロードだけを禁止し、HTTP 経由の印刷は妨げません。有効にすると、印刷ドライバーを HTTP 経由でダウンロードできなくなります。UNDO で元の値に戻します。")
    EventViewerLinksOff = @("イベント ビューアーの Events.asp リンクを使わない (ポリシー)", "Microsoft のグループ ポリシー「イベント ビューアーの Events.asp リンクをオフにする」(MicrosoftEventVwrDisableLinks = 1) を PC 全体に設定します。Microsoft の ICM.admx の説明: イベント ビューアーは通常 HTTP(S) の URL をハイパーリンクにし、Microsoft のコンポーネントが作成したイベントには「詳細情報」リンクを追加します。このリンクはイベントの情報を Microsoft に送信します。このポリシーを使うと、イベントの説明のハイパーリンクは有効にならず、「詳細情報」のテキストも表示されません。UNDO で元の値に戻します。")
    StartRecentlyAddedOff = @("スタートに「最近追加されたもの」を表示しない (ポリシー)", "Microsoft のグループ ポリシー「[スタート] メニューから [最近追加されたもの] の一覧を削除する」(HideRecentlyAddedApps = 1) を PC 全体に設定します。Microsoft の StartMenu.admx の説明: このポリシーを使うと、スタート メニューは最近インストールしたアプリの「最近追加されたもの」一覧を表示せず、設定アプリの対応する設定も無効になります。UNDO で元の値に戻します。")
    StartMostUsedOff = @("スタートに「よく使うアプリ」を表示しない (ポリシー)", "Microsoft のグループ ポリシー「[スタート] メニューの [よく使うアプリ] の一覧を表示または非表示にする」を「非表示」(ShowOrHideMostUsedApps = 2) で PC 全体に設定します。Microsoft の StartMenu.admx の説明: 「非表示」はユーザーの設定に関係なくスタートの「よく使うアプリ」一覧を強制的に非表示にし、ユーザーは設定アプリでそれを表示に戻せません。UNDO で元の値に戻します。")
    NewAppAlertOff = @("新しいアプリのインストール通知を表示しない (ポリシー)", "Microsoft のグループ ポリシー「[新しいアプリケーションがインストールされました] 通知を表示しない」(NoNewAppAlert = 1) を PC 全体に設定します。Microsoft の WindowsExplorer.admx の説明: このポリシーは、ファイルの種類 (例: *.txt) やプロトコル (例: http:) に対する新しいアプリの関連付けの通知を削除します。有効にすると、開いたファイルの種類やプロトコルを新しくインストールしたアプリが処理できる場合でも通知は表示されません。UNDO で元の値に戻します。")
    RecentDocsHistoryOff = @("最近使ったドキュメントの履歴を保存しない (ポリシー)", "Microsoft のグループ ポリシー「最近開いたドキュメントの履歴を保存しない」(NoRecentDocsHistory = 1) を PC 全体に設定します。Microsoft の StartMenu.admx の説明: Windows と Windows のプログラムは開いたドキュメントへのショートカットを作成せず、既存のものは保持しますが表示しません。「最近使った項目」メニューは空になり、Windows のプログラムは [ファイル] メニュー下部のショートカットを表示せず、スタートとタスク バーのジャンプ リストには最近または頻繁に使ったファイル、フォルダー、サイトが表示されません。UNDO で元の値に戻します。")
    CrossDeviceOff = @("デバイス間のエクスペリエンスを使わない (ポリシー)", "Microsoft のグループ ポリシー「このデバイスでエクスペリエンスを続行する」を「無効」(EnableCdp = 0) で PC 全体に設定します。Microsoft の GroupPolicy.admx の説明: このポリシーを無効にすると、Windows デバイスは他のデバイスから検出されず、デバイス間のエクスペリエンスに参加できません。このポリシーの変更は再起動後に有効になります。UNDO で元の値に戻します。")
    LogonClearBackground = @("サインインの背景をクリアに表示 (ポリシー)", "Microsoft のグループ ポリシー「クリアなログオン背景を表示する」(DisableAcrylicBackgroundOnLogon = 1) を PC 全体に設定します。Microsoft の Logon.admx の説明: このポリシーはサインイン背景画像のすりガラス (アクリル) のぼかし効果を無効にし、画像はぼかしなしで表示されます。UNDO で元の値に戻します。")
    InventoryCollectorOff = @("インベントリ コレクターを使わない (ポリシー)", "Microsoft のグループ ポリシー「インベントリ コレクターをオフにする」(DisableInventory = 1) を PC 全体に設定します。Microsoft の AppCompat.admx の説明: インベントリ コレクターはシステム上のアプリ、ファイル、デバイス、ドライバーを記録し、互換性の問題の診断に役立てるため Microsoft に送信します。このポリシーを有効にするとオフになり、データは送信されず、プログラム互換性アシスタントによるインストール データの収集も無効になります。カスタマー エクスペリエンス向上プログラムが既にオフの場合、このポリシーは効果がありません。UNDO で元の値に戻します。")
    ProgramCompatAssistantOff = @("プログラム互換性アシスタントを使わない (ポリシー)", "Microsoft のグループ ポリシー「プログラム互換性アシスタントをオフにする」(DisablePCA = 1) を PC 全体に設定します。Microsoft の AppCompat.admx の説明: PCA は実行するアプリを監視し、互換性の問題の可能性を検出すると推奨される解決策を表示します。このポリシーを有効にすると PCA はオフになり、既知の互換性の問題に対する解決策は表示されなくなります。Microsoft によると、パフォーマンスを重視し、アプリの互換性の問題を既に把握している管理者に役立つ場合があります。UNDO で元の値に戻します。")
    SettingSyncOff = @("設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「同期しない」を「有効」(DisableSettingSync = 2) で PC 全体に設定し、「ユーザーが同期をオンにできるようにする」はオフ (DisableSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: この PC との同期を禁止し、「設定の同期」はオフになって無効化され、どの設定グループもこの PC で同期されません。UNDO で元の値に戻します。")
    OneSettingsOff = @("OneSettings のダウンロードを使わない (ポリシー)", "Microsoft のグループ ポリシー「OneSettings のダウンロードを無効にする」(DisableOneSettingsDownloads = 1) を PC 全体に設定します。Microsoft の DataCollection.admx の説明: このポリシーを有効にすると、Windows は OneSettings サービスへの接続を試みません。無効または未構成の場合、Windows は構成設定をダウンロードするため定期的に OneSettings サービスに接続します。UNDO で元の値に戻します。")
    WerLoggingOff = @("Windows エラー報告をイベント ログに記録しない (ポリシー)", "Microsoft のグループ ポリシー「ログを無効にする」(LoggingDisabled = 1) を PC 全体に設定します。Microsoft の ErrorReporting.admx の説明: このポリシーを有効にすると、Windows エラー報告のイベントはシステム イベント ログに記録されません。無効または未構成の場合、Windows エラー報告のイベントとエラーは、他の Windows プログラムと同様にシステム イベント ログに記録されます。注意: WER のクラッシュ記録はイベント ビューアーに表示されなくなります。UNDO で元の値に戻します。")
    PcLocationOff = @("位置情報をオフ (ポリシー)", "Microsoft のグループ ポリシー「位置情報をオフにする」(DisableLocation = 1) を PC 全体に設定します。Microsoft の Sensors.admx の説明: このポリシーを有効にすると位置情報機能がオフになり、この PC のすべてのプログラムはその位置情報を使用できなくなります。無効または未構成の場合、どのプログラムも位置情報の使用を妨げられません。注意: 位置情報を使うアプリ (地図、現在地の天気、デバイスの検索) は位置情報を取得できなくなります。UNDO で元の値に戻します。")
    HelpFeedbackOff = @("ヘルプのフィードバック プログラムを使わない (ポリシー)", "Microsoft のグループ ポリシー 2 つをユーザーに設定します:「ヘルプ エクスペリエンス向上プログラムをオフにする」(NoImplicitFeedback = 1) と「ヘルプの評価をオフにする」(NoExplicitFeedback = 1)。Microsoft の HelpAndSupport.admx の説明: ヘルプ エクスペリエンス向上プログラムは、Microsoft が Windows ヘルプを改善できるよう、ユーザーのヘルプの使い方に関する情報を収集します。ポリシーを有効にするとユーザーは参加できません。評価をオフにすると、ヘルプの内容に評価コントロールは追加されません。UNDO で元の値に戻します。")
    BalloonAdsOff = @("機能の宣伝バルーンを表示しない (ポリシー)", "Microsoft のグループ ポリシー「機能の宣伝バルーン通知をオフにする」(NoBalloonFeatureAdvertisements = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーを有効にすると、機能の宣伝としてマークされた一部の通知バルーンは表示されません。無効または未構成の場合、機能の宣伝バルーンは表示されます。UNDO で元の値に戻します。")
    NewHardwareBalloonsOff = @("「新しいハードウェアが見つかりました」バルーンを表示しない (ポリシー)", "Microsoft のグループ ポリシー「デバイスのインストール中に『新しいハードウェアが見つかりました』バルーンをオフにする」(DisableBalloonTips = 1) を PC 全体に設定します。Microsoft の DeviceSetup.admx の説明: このポリシーを有効にすると、デバイスのインストール中にこのバルーンは表示されません。無効または未構成の場合、デバイスのドライバーが抑制しない限り、インストール中に表示されます。デバイスはこれまでどおりインストールされます。UNDO で元の値に戻します。")
    TelemetryNoticeOff = @("テレメトリ変更の通知を表示しない (ポリシー)", "Microsoft のグループ ポリシー「テレメトリのオプトイン変更通知を構成する」を「テレメトリ変更通知を無効にする」(DisableTelemetryOptInChangeNotification = 1) にして PC 全体に設定します。Microsoft の DataCollection.admx の説明: このポリシーは、初回ログオン時や設定の変更時にテレメトリ レベルの通知を表示するかどうかを制御します。無効にすると通知は表示されなくなり、有効または未構成の場合は初回ログオン時と設定の変更時に表示されます。変わるのは通知だけで、テレメトリ レベルは変わりません。UNDO で元の値に戻します。")
    AppDiagnosticInfoOff = @("アプリが他のアプリの診断情報を読めないようにする (ポリシー)", "Microsoft のグループ ポリシー「Windows アプリに他のアプリに関する診断情報へのアクセスを許可する」を「強制的に拒否」(LetAppsGetDiagnosticInfo = 2) にして PC 全体に設定します。Microsoft の AppPrivacy.admx の説明: このポリシーは、Windows アプリがユーザー名を含む他の Windows アプリの診断情報を取得できるかどうかを指定します。強制的に拒否にすると取得できず、ユーザーは [設定] > [プライバシー] で変更できません。無効または未構成の場合はユーザーが [設定] > [プライバシー] で決めます。開いているアプリは、アプリまたは PC を再起動すると変更が反映されます。UNDO で元の値に戻します。")
    AppNotificationAccessOff = @("アプリが通知にアクセスできないようにする (ポリシー)", "Microsoft のグループ ポリシー「Windows アプリに通知へのアクセスを許可する」を「強制的に拒否」(LetAppsAccessNotifications = 2) にして PC 全体に設定します。Microsoft の AppPrivacy.admx の説明: このポリシーは、Windows アプリが通知にアクセスできるかどうかを指定します。強制的に拒否にするとアクセスできず、ユーザーは [設定] > [プライバシー] で変更できません。無効または未構成の場合はユーザーが [設定] > [プライバシー] で決めます。開いているアプリは、アプリまたは PC を再起動すると変更が反映されます。通知を読み取るアプリ はこのアクセスを失います。UNDO で元の値に戻します。")
    CopilotPolicyOff = @("Windows Copilot を使わない (ポリシー)", "Microsoft のグループ ポリシー「Windows Copilot をオフにする」(TurnOffWindowsCopilot = 1) をユーザーに設定します。Microsoft の WindowsCopilot.admx の説明: このポリシーを有効にすると、ユーザーは Copilot を使用できず、Copilot のアイコンもタスク バーに表示されません。無効または未構成の場合、ユーザーは利用可能なときに Copilot を使用できます。UNDO で元の値に戻します。")
    AppUnpairedDevicesOff = @("アプリがペアリングされていないデバイスと通信しないようにする (ポリシー)", "Microsoft のグループ ポリシー「Windows アプリにペアリングされていないデバイスとの通信を許可する」を「強制的に拒否」(LetAppsSyncWithDevices = 2) にして PC 全体に設定します。Microsoft の AppPrivacy.admx の説明: このポリシーは、Windows アプリがペアリングされていないワイヤレス デバイスと通信できるかどうかを指定します。強制的に拒否にすると通信できず、ユーザーは変更できません。無効または未構成の場合はユーザーが [設定] > [プライバシー] で決めます。開いているアプリは、アプリまたは PC を再起動すると変更が反映されます。UNDO で元の値に戻します。")
    MtpAutoplayOff = @("スマートフォンとカメラの自動再生なし (ポリシー)", "Microsoft のグループ ポリシー「ボリュームではないデバイスの自動再生を許可しない」(NoAutoplayfornonVolume = 1) を PC 全体に設定します。Microsoft の AutoPlay.admx の説明: このポリシーを有効にすると、カメラや電話などの MTP デバイスでは自動再生が許可されません。無効または未構成の場合、ボリュームではないデバイスで自動再生が有効になります。UNDO で元の値に戻します。")
    StorePinOff = @("タスク バーに Store をピン留めしない (ポリシー)", "Microsoft のグループ ポリシー「Store アプリをタスク バーにピン留めすることを許可しない」(NoPinningStoreToTaskbar = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーを有効にすると、ユーザーは Store アプリをタスク バーにピン留めできず、すでにピン留めされている場合は次回のサインイン時にタスク バーから削除されます。無効または未構成の場合、ユーザーはピン留めできます。UNDO で元の値に戻します。")
    AllBalloonsOff = @("バルーン通知なし (ポリシー)", "Microsoft のグループ ポリシー「すべてのバルーン通知をオフにする」(TaskbarNoNotification = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーを有効にすると、ユーザーに通知バルーンは表示されません。無効または未構成の場合、通知バルーンがユーザーに表示されます。UNDO で元の値に戻します。")
    SpiAnimationsOff = @("ウィンドウとコントロールのアニメーションなし (ポリシー)", "Microsoft のグループ ポリシー「一般的なコントロールとウィンドウのアニメーションをオフにする」(TurnOffSPIAnimations = 1) をユーザーに設定します。Microsoft の Explorer.admx の説明: このポリシーはコンピューターのユーザーが直接使える設定と同様であり、アニメーションを無効にすると、一部の視覚障碍のあるユーザーの使いやすさが向上し、一部のシナリオではパフォーマンスとバッテリー寿命も向上します。UNDO で元の値に戻します。")
    BgMotionAppsOff = @("バックグラウンド アプリはユーザーの動きを読み取れない (ポリシー)", "Microsoft のグループ ポリシー「バックグラウンドで実行中の Windows アプリにユーザーの動きへのアクセスを許可する」を PC 全体で「強制的に拒否」(LetAppsAccessBackgroundSpatialPerception = 2) に設定します。Microsoft の AppPrivacy.admx の説明: このポリシーは、Windows アプリがバックグラウンドで実行中に、ユーザーの頭や手の動き、モーション コントローラー、その他の追跡可能なオブジェクトにアクセスできるかどうかを指定します。UNDO で元の値に戻します。")
    MeteredSyncOff = @("従量制課金接続で設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「従量制課金接続で同期しない」(DisableSyncOnPaidNetwork = 1) を PC 全体に設定します。Microsoft の SettingSync.admx の説明: 従量制課金のインターネット接続では、この PC との同期を行いません。これにより、PC 設定の「設定の同期」ページの「従量制課金接続で設定を同期する」がオフになり、無効になります。UNDO で元の値に戻します。")
    PasswordSyncOff = @("パスワードを同期しない (ポリシー)", "Microsoft のグループ ポリシー「パスワードを同期しない」を PC 全体で有効 (DisableCredentialsSettingSync = 2) にし、「ユーザーがパスワードの同期をオンにできるようにする」はオフ (DisableCredentialsSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: 「パスワード」グループがこの PC との間で同期されないようにします。これにより、PC 設定の「設定の同期」ページの「パスワード」グループがオフになり、無効になります。UNDO で元の値に戻します。")
    WinSettingsSyncOff = @("その他の Windows 設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「その他の Windows 設定を同期しない」を PC 全体で有効 (DisableWindowsSettingSync = 2) にし、「ユーザーがその他の Windows 設定の同期をオンにできるようにする」はオフ (DisableWindowsSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: 「その他の Windows 設定」グループがこの PC との間で同期されないようにします。これにより、PC 設定の「設定の同期」ページの「その他の Windows 設定」がオフになり、無効になります。UNDO で元の値に戻します。")
    AppSettingsSyncOff = @("アプリの設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「アプリの設定を同期しない」を PC 全体で有効 (DisableApplicationSettingSync = 2) にし、「ユーザーがアプリの設定の同期をオンにできるようにする」はオフ (DisableApplicationSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: 「アプリの設定」グループがこの PC との間で同期されないようにします。これにより、PC 設定の「設定の同期」ページの「アプリの設定」がオフになり、無効になります。UNDO で元の値に戻します。")
    ThemeSyncOff = @("デスクトップの個人用設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「デスクトップの個人用設定を同期しない」を PC 全体で有効 (DisableDesktopThemeSettingSync = 2) にし、「ユーザーがデスクトップの個人用設定の同期をオンにできるようにする」はオフ (DisableDesktopThemeSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: 「デスクトップの個人用設定」グループがこの PC との間で同期されないようにします。これにより、PC 設定の「設定の同期」ページの「デスクトップの個人用設定」がオフになり、無効になります。UNDO で元の値に戻します。")
    PersonalizeSyncOff = @("個人用設定を同期しない (ポリシー)", "Microsoft のグループ ポリシー「個人用設定を同期しない」を PC 全体で有効 (DisablePersonalizationSettingSync = 2) にし、「ユーザーが個人用設定の同期をオンにできるようにする」はオフ (DisablePersonalizationSettingSyncUserOverride = 1) にします。Microsoft の SettingSync.admx の説明: 「個人用設定」グループがこの PC との間で同期されないようにします。これにより、PC 設定の「設定の同期」ページの「個人用設定」がオフになり、無効になります。UNDO で元の値に戻します。")
    RestartNotifOff = @("更新プログラムの自動再起動通知なし (ポリシー)", "Microsoft のグループ ポリシー「更新プログラムのインストールの自動再起動通知をオフにする」(SetAutoRestartNotificationDisable = 1) を PC 全体に設定します。Microsoft の WindowsUpdate.admx の説明: このポリシーは、更新プログラムのインストールに関する自動再起動通知 (リマインダー通知と警告通知を含む) をユーザーが受け取るかどうかを制御し、有効にするとすべての自動再起動通知が無効になります。UNDO で元の値に戻します。")
    AppUsageTrackOff = @("アプリの使用状況を追跡しない (ポリシー)", "Microsoft のグループ ポリシー「アプリの使用状況の追跡をオフにする」(DisableMFUTracking = 1) をユーザーに設定します。Microsoft の EdgeUI.admx の説明: このポリシーは、よく使われ、よく検索されるアプリを Windows が追跡し続けないようにします。有効にすると、検索結果、検索と共有のウィンドウ、ピッカーのアプリのドロップダウン リストでアプリがアルファベット順に並べられます。無効または未構成の場合、Windows はよく使われるアプリを追跡し、それらが上部に表示されます。UNDO で元の値に戻します。")
    NotifCenterOff = @("タスク バーのアクション センターと通知なし (ポリシー)", "Microsoft のグループ ポリシー「通知とアクション センターを削除する」(DisableNotificationCenter = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーは、タスク バーの通知領域からアクション センターと通知を削除します。有効にすると、通知領域にアクション センターと通知が表示されません。ユーザーは通知が表示されたときに読むことはできますが、見逃した通知を確認することはできません。無効または未構成の場合、通知とセキュリティとメンテナンスがタスク バーに表示されます。このポリシーを有効にするには再起動が必要です。UNDO で元の値に戻します。")
    DiagViewerOff = @("診断データ ビューアーなし (ポリシー)", "Microsoft のグループ ポリシー「診断データ ビューアーを無効にする」(DisableDiagnosticDataViewer = 1) を PC 全体に設定します。Microsoft の DataCollection.admx の説明: このポリシーは、ユーザーが「診断とフィードバック」の設定ページで診断データ ビューアーを有効にして起動できるかどうかを制御します。有効にすると、設定ページで診断データ ビューアーが有効にならず、Microsoft がデバイスから収集した診断データをビューアーが表示できなくなります。無効または未構成の場合、設定ページで診断データ ビューアーが有効になります。UNDO で元の値に戻します。")
    DwmAnimOff = @("ウィンドウのアニメーションなし (DWM ポリシー)", "Microsoft のグループ ポリシー「ウィンドウのアニメーションを許可しない」(DisallowAnimations = 1) をユーザーに設定します。Microsoft の DWM.admx の説明: このポリシーは、ウィンドウを元のサイズに戻す、最小化する、最大化するときなどのウィンドウのアニメーションの表示を制御します。有効にすると、ウィンドウのアニメーションはオフになります。無効または未構成の場合、ウィンドウのアニメーションはオンになります。このポリシーの変更を適用するにはサインアウトが必要です。UNDO で元の値に戻します。")
    LockAppNotifOff = @("ロック画面にアプリの通知なし (ポリシー)", "Microsoft のグループ ポリシー「ロック画面のアプリ通知をオフにする」(DisableLockScreenAppNotifications = 1) を PC 全体に設定します。Microsoft の Logon.admx の説明: このポリシーにより、ロック画面にアプリの通知が表示されないようにできます。有効にすると、ロック画面にアプリの通知は表示されません。無効または未構成の場合、ユーザーはロック画面に通知を表示するアプリを選択できます。UNDO で元の値に戻します。")
    CloudContentOff = @("クラウド最適化コンテンツなし (ポリシー)", "Microsoft のグループ ポリシー「クラウド最適化コンテンツをオフにする」(DisableCloudOptimizedContent = 1) を PC 全体に設定します。Microsoft の CloudContent.admx の説明: このポリシーにより、すべての Windows エクスペリエンスでクラウド最適化コンテンツをオフにできます。有効にすると、クラウド最適化コンテンツのクライアント コンポーネントを使用する Windows エクスペリエンスは、代わりに既定のフォールバック コンテンツを表示します。無効または未構成の場合、Windows エクスペリエンスはクラウド最適化コンテンツを使用できます。UNDO で元の値に戻します。")
    AcctStateContentOff = @("クラウドのコンシューマー アカウント状態コンテンツなし (ポリシー)", "Microsoft のグループ ポリシー「クラウドのコンシューマー アカウント状態コンテンツをオフにする」(DisableConsumerAccountStateContent = 1) を PC 全体に設定します。Microsoft の CloudContent.admx の説明: このポリシーにより、すべての Windows エクスペリエンスでクラウドのコンシューマー アカウント状態コンテンツをオフにできます。有効にすると、クラウドのコンシューマー アカウント状態コンテンツのクライアント コンポーネントを使用する Windows エクスペリエンスは、既定のフォールバック コンテンツを表示します。無効または未構成の場合、Windows エクスペリエンスはクラウドのコンシューマー アカウント状態コンテンツを使用できます。UNDO で元の値に戻します。")
    FirstLogonAnimOff = @("初回サインイン アニメーションなし (ポリシー)", "Microsoft のグループ ポリシー「初回サインイン アニメーションを表示する」を PC 全体で無効 (EnableFirstLogonAnimation = 0) にします。Microsoft の Logon.admx の説明: このポリシーは、初期セットアップを完了した最初のユーザーと後から追加されたユーザーが、初めてコンピューターにサインインするときに初回サインイン アニメーションを表示するかどうか、また Microsoft アカウントのユーザーに初回サインイン時にサービスのオプトイン プロンプトを表示するかどうかを制御します。無効にすると、ユーザーにはアニメーションが表示されず、Microsoft アカウントのユーザーにはサービスのオプトイン プロンプトが表示されません。UNDO で元の値に戻します。")
    MsgCloudSyncOff = @("メッセージをクラウドに同期しない (ポリシー)", "Microsoft のグループ ポリシー「メッセージ サービスのクラウド同期を許可する」を PC 全体で無効 (AllowMessageSync = 0) にします。Microsoft の Messaging.admx の説明: このポリシーは、携帯電話のテキスト メッセージを Microsoft のクラウド サービスにバックアップおよび復元できるようにします。UNDO で元の値に戻します。")
    PrivacyOobeOff = @("サインイン時のプライバシー設定画面なし (ポリシー)", "Microsoft のグループ ポリシー「ユーザー ログオン時にプライバシー設定エクスペリエンスを起動しない」(DisablePrivacyExperience = 1) を PC 全体に設定します。Microsoft の OOBE.admx の説明: 新しいユーザー アカウントで初めてログオンしたとき、または一部のシナリオでアップグレード後に、アカウントのプライバシー設定を選ぶよう求める画面が表示されることがあります。このポリシーを有効にすると、新しく作成されたユーザー アカウントや、アップグレード後にプライバシー設定の選択を求められるアカウントでプライバシー エクスペリエンスが起動しません。UNDO で元の値に戻します。")
    StandbyNetBattOff = @("バッテリー駆動時のスタンバイ中のネットワークを保証しない (ポリシー)", "Microsoft のグループ ポリシー「接続スタンバイ中のネットワーク接続を許可する (バッテリ駆動)」を PC 全体で無効 (DCSettingIndex = 0) にします。Microsoft の Power.admx の説明: このポリシーは、モダン スタンバイ対応システムのスタンバイ中のネットワーク接続状態を制御します。無効にすると、スタンバイ中のネットワーク接続は保証されません。この接続制限は現在 WLAN ネットワークにのみ適用され、変更される可能性があります。UNDO で元の値に戻します。")
    StandbyNetACOff = @("電源接続時のスタンバイ中のネットワークを保証しない (ポリシー)", "Microsoft のグループ ポリシー「接続スタンバイ中のネットワーク接続を許可する (電源接続時)」を PC 全体で無効 (ACSettingIndex = 0) にします。Microsoft の Power.admx の説明: このポリシーは、モダン スタンバイ対応システムのスタンバイ中のネットワーク接続状態を制御します。無効にすると、スタンバイ中のネットワーク接続は保証されません。この接続制限は現在 WLAN ネットワークにのみ適用され、変更される可能性があります。UNDO で元の値に戻します。")
    MapsSettingsTrafficOff = @("オフライン マップ設定ページで要求されていないネットワーク トラフィックなし (ポリシー)", "Microsoft のグループ ポリシー「オフライン マップの設定ページで要求されていないネットワーク トラフィックをオフにする」(AllowUntriggeredNetworkTrafficOnSettingsPage = 0) を PC 全体に設定します。Microsoft の WinMaps.admx の説明: このポリシーでは、[設定] > [システム] > [オフライン マップ] のオフライン マップ ページで、要求されていないネットワーク トラフィックをオンまたはオフにできます。UNDO で元の値に戻します。")
    SigninAccountDetailsOff = @("サインイン画面にアカウントの詳細を表示しない (ポリシー)", "Microsoft のグループ ポリシー「サインイン時にユーザーがアカウントの詳細を表示できないようにする」(BlockUserFromShowingAccountDetailsOnSignin = 1) を PC 全体に設定します。Microsoft の Logon.admx の説明: このポリシーは、ユーザーがサインイン画面にアカウントの詳細 (メール アドレスまたはユーザー名) を表示できないようにします。有効にすると、ユーザーはサインイン画面にアカウントの詳細を表示することを選択できません。無効または未構成の場合、ユーザーは表示を選択できます。UNDO で元の値に戻します。")
    ExplorerMenuBarOn = @("エクスプローラーに常にメニュー バーを表示 (ポリシー)", "Microsoft のグループ ポリシー「エクスプローラーでメニュー バーを表示する」(AlwaysShowClassicMenu = 1) をユーザーに設定します。Microsoft の Explorer.admx の説明: このポリシーは、エクスプローラーで常にメニュー バーを表示するように構成します。既定では、エクスプローラーにメニュー バーは表示されません。有効にすると、エクスプローラーにメニュー バーが表示されます。無効または未構成の場合、メニュー バーは表示されません。メニュー バーが表示されていない場合、ユーザーは ALT キーを押してアクセスできます。UNDO で元の値に戻します。")
    FastUserSwitchHide = @("ユーザーの切り替えのエントリ ポイントを非表示 (ポリシー)", "Microsoft のグループ ポリシー「ユーザーの簡易切り替えのエントリ ポイントを非表示にする」(HideFastUserSwitching = 1) を PC 全体に設定します。Microsoft の Logon.admx の説明: このポリシーでは、ログオン UI、スタート メニュー、タスク マネージャーの「ユーザーの切り替え」インターフェイスを非表示にできます。有効にすると、このポリシーが適用されたコンピューターにログオンしようとしているユーザーまたはログオンしているユーザーに対して「ユーザーの切り替え」インターフェイスが非表示になります。無効または未構成の場合、3 か所すべてで「ユーザーの切り替え」インターフェイスを使用できます。UNDO で元の値に戻します。")
    BalloonNotificationsOn = @("トーストの代わりに従来のバルーン通知 (ポリシー)", "Microsoft のグループ ポリシー「バルーン通知をトーストとして表示しない」(EnableLegacyBalloonNotifications = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーは、バルーンをトースト通知に変換する機能をオフにします。有効にすると、システムとアプリの通知はトースト通知ではなくバルーンとして表示されます。バルーン通知を使う特定のアプリまたはシステム コンポーネントにトースト通知との互換性の問題がある場合に有効にします。無効または未構成の場合、すべての通知はトースト通知として表示されます。ポリシーを有効にするには再起動が必要です。UNDO で元の値に戻します。")
    TrayIconPromotionOff = @("新しい通知アイコンを自動的に昇格しない (ポリシー)", "Microsoft のグループ ポリシー「タスク バーへの通知アイコンの自動昇格をオフにする」(NoSystraySystemPromotion = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシー設定では、タスク バーへの通知アイコンの自動昇格をオフにできます。有効にすると、新しく追加された通知アイコンは一時的にタスク バーに昇格されません。ユーザーは引き続き通知コントロール パネルでアイコンの表示/非表示を構成できます。無効または未構成の場合、新しく追加された通知アイコンは一時的にタスク バーに昇格されます。UNDO で元の値に戻します。")
    AeroShakeOff = @("Aero Shake によるウィンドウの最小化をオフ (ポリシー)", "Microsoft のグループ ポリシー「Aero Shake によるウィンドウ最小化マウス ジェスチャをオフにする」(NoWindowMinimizingShortcuts = 1) をユーザーに設定します。Microsoft の Desktop.admx の説明: このポリシーは、アクティブなウィンドウをマウスで前後に振ったときにウィンドウが最小化または復元されないようにします。有効にすると、アクティブなウィンドウをマウスで前後に振ってもアプリケーション ウィンドウは最小化または復元されません。無効または未構成の場合、このウィンドウの最小化と復元のジェスチャが適用されます。UNDO で元の値に戻します。")
    ControlPanelIconView = @("常にすべてのコントロール パネル項目を開く (ポリシー)", "Microsoft のグループ ポリシー「コントロール パネルを開くときに常にすべてのコントロール パネル項目を開く」(ForceClassicControlPanel = 1) をユーザーに設定します。Microsoft の ControlPanel.admx の説明: このポリシーは、コントロール パネルの既定の表示 (カテゴリまたはアイコン) を制御します。有効にすると、コントロール パネルはアイコン表示で開きます。無効にすると、カテゴリ表示で開きます。未構成の場合は、前回のコントロール パネル セッションで使用した表示で開きます。注: アイコンのサイズは、ユーザーが前回のセッションで設定したかどうかによります。UNDO で元の値に戻します。")
    AutocorrectOff = @("スペルミスの自動修正をオフにする (ポリシー)", "Microsoft のグループ ポリシー「スペルミスの自動修正をオフにする」(TurnOffAutocorrectMisspelledWords = 1) をユーザーに設定します。Microsoft の Globalization.admx の説明: このポリシーは、入力したテキストの誤りを自動的に修正するかどうかを制御する「スペルミスの自動修正」オプションをオフにします。有効にすると、このオプションはスペルミスを自動修正しない設定にロックされます。無効または未構成の場合、ユーザーは設定を自由に変更できます。ユーザーやアプリがプログラムで設定を変更することは妨げず、利用可否と機能はサポートされる言語が有効かどうかによります。UNDO で元の値に戻します。")
    TextPredictionsOff = @("入力時にテキスト候補を表示しない (ポリシー)", "Microsoft のグループ ポリシー「入力時にテキスト候補を表示する機能をオフにする」(TurnOffOfferTextPredictions = 1) をユーザーに設定します。Microsoft の Globalization.admx の説明: このポリシーは、スクリーン キーボードでユーザーにテキスト予測候補を表示するかどうかを制御する「入力時にテキスト候補を表示する」オプションをオフにします。有効にすると、このオプションはテキスト候補を表示しない設定にロックされます。無効または未構成の場合、ユーザーは設定を自由に変更できます。ユーザーやアプリがプログラムで設定を変更することは妨げず、利用可否と機能はサポートされる言語が有効かどうかによります。UNDO で元の値に戻します。")
    HighlightMisspelledOff = @("スペルミスの強調表示をオフにする (ポリシー)", "Microsoft のグループ ポリシー「スペルミスの強調表示をオフにする」(TurnOffHighlightMisspelledWords = 1) をユーザーに設定します。Microsoft の Globalization.admx の説明: このポリシーは、入力したテキストのスペルミスを強調表示するかどうかを制御する「スペルミスの強調表示」オプションをオフにします。有効にすると、このオプションはスペルミスを強調表示しない設定にロックされます。無効または未構成の場合、ユーザーは設定を自由に変更できます。ユーザーやアプリがプログラムで設定を変更することは妨げず、利用可否と機能はサポートされる言語が有効かどうかによります。UNDO で元の値に戻します。")
    InsertSpaceAfterPredictionOff = @("テキスト候補の選択後にスペースを挿入しない (ポリシー)", "Microsoft のグループ ポリシー「テキスト候補の選択後のスペースの挿入をオフにする」(TurnOffInsertSpace = 1) をユーザーに設定します。Microsoft の Globalization.admx の説明: このポリシーは、スクリーン キーボードでテキスト予測候補を選択した後にスペースを挿入するかどうかを制御するオプションをオフにします。有効にすると、このオプションは選択後にスペースを挿入しない設定にロックされます。無効または未構成の場合、ユーザーは設定を自由に変更できます。ユーザーやアプリがプログラムで設定を変更することは妨げず、利用可否と機能はサポートされる言語が有効かどうかによります。UNDO で元の値に戻します。")
    ContentViewSnippetsOff = @("コンテンツ表示でスニペットを表示しない (ポリシー)", "Microsoft のグループ ポリシー「コンテンツ表示モードでのスニペットの表示をオフにする」(HideContentViewModeSnippets = 1) をユーザーに設定します。Microsoft の WindowsExplorer.admx の説明: このポリシーでは、コンテンツ表示モードでのスニペットの表示をオフにできます。有効にすると、エクスプローラーはコンテンツ表示モードでスニペットを表示しません。無効または未構成の場合、エクスプローラーは既定でコンテンツ表示モードにスニペットを表示します。UNDO で元の値に戻します。")
    RemoteJumpListItemsOff = @("ジャンプ リストにリモートの項目を表示しない (ポリシー)", "Microsoft のグループ ポリシー「リモートの場所にある項目をジャンプ リストに表示または追跡しない」(NoRemoteDestinations = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: 有効にすると、スタート メニューとタスク バーは、ユーザーがこのコンピューターでローカルに開いたファイルのみを追跡します。ユーザーがネットワーク経由でリモート コンピューターから開いたファイルは、ジャンプ リストで追跡も表示もされません。Microsoft は、特に低速なネットワーク接続でネットワーク トラフィックを減らすためにこの設定を使うよう説明しています。ユーザーがジャンプ リストに明示的にピン留めしたリモート ファイルの表示は妨げません。UNDO で元の値に戻します。")
    RemoteIndexQueriesOff = @("インデックスへのリモート クエリを禁止 (ポリシー)", "Microsoft のグループ ポリシー「クライアントによるインデックスのリモート クエリを禁止する」(PreventRemoteQueries = 1) を PC 全体に設定します。Microsoft の Search.admx の説明: 有効にすると、クライアントはこのコンピューターのインデックスをリモートでクエリできません。そのため、このコンピューターに保存されているネットワーク共有を参照しているとき、インデックスを使って検索できません。無効にすると、クライアントの検索要求はこのコンピューターのインデックスを使用します。既定は無効です。UNDO で元の値に戻します。")
    LocalSecurityQuestionsOff = @("ローカル アカウントでセキュリティの質問を使わない (ポリシー)", "Microsoft のグループ ポリシー「ローカル アカウントでのセキュリティの質問の使用を禁止する」(NoLocalPasswordResetQuestions = 1) を PC 全体に設定します。Microsoft の CredUI.admx の説明: このポリシー設定をオンにすると、ローカル ユーザーはパスワードをリセットするためのセキュリティの質問を設定および使用できなくなります。UNDO で元の値に戻します。")
    DefenderScanLowCpu = @("スケジュール スキャンを低い CPU 優先度で (ポリシー)", "Microsoft のグループ ポリシー「スケジュールされたスキャンの CPU 優先度を低く構成する」(LowCpuPriority = 1) を PC 全体に設定します。Microsoft の WindowsDefender.admx の説明: このポリシーで、スケジュールされたスキャンの低い CPU 優先度を有効または無効にできます。有効にすると、スケジュールされたスキャン中は低い CPU 優先度が使われます。無効または未構成の場合、スケジュールされたスキャンの CPU 優先度は変更されません。UNDO で元の値に戻します。")
    RestartAutoSignOnOff = @("再起動後の自動サインインとロックなし (ポリシー)", "Microsoft のグループ ポリシー「再起動後に最後の対話ユーザーで自動的にサインインしてロックする」を PC 全体で無効 (DisableAutomaticRestartSignOn = 1) にします。Microsoft の WinLogon.admx の説明: このポリシーは、システムの再起動後、またはシャットダウンとコールド ブートの後に、デバイスが最後の対話ユーザーで自動的にサインインしてロックするかどうかを制御します。未構成の場合は既定で有効です。無効にすると、デバイスは自動サインインを構成せず、システムの再起動後にユーザーのロック画面アプリは再起動されません。UNDO で元の値に戻します。")
    DefenderEnhancedNotifyOff = @("Microsoft Defender ウイルス対策の拡張通知なし (ポリシー)", "Microsoft のグループ ポリシー「拡張通知をオフにする」(DisableEnhancedNotifications = 1) を PC 全体に設定します。Microsoft の WindowsDefender.admx の説明: このポリシーは、Microsoft Defender ウイルス対策の拡張通知をクライアントに表示するかどうかを指定します。無効または未構成の場合は表示され、有効にすると表示されません。UNDO で元の値に戻します。")
    DefenderRestorePointOn = @("Defender がクリーニング前に毎日復元ポイントを作成 (ポリシー)", "Microsoft のグループ ポリシー「システムの復元ポイントを作成する」を PC 全体で有効 (DisableRestorePoint = 0) にします。Microsoft の WindowsDefender.admx の説明: このポリシーで、クリーニングの前に毎日コンピューターにシステムの復元ポイントを作成できます。有効にするとシステムの復元ポイントが作成され、無効または未構成の場合は作成されません。UNDO で元の値に戻します。")
    StartRunAsOtherUserOn = @("スタートに「別のユーザーとして実行」を表示 (ポリシー)", "Microsoft のグループ ポリシー「[スタート] に [別のユーザーとして実行] コマンドを表示する」(ShowRunAsDifferentUserInStart = 1) をユーザーに設定します。Microsoft の StartMenu.admx の説明: このポリシーは、スタートのアプリ バーの「別のユーザーとして実行」コマンドを表示または非表示にします。有効にすると、この機能をサポートするアプリについて、ユーザーはスタートから「別のユーザーとして実行」コマンドを使用できます。無効または未構成の場合、どのアプリでもスタートからこのコマンドを使用できません。このポリシーは、タスク バーのアプリのジャンプ リストで Shift キーを押しながら右クリックするなど、他の方法を妨げません。UNDO で元の値に戻します。")
    MeetNowIconOff = @("通知領域に「今すぐ会議」アイコンを表示しない (ポリシー)", "Microsoft のグループ ポリシー「[今すぐ会議] アイコンを削除する」(HideSCAMeetNow = 1) をユーザーに設定します。Microsoft の Taskbar.admx の説明: このポリシーでは、システム コントロール領域から「今すぐ会議」アイコンを削除できます。有効にすると、「今すぐ会議」アイコンはシステムの通知領域に表示されません。無効または未構成の場合、「今すぐ会議」アイコンはシステムの通知領域に表示されます。UNDO で元の値に戻します。")
    HibernateMenuOn = @("電源オプション メニューに休止状態を表示 (ポリシー)", "Microsoft のグループ ポリシー「電源オプション メニューに休止状態を表示する」(ShowHibernateOption = 1) を PC 全体に設定します。Microsoft の WindowsExplorer.admx の説明: このポリシーは、電源オプション メニューの休止状態を表示または非表示にします。有効にすると、休止状態のオプションが電源オプション メニューに表示されます (コンピューターのハードウェアがサポートしている場合)。無効にすると、休止状態のオプションは電源オプション メニューに表示されません。未構成の場合、ユーザーはコントロール パネルの電源オプションで休止状態を表示するかどうかを選択できます。UNDO で元の値に戻します。")
    WmpMusicMetadataOff = @("Windows Media Player が音楽ファイルのメディア情報をインターネットから取得しない (ポリシー)", "Microsoft のグループ ポリシー「音楽ファイルのメディア情報の取得を禁止する」(PreventMusicFileMetadataRetrieval = 1) をユーザーに設定します。Microsoft の WindowsMediaPlayer.admx の説明: このポリシーは、音楽ファイルのメディア情報がインターネットから取得されないようにします。有効にすると、プレーヤーは Windows Media オーディオ (WMA) や MP3 などの音楽ファイルのメディア情報をインターネットから自動的に取得できず、初回使用時のダイアログ ボックスおよびプレーヤーの [プライバシー] と [メディア ライブラリ] タブにある、インターネットから不足しているメディア情報を取得して音楽ファイル (WMA と MP3) を更新するチェック ボックスはオフになり、使用できません。無効または未構成の場合、ユーザーはこのチェック ボックスを変更できます。UNDO で元の値に戻します。")
    WmpDiscMetadataOff = @("Windows Media Player が CD と DVD のメディア情報をインターネットから取得しない (ポリシー)", "Microsoft のグループ ポリシー「CD と DVD のメディア情報の取得を禁止する」(PreventCDDVDMetadataRetrieval = 1) をユーザーに設定します。Microsoft の WindowsMediaPlayer.admx の説明: このポリシーは、CD と DVD のメディア情報がインターネットから取得されないようにします。有効にすると、プレーヤーはユーザーが再生する CD と DVD のメディア情報をインターネットから自動的に取得できず、初回使用時のダイアログ ボックスの [プライバシー オプション] タブとプレーヤーの [プライバシー] タブにある、CD と DVD のメディア情報をインターネットから取得するチェック ボックスはオフになり、使用できません。無効または未構成の場合、ユーザーはこのチェック ボックスを変更できます。UNDO で元の値に戻します。")
    DeviceMetadataAppsOff = @("Windows がデバイス メタデータに関連付けられたアプリをダウンロードしない (ポリシー)", "Microsoft のグループ ポリシー「デバイス メタデータに関連付けられたアプリの自動ダウンロードを禁止する」(PreventDeviceMetadataFromNetwork = 1) を PC 全体に設定します。Microsoft の DeviceSetup.admx の説明: このポリシーは、Windows がデバイス メタデータに関連付けられたアプリをダウンロードしないようにします。有効にすると、Windows はインストール済みのデバイスについてデバイス メタデータに関連付けられたアプリをダウンロードせず、このポリシーは [デバイスのインストール設定] ダイアログ ボックス (コントロール パネル、システムとセキュリティ、システム、システムの詳細設定、[ハードウェア] タブ) の設定より優先されます。無効または未構成の場合は、このダイアログ ボックスの設定でダウンロードするかどうかが決まります。UNDO で元の値に戻します。")
    PerfTrackOff = @("Windows PerfTrack の応答性追跡をオフ (ポリシー)", "Microsoft のグループ ポリシー「PerfTrack を有効/無効にする」を無効 (ScenarioExecutionEnabled = 0) に PC 全体で設定します。Microsoft の PerformancePerftrack.admx の説明: このポリシーは応答性イベントの追跡を有効にするか無効にするかを指定します。有効にすると、応答性イベントは処理・集計され、集計データは SQM を通じて Microsoft に送信されます。無効にすると、応答性イベントは処理されません。構成しない場合、DPS は既定で Windows Performance PerfTrack を有効にします。UNDO で元の値に戻します。")
    LegacyShutdownPipeOff = @("従来のリモート シャットダウン インターフェイス (名前付きパイプ) をオフ (ポリシー)", "Microsoft のグループ ポリシー「従来のリモート シャットダウン インターフェイスをオフにする」(DisableShutdownNamedPipe = 1) を PC 全体に設定します。Microsoft の WinInit.admx の説明: このポリシーは従来のリモート シャットダウン インターフェイス (名前付きパイプ) を制御します。名前付きパイプのリモート シャットダウン インターフェイスは、リモートの Windows XP または Windows Server 2003 システムからこのシステムをシャットダウンするために必要です。有効にすると、システムは名前付きパイプのリモート シャットダウン インターフェイスを作成しません。無効または未構成の場合、システムはこのインターフェイスを作成します。UNDO で元の値に戻します。")
    WmpMediaSharingOff = @("Windows Media Player のメディア共有をブロック (ポリシー)", "Microsoft のグループ ポリシー「メディア共有を禁止する」(PreventLibrarySharing = 1) を PC 全体に設定します。Microsoft の WindowsMediaPlayer.admx の説明: このポリシーは Windows Media Player からのメディア共有を禁止します。有効にすると、このコンピューターのすべてのユーザーは、Windows Media Player のデジタル メディア コンテンツを同じネットワーク上の他のコンピューターやデバイスと共有できず、メディア共有は Windows Media Player や、プレーヤーのメディア共有機能に依存するプログラムで無効になります。無効または未構成の場合、Windows Media Player のユーザーは誰でもメディア共有をオンまたはオフにできます。UNDO で元の値に戻します。")
    ScheduledDiagnosticsOff = @("Windows のスケジュール診断 (メンテナンスのトラブルシューティング) をオフ (ポリシー)", "Microsoft のグループ ポリシー「スケジュールされたメンテナンスの動作を構成する」を無効 (EnabledExecution = 0) に PC 全体で設定します。Microsoft の sdiagschd.admx の説明: このポリシーは、システムの問題を事前に検出して解決するためにスケジュール診断を実行するかどうかを決めます。有効にする場合は実行レベルを選択する必要があり、検出とトラブルシューティングのみでは Windows が定期的に問題を検出してユーザーに対話的な解決を通知し、検出、トラブルシューティング、解決では一部の問題をユーザー操作なしで自動的に解決します。無効にすると、Windows はスケジュールに基づいて問題を検出、トラブルシューティング、解決できません。構成しない場合はコントロール パネルのローカル設定が優先され、設定がなければ既定でスケジュール診断が有効です。再起動は不要で変更はすぐに反映されます。このポリシーはタスク スケジューラ サービスの実行中のみ有効です。UNDO で元の値に戻します。")
    LocationScriptingOff = @("Windows の位置情報スクリプトをオフ (ポリシー、あなたのユーザー)", "Microsoft のグループ ポリシー「位置情報スクリプトをオフにする」を有効 (DisableLocationScripting = 1) にあなたのユーザーで設定します。Microsoft の Sensors.admx の説明: このポリシーは位置情報機能のスクリプトをオフにします。有効にすると位置情報機能のスクリプトは実行されません。無効または未構成の場合、すべての位置情報スクリプトが実行されます。UNDO で元の値に戻します。")
    WmpCodecDownloadOff = @("Windows Media Player のコーデック自動ダウンロードをブロック (ポリシー、あなたのユーザー)", "Microsoft のグループ ポリシー「コーデックのダウンロードを禁止する」を有効 (PreventCodecDownload = 1) にあなたのユーザーで設定します。Microsoft の WindowsMediaPlayer.admx の説明: このポリシーで Windows Media Player によるコーデックのダウンロードを禁止できます。有効にすると、Player はコーデックをコンピューターに自動でダウンロードできず、[プレーヤー] タブの [コーデックを自動的にダウンロードする] チェック ボックスは使用できません。無効にするとコーデックは自動でダウンロードされ、チェック ボックスは使用できません。未構成の場合、ユーザーはこのチェック ボックスを変更できます。UNDO で元の値に戻します。")
    ActiveHelpLinksOff = @("Windows ヘルプのアクティブ リンク (ShellExecute、ガイド付きヘルプ) をオフ (ポリシー)", "Microsoft のグループ ポリシー「アクティブ ヘルプをオフにする」を有効 (NoActiveHelp = 1) に PC 全体で設定します。Microsoft の HelpAndSupport.admx の説明: このポリシーは、信頼されたアシスタンス コンテンツ内のアクティブ コンテンツ リンクを表示するかどうかを指定します。既定では、ヘルプ ビューアーは ShellExecute リンクやガイド付きヘルプ リンクなどのアクティブ要素を含めて表示します。有効にするとこれらのリンクは表示されず、テキストは表示されますがクリックできるリンクはありません。無効または未構成の場合は既定の動作になります。UNDO で元の値に戻します。")
    AppsUserInfoAccessOff = @("アプリ (デスクトップ アプリ以外) がユーザー名、アカウントの画像、ドメインを読めないように (ポリシー)", "Microsoft のグループ ポリシー「ユーザー名、アカウントの画像、ドメイン情報のアプリ (デスクトップ アプリ以外) との共有のユーザー管理」を有効、常にオフ (AllowUserInfoAccess = 2) に PC 全体で設定します。Microsoft の UserProfiles.admx の説明: 常にオフではユーザーはこの設定を変更できず、ユーザー名とアカウントの画像はアプリ (デスクトップ アプリ以外) と共有されません。さらにエンタープライズ認証機能を持つアプリはユーザーの UPN、SIP/URI、DNS を取得できません。この設定で保護されるドメイン情報を使ってネットワーク リソースに接続する一部の企業向けソフトウェアや基幹業務アプリに悪影響が出る場合があります。未構成または無効の場合、ユーザーがこの設定を完全に管理できます。UNDO で元の値に戻します。")
    RecommendedTroubleshootingAsk = @("Windows の推奨トラブルシューティングを実行前に確認 (ポリシー)", "Microsoft のグループ ポリシー「トラブルシューティング: 既知の問題に対する推奨トラブルシューティングへのアクセスをユーザーに許可する」を有効、値 2 (TroubleshootingAllowRecommendations = 2) に PC 全体で設定します。Microsoft の MSDT.admx の説明: このポリシーはデバイスの既知の問題に推奨トラブルシューティングを適用します。未構成ではユーザーが適用の有無と方法を決めます。有効にすると適用方法を選べます: 0 = この機能をオフ、1 = オフにするが重大な問題のトラブルシューティングは適用、2 = 推奨トラブルシューティングが利用可能になったらユーザーに通知し、実行するか無視するかを選ばせる、3 = 自動実行して後で通知、4 = 通知せずに自動実行、5 = ユーザーが自分の設定を選ぶ。UNDO で元の値に戻します。")
    EdgeBackgroundOff = @("Edge をバックグラウンドで実行しない", "Microsoft Edge のポリシー StartupBoostEnabled と BackgroundModeEnabled を無効にします。Microsoft は、これらのポリシーが Windows へのサインイン時に Edge のプロセスを起動し、最後のウィンドウを閉じた後も実行し続けると説明しています。無効にするとスタートアップ ブーストとバックグラウンド モードがオフになります。ポリシーが設定されている間、Edge の設定の 2 つのスイッチはそれに従います。UNDO で元の値に戻ります。")
}
$script:SITweakStateText['ja'] = @{
    GameMode = @("ゲームモード オン", "ゲームモード オフ")
    MouseAcceleration = @("加速 オフ", "加速 オン")
    BackgroundApps = @("バックグラウンドアプリ オフ", "バックグラウンドアプリ 許可")
    VisualEffects = @("パフォーマンス優先に設定済み", "パフォーマンス優先ではない")
    DeliveryOptimization = @("配信の最適化 オフ", "配信の最適化 許可")
    Telemetry = @("テレメトリ 削減済み", "テレメトリ 削減されていない")
    ActivityHistory = @("アクティビティの履歴 オフ", "アクティビティの履歴 オン")
    MultiplaneOverlay = @("Multiplane Overlay 無効", "Multiplane Overlay は Windows の既定モード")
    Widgets = @("ウィジェット 削除済み", "ウィジェット インストール済み")
    WindowsAI = @("AI 機能 オフ", "AI 機能 まだ有効")
    UltimatePerformance = @("究極のパフォーマンス 利用可能", "究極のパフォーマンス 未インストール")
    GameDVR = @("バックグラウンド録画 オフ", "バックグラウンド録画 オン")
    HAGS = @("ハードウェアスケジューリング オン", "ハードウェアスケジューリング オフ")
    WindowedGameOptimizations = @("ウィンドウ最適化 オン", "ウィンドウ最適化 オフ")
    TCPAutoTuning = @("TCP 自動調整 normal", "TCP 自動調整 normal ではない")
    DNSServer = @("DNS サーバー 設定済み", "Windows の DNS サーバー")
    NetworkThrottling = @("ネットワーク制限 オフ (0xFFFFFFFF)", "ネットワーク制限 Windows 既定 (10)")
    SystemResponsiveness = @("システムの応答性 10 (Windows: 20)", "システムの応答性 Windows 既定 (20)")
    TransparencyEffects = @("透明効果 オフ", "透明効果 オン")
    HibernationOff = @("休止状態 オフ", "休止状態 オン")
    TaskbarEndTask = @("タスクの終了 がタスクバーのメニューにある", "タスクの終了 がタスクバーのメニューにない")
    MmcssGamesTask = @("Games タスク High、優先度 6", "Games タスク High、優先度 6 ではない")
    LongPaths = @("長いパスを許可", "パスは 260 文字まで")
    VerboseStatus = @("詳細メッセージ オン", "詳細メッセージ オフ")
    CrashNoAutoReboot = @("ブルースクリーンで止まる", "クラッシュ後すぐに再起動する")
    AccessHotkeysOff = @("固定キー、フィルターキー、切り替えキーのショートカット オフ", "固定キー、フィルターキー、切り替えキーのショートカットがオン")
    NtfsLastAccessOff = @("最終アクセスの更新 オフ", "最終アクセスの更新 オン")
    PcieAspmOff = @("PCIe リンクの省電力 オフ", "PCIe リンクの省電力 オン")
    DiskIdleOff = @("ハードディスクは停止しない", "アイドル時にハードディスクが停止する")
    CoreParkingOff = @("CPU コアパーキング オフ", "CPU コアパーキング オン")
    MinProcessorState100 = @("電源接続時の最小プロセッサの状態 100%", "電源接続時の最小プロセッサの状態 100% 未満")
    BoostAggressive = @("電源接続時のブースト 積極的", "電源接続時のブースト 積極的ではない")
    AhciLinkActive = @("電源接続時の SATA リンク省電力 オフ", "電源接続時の SATA リンク省電力 オン")
    DeviceIdlePerformance = @("電源接続時のデバイス アイドル パフォーマンス", "電源接続時のデバイス アイドル 省電力")
    EnergyPreferencePerformance = @("電源接続時の CPU エネルギー設定 パフォーマンス優先", "電源接続時の CPU エネルギー設定 パフォーマンス優先ではない")
    IncreasePolicyRocket = @("電源接続時 CPU は一気に最高へ", "電源接続時 CPU は段階的に上昇")
    LatencyHintMax = @("電源接続時 クリックとタッチで CPU 全速", "電源接続時 クリックとタッチで CPU は全速にならない")
    DutyCyclingOff = @("電源接続時の CPU デューティ サイクリング オフ", "電源接続時の CPU デューティ サイクリング 許可")
    WakeTimersOff = @("スリープ解除タイマーはオフ", "スリープ解除タイマーは以前のまま")
    FastStartupOff = @("高速スタートアップ オフ", "高速スタートアップ オン")
    PowerThrottlingOff = @("Power Throttling はポリシーでオフ", "Power Throttling はユーザーが制御")
    FeedbackNotificationsOff = @("Windows はフィードバックを求めない", "Windows がフィードバックを求める場合がある")
    TailoredExperiencesOff = @("診断データでエクスペリエンスをカスタマイズしない", "診断データでエクスペリエンスがカスタマイズされる場合がある")
    ThirdPartySuggestionsOff = @("サードパーティの提案はオフ", "サードパーティの提案が表示される場合がある")
    SearchLocationOff = @("検索は位置情報を使わない", "検索が位置情報を使う場合がある")
    RemovableDriveIndexingOff = @("リムーバブル ドライブはインデックスされない", "リムーバブル ドライブがインデックスされる場合がある")
    ClipboardHistoryOff = @("クリップボードの履歴は保存されない", "クリップボードの履歴が保存される場合がある")
    CrossDeviceClipboardOff = @("クリップボードはデバイス間で同期されない", "クリップボードがデバイス間で同期される場合がある")
    CortanaOff = @("Cortana はオフ", "Cortana は許可")
    FindMyDeviceOff = @("デバイスの検索はオフ", "デバイスの検索は許可")
    BrowserSyncOff = @("ブラウザー設定は同期されない", "ブラウザー設定が同期される場合がある")
    OnlineSpeechOff = @("オンライン音声認識はオフ", "オンライン音声認識はユーザーの選択")
    AdvertisingIdPolicyOff = @("広告 ID はポリシーでオフ", "広告 ID はユーザーの選択")
    SearchHighlightsOff = @("検索のハイライトはオフ", "検索のハイライトはオン")
    WebSearchResultsOff = @("検索に Web の結果は表示されない", "検索に Web の結果が表示される場合がある")
    MapsAutoUpdateOff = @("マップは自動更新されない", "マップの自動更新はユーザーの選択")
    WerPolicyOff = @("Windows エラー報告はオフ", "エラー報告はコントロール パネルに従う")
    WerAdditionalDataOff = @("追加のエラー データは拒否される", "追加データは同意設定に従う")
    TileNotificationsOff = @("タイルは更新されない", "タイルは更新できる")
    LinguisticDataOff = @("手書きと入力のデータは送信されない", "手書きと入力のデータは送信される場合がある")
    GameDvrPolicyOff = @("ゲームの録画は許可されない", "ゲームの録画は許可される")
    FontProvidersOff = @("ローカルのフォントのみ、フォントの通信なし", "Windows はフォントをダウンロードできる")
    PhoneLinkOff = @("この PC はスマートフォンにリンクしない", "スマートフォンと PC のリンクは許可")
    SpeechModelUpdateOff = @("音声モデルは更新されない", "音声モデルは更新できる")
    NotificationMirroringOff = @("通知はミラーリングされない", "通知はミラーリングできる")
    WiFiSenseOff = @("おすすめのホットスポットに自動接続しない", "おすすめのホットスポットへの自動接続を許可")
    InkSuggestedAppsOff = @("Ink ワークスペースにおすすめアプリなし", "Ink ワークスペースのおすすめアプリを許可")
    CortanaAboveLockOff = @("Cortana はロック解除が必要", "Cortana はロック画面で動作する")
    PeopleBarOff = @("People バーは非表示", "People バーは表示できる")
    DriverUpdatesOff = @("Windows Update はドライバーを入れない", "Windows Update はドライバーを入れられる")
    RecallSnapshotsOff = @("Recall はスナップショットを保存しない", "Recall はスナップショットを保存できる")
    WidgetsPolicyOff = @("ウィジェットは許可されていない", "ウィジェットは許可されている")
    SearchBoxHistoryOff = @("エクスプローラーの検索は履歴を残さない", "エクスプローラーの検索は履歴を残す")
    BackgroundAppsPolicyOff = @("Windows アプリはバックグラウンドで禁止", "Windows アプリはバックグラウンドで実行できる")
    CloudSearchOff = @("検索はクラウドを使わない", "検索はクラウドを使える")
    IndexerBatteryPause = @("バッテリー時はインデックス停止", "バッテリー時もインデックス作成")
    NoAutoRebootLoggedOn = @("サインイン中は自動再起動しない", "サインイン中も更新で再起動する場合あり")
    AccountNotifStartOff = @("スタートにアカウント通知なし", "スタートにアカウント通知あり")
    SettingsOnlineTipsOff = @("設定アプリのオンライン ヒントなし", "設定アプリはオンライン ヒントを取得できる")
    NewsFeedsPolicyOff = @("ニュースと関心事項を許可しない", "ニュースと関心事項を許可")
    LockScreenToastsOff = @("ロック画面にトーストなし", "ロック画面のトーストを許可")
    CloudNotificationsOff = @("WNS のネットワーク通知オフ", "WNS のネットワーク通知オン")
    AppTelemetryOff = @("アプリケーション テレメトリ オフ", "アプリケーション テレメトリ オン")
    StepsRecorderOff = @("ステップ記録ツール オフ", "ステップ記録ツール オン")
    CeipOff = @("CEIP は全ユーザーでオフ", "CEIP は以前のまま")
    AutoPlayOffAllDrives = @("全ドライブで自動再生オフ", "自動再生は以前のまま")
    AutorunCommandsOff = @("AutoRun コマンドは実行しない", "AutoRun コマンドは以前のまま")
    HandwritingSharingOff = @("手書きサンプルは共有しない", "手書きの共有は以前のまま")
    HandwritingErrorReportsOff = @("手書きエラー報告はオフ", "手書きエラー報告は以前のまま")
    WebWizardDownloadOff = @("Web ウィザードのプロバイダーはダウンロードしない", "Web ウィザードのプロバイダーは以前のまま")
    WebWizardTasksOff = @("プリント注文と Web 公開はオフ", "プリント注文と Web 公開は以前のまま")
    LockScreenCameraOff = @("ロック画面カメラはオフ", "ロック画面カメラは以前のまま")
    LockScreenSlideshowOff = @("ロック画面スライド ショーはオフ", "ロック画面スライド ショーは以前のまま")
    StoreOpenWithOff = @("「プログラムから開く」の Store 検索はオフ", "「プログラムから開く」の Store 検索は以前のまま")
    HttpPrintingOff = @("HTTP 経由の印刷はオフ", "HTTP 経由の印刷は以前のまま")
    WebPnPDownloadOff = @("HTTP 経由の印刷ドライバー ダウンロードはオフ", "HTTP 経由の印刷ドライバー ダウンロードは以前のまま")
    EventViewerLinksOff = @("イベント ビューアーのリンクはオフ", "イベント ビューアーのリンクは以前のまま")
    StartRecentlyAddedOff = @("「最近追加されたもの」一覧は非表示", "「最近追加されたもの」一覧は以前のまま")
    StartMostUsedOff = @("「よく使うアプリ」一覧は非表示", "「よく使うアプリ」一覧は以前のまま")
    NewAppAlertOff = @("新しいアプリの通知はオフ", "新しいアプリの通知は以前のまま")
    RecentDocsHistoryOff = @("最近使ったドキュメントの履歴はオフ", "最近使ったドキュメントの履歴は以前のまま")
    CrossDeviceOff = @("デバイス間のエクスペリエンスはオフ", "デバイス間のエクスペリエンスは以前のまま")
    LogonClearBackground = @("サインインの背景はクリア", "サインインの背景は以前のまま")
    InventoryCollectorOff = @("インベントリ コレクターはオフ", "インベントリ コレクターは以前のまま")
    ProgramCompatAssistantOff = @("プログラム互換性アシスタントはオフ", "プログラム互換性アシスタントは以前のまま")
    SettingSyncOff = @("設定の同期はオフ", "設定の同期は以前のまま")
    OneSettingsOff = @("OneSettings のダウンロードはオフ", "OneSettings のダウンロードは以前のまま")
    WerLoggingOff = @("WER のイベント ログ記録はオフ", "WER のイベント ログ記録は以前のまま")
    PcLocationOff = @("位置情報はオフ", "位置情報は以前のまま")
    HelpFeedbackOff = @("ヘルプのフィードバックはオフ", "ヘルプのフィードバックは以前のまま")
    BalloonAdsOff = @("宣伝バルーンはオフ", "宣伝バルーンは以前のまま")
    NewHardwareBalloonsOff = @("新しいハードウェアのバルーンはオフ", "新しいハードウェアのバルーンは以前のまま")
    TelemetryNoticeOff = @("テレメトリ通知はオフ", "テレメトリ通知は以前のまま")
    AppDiagnosticInfoOff = @("アプリ間の診断情報はブロック", "アプリ間の診断情報は以前のまま")
    AppNotificationAccessOff = @("アプリの通知アクセスはブロック", "アプリの通知アクセスは以前のまま")
    CopilotPolicyOff = @("Windows Copilot はオフ", "Windows Copilot は以前のまま")
    AppUnpairedDevicesOff = @("未ペアリング デバイスとの通信はブロック", "未ペアリング デバイスとの通信は以前のまま")
    MtpAutoplayOff = @("スマートフォンとカメラの自動再生はオフ", "スマートフォンとカメラの自動再生は以前のまま")
    StorePinOff = @("タスク バーの Store はピン留めなし", "タスク バーの Store は以前のまま")
    AllBalloonsOff = @("バルーン通知はオフ", "バルーン通知は以前のまま")
    SpiAnimationsOff = @("ウィンドウとコントロールのアニメーションはオフ", "アニメーションは以前のまま")
    BgMotionAppsOff = @("バックグラウンド アプリは動きにアクセス不可", "バックグラウンドでの動きへのアクセスは以前のまま")
    MeteredSyncOff = @("従量制課金接続では同期しない", "従量制課金接続での同期は以前のまま")
    PasswordSyncOff = @("パスワードの同期はオフ", "パスワードの同期は以前のまま")
    WinSettingsSyncOff = @("その他の Windows 設定の同期はオフ", "その他の設定の同期は以前のまま")
    AppSettingsSyncOff = @("アプリの設定の同期はオフ", "アプリの設定の同期は以前のまま")
    ThemeSyncOff = @("デスクトップの個人用設定の同期はオフ", "デスクトップの個人用設定の同期は以前のまま")
    PersonalizeSyncOff = @("個人用設定の同期はオフ", "個人用設定の同期は以前のまま")
    RestartNotifOff = @("自動再起動通知はオフ", "自動再起動通知は以前のまま")
    AppUsageTrackOff = @("アプリの使用状況の追跡はオフ", "アプリの使用状況の追跡は以前のまま")
    NotifCenterOff = @("アクション センターは削除", "アクション センターは以前のまま")
    DiagViewerOff = @("診断データ ビューアーはオフ", "診断データ ビューアーは以前のまま")
    DwmAnimOff = @("ウィンドウのアニメーションはオフ (ポリシー)", "ウィンドウのアニメーションは以前のまま")
    LockAppNotifOff = @("ロック画面のアプリ通知はオフ", "ロック画面の通知は以前のまま")
    CloudContentOff = @("クラウド最適化コンテンツはオフ", "クラウド最適化コンテンツは以前のまま")
    AcctStateContentOff = @("アカウント状態コンテンツはオフ", "アカウント状態コンテンツは以前のまま")
    FirstLogonAnimOff = @("初回サインイン アニメーションはオフ", "初回サインイン アニメーションは以前のまま")
    MsgCloudSyncOff = @("メッセージのクラウド同期はオフ", "メッセージの同期は以前のまま")
    PrivacyOobeOff = @("サインイン時のプライバシー画面はオフ", "プライバシー画面は以前のまま")
    StandbyNetBattOff = @("バッテリー時のスタンバイ中ネットワークは保証なし", "スタンバイ中のネットワークは以前のまま")
    StandbyNetACOff = @("電源接続時のスタンバイ中ネットワークは保証なし", "スタンバイ中のネットワークは以前のまま")
    MapsSettingsTrafficOff = @("オフライン マップ ページのトラフィックはオフ", "オフライン マップ ページのトラフィックは以前のまま")
    SigninAccountDetailsOff = @("サインイン時のアカウント詳細はブロック", "サインイン時のアカウント詳細は以前のまま")
    ExplorerMenuBarOn = @("エクスプローラーのメニュー バーは常に表示", "エクスプローラーのメニュー バーは以前のまま")
    FastUserSwitchHide = @("ユーザーの切り替えは非表示", "ユーザーの切り替えは以前のまま")
    BalloonNotificationsOn = @("通知はバルーン表示 (再起動後)", "通知は以前のまま")
    TrayIconPromotionOff = @("新しい通知アイコンは非表示のまま", "アイコンの昇格は以前のまま")
    AeroShakeOff = @("Aero Shake はオフ", "Aero Shake は以前のまま")
    ControlPanelIconView = @("コントロール パネルはアイコン表示", "コントロール パネルの表示は以前のまま")
    AutocorrectOff = @("自動修正はオフ", "自動修正は以前のまま")
    TextPredictionsOff = @("テキスト候補はオフ", "テキスト候補は以前のまま")
    HighlightMisspelledOff = @("スペルミスの強調表示はオフ", "スペルミスの強調表示は以前のまま")
    InsertSpaceAfterPredictionOff = @("候補の後のスペースなし", "候補の後のスペースは以前のまま")
    ContentViewSnippetsOff = @("コンテンツ表示のスニペットはオフ", "コンテンツ表示のスニペットは以前のまま")
    RemoteJumpListItemsOff = @("ジャンプ リストのリモート項目はオフ", "ジャンプ リストのリモート項目は以前のまま")
    RemoteIndexQueriesOff = @("インデックスのリモート クエリはブロック", "インデックスのリモート クエリは以前のまま")
    LocalSecurityQuestionsOff = @("ローカルのセキュリティの質問はオフ", "ローカルのセキュリティの質問は以前のまま")
    DefenderScanLowCpu = @("スケジュール スキャンは低い CPU 優先度", "スケジュール スキャンの優先度は以前のまま")
    RestartAutoSignOnOff = @("再起動後の自動サインインはオフ", "再起動後の自動サインインは以前のまま")
    DefenderEnhancedNotifyOff = @("Defender の拡張通知はオフ", "Defender の拡張通知は以前のまま")
    DefenderRestorePointOn = @("Defender の毎日の復元ポイントはオン", "Defender の復元ポイントは以前のまま")
    StartRunAsOtherUserOn = @("「別のユーザーとして実行」をスタートに表示", "「別のユーザーとして実行」は以前のまま")
    MeetNowIconOff = @("「今すぐ会議」アイコンは非表示", "「今すぐ会議」アイコンは以前のまま")
    HibernateMenuOn = @("休止状態を電源メニューに表示", "電源メニューの休止状態は以前のまま")
    WmpMusicMetadataOff = @("Media Player の音楽情報の取得はオフ", "音楽情報の取得は以前のまま")
    WmpDiscMetadataOff = @("Media Player の CD/DVD 情報の取得はオフ", "CD/DVD 情報の取得は以前のまま")
    DeviceMetadataAppsOff = @("デバイス メタデータのアプリ ダウンロードはオフ", "デバイス メタデータのアプリ ダウンロードは以前のまま")
    PerfTrackOff = @("PerfTrack の追跡はオフ", "PerfTrack の追跡は以前のまま")
    LegacyShutdownPipeOff = @("従来のリモート シャットダウン インターフェイスはオフ", "従来のリモート シャットダウン インターフェイスは以前のまま")
    WmpMediaSharingOff = @("Media Player のメディア共有はブロック", "メディア共有は以前のまま")
    ScheduledDiagnosticsOff = @("スケジュール診断はオフ", "スケジュール診断は以前のまま")
    LocationScriptingOff = @("位置情報スクリプトはオフ", "位置情報スクリプトは以前のまま")
    WmpCodecDownloadOff = @("コーデックのダウンロードはブロック", "コーデックのダウンロードは以前のまま")
    ActiveHelpLinksOff = @("ヘルプのアクティブ リンクはオフ", "ヘルプのアクティブ リンクは以前のまま")
    AppsUserInfoAccessOff = @("ユーザー情報はアプリに非公開", "ユーザー情報の共有は以前のまま")
    RecommendedTroubleshootingAsk = @("推奨トラブルシューティングは事前に確認", "推奨トラブルシューティングは以前のまま")
    EdgeBackgroundOff = @("Edge はサインイン時に起動せず、バックグラウンドに残らない", "Edge はサインイン時に起動し、バックグラウンドに残る場合がある")
}

$script:SIText['ko'] = @{
    Advanced = "고급"
    AutoBoost = "AUTO-BOOST"
    BoostDiscord = "Discord 오버레이는 닫지 않습니다."
    BoostDone = "GAME BOOST 켜짐."
    BoostHint = "플레이 중에 닫을 프로그램을 체크하세요. 처음에는 아무것도 체크되어 있지 않습니다."
    BoostNoApps = "체크된 프로그램이 없어 아무것도 닫지 않습니다."
    BoostNothing = "흔한 백그라운드 프로그램이 지금 실행 중이 아닙니다."
    BoostPickFirst = "아무것도 체크되지 않았습니다. BOOST LIST에서 닫을 프로그램을 체크한 뒤 GAME BOOST를 다시 누르세요."
    BoostPickLabel = "BOOST LIST에서 프로그램을 체크하세요."
    BoostPlan = "전원 관리 옵션: {0}"
    BoostResult = "+{0} MB 여유 RAM"
    BottleneckDetails = "CPU {0} - GPU {1} - RAM {2} - 디스크 {3}"
    BottleneckLine = "가장 큰 제한: {0}"
    BottleneckOk = "가장 큰 제한: 없음. 이 PC는 문제없어 보입니다."
    BtnApplyChecked = "체크한 항목 적용"
    BtnBoost = "GAME BOOST"
    BtnGameOver = "GAME OVER"
    BtnGaming = "게이밍 프리셋"
    BtnMeasure = "측정"
    BtnOpenLog = "로그 폴더 열기"
    BtnOptimize = "최적화"
    BtnPickGame = "게임 추가"
    BtnRefresh = "상태 새로고침"
    BtnRestorePoint = "복원 지점"
    BtnSaveCard = "결과 저장"
    BtnUndoAll = "모두 되돌리기"
    CardAfter = "후"
    CardBefore = "전"
    CardMade = "SIGAME로 제작 - YouTube @SINEWS-q5x"
    CardNoMeasure = "아직 측정 없음"
    CardSaved = "공유 카드 저장됨: {0}"
    CardTitle = "SIGAME - 내 결과"
    FooterBase = "SIGAME by SI NEWS. 로그: {0}"
    GameEpic = "Epic Games"
    GameFullscreen = "전체 화면 최적화 끔"
    GameGpu = "GPU 고성능"
    GameNothing = "이 PC에서 Steam 또는 Epic 게임을 찾지 못했습니다."
    GameOverDone = "전원 관리 옵션과 닫았던 프로그램이 복원되었습니다."
    GameSteam = "Steam"
    LabelDns = "DNS 응답"
    LabelFreeRam = "여유 RAM"
    LabelSpeed = "다운로드 속도"
    LabelStartupApps = "켜진 시작 프로그램"
    LimitDisk = "시스템 디스크 여유 공간 15% 미만"
    LimitGpu = "내장 그래픽"
    LimitHdd = "시스템 디스크가 하드 디스크(HDD)"
    LimitNone = "큰 문제 없음: {0}"
    LimitRam = "RAM {0} GB"
    OptimizeHint = "한 번의 클릭으로 이 PC에 안전한 모든 조정을 적용합니다."
    ProveIt = "증명하기"
    SectionBoost = "BOOST LIST"
    SectionGames = "내 게임"
    SectionMachine = "내 PC"
    SectionNetwork = "네트워크와 다운로드"
    SectionPerGame = "게임별"
    SectionStartup = "시작 프로그램"
    SectionTemp = "임시 파일"
    StatusDone = "완료"
    StatusMeasuring = "측정 중 ..."
    StatusPreparing = "시스템 복원 지점과 JSON 백업을 만들고 각 조정의 실제 상태를 읽는 중 ..."
    StatusProgress = "{0} / {1}"
    StatusReady = "준비 완료. 조정을 체크하고 적용을 누르거나 게이밍 프리셋을 사용하세요."
    StatusStarting = "SIGAME 시작 중 ..."
    StatusWorking = "SIGAME가 아직 시작 중입니다. 잠시 기다려 주세요."
    Subtitle = "Windows 10 / Windows 11 게이밍 조정"
    TrustFooter = "오픈 소스. 모든 변경은 되돌릴 수 있습니다. 생성된 복원 지점: {0}"
    TrustFooterWaiting = "오픈 소스. 모든 변경은 되돌릴 수 있습니다. 복원 지점: 대기 중 ..."
}
$script:SICommunityText['ko'] = @{
    AddDone = "게임을 목록에 추가했습니다: {0}. 최적화 또는 플레이를 눌러 최적화하세요."
    AddFail = "게임을 추가할 수 없습니다: {0}"
    AddLauncher = "{0}은(는) 게임이 아니라 런처로 보입니다. SIGAME에는 게임 자체의 exe가 필요합니다 (게임 폴더 안, 보통 Bin 또는 Binaries 폴더).`n`n그래도 {0}을(를) 추가할까요?"
    AddTitle = "추가할 게임의 실행 파일(.exe)을 선택하세요"
    AskAfterAdd = "게임을 추가했습니다: {0}. SI NEWS가 이 게임의 궁극 SI PRESET을 만들기를 원하나요?"
    BtnFeedback = "게임 요청 / 피드백"
    BtnPreset = "SI PRESET"
    BtnPresets = "SI PRESETS"
    BtnRequest = "요청"
    GamesScanning = "이 PC에서 게임을 찾는 중..."
    PresetApplied = "적용됨"
    PresetApply = "적용"
    PresetConfirm = "{0} - {1}`n`n{2}`n`n지금 적용할까요?"
    PresetDone = "SI PRESET {0} 적용됨. 자세한 내용은 SI-GAME.log에 있습니다."
    PresetFail = "SI PRESET {0}이(가) 적용되지 않았습니다: {1}"
    PresetPickGame = "이 PC에서 {0}을(를) 찾지 못했습니다.`n`n{1}`n`n예 = 게임 .exe 위치를 SIGAME에 알려 주고 다시 적용`n아니요 = 닫기"
    PresetPickTitle = "{0}의 .exe는 어디에 있나요?"
    PresetRunning   = "{0}이(가) 실행 중입니다.`n`n{1}`n`n지금 게임을 닫은 다음:`n예 = 다시 적용`n아니요 = 취소"
    PresetFound = "이 PC에서 찾음"
    PresetNotFound = "찾지 못함"
    PresetUndoAsk = "SI PRESET {0}이(가) 이미 적용되어 있습니다.`n`n예 = 원래 설정으로 복원 (되돌리기)`n아니요 = 다시 적용"
    PresetsAuto = "새 SI PRESETS를 다운로드했습니다: {0}"
    PresetsGot = "SI PRESETS {0}개를 다운로드했습니다."
    PresetsIntro = "SI NEWS 영상에서 만든 궁극의 설정입니다. 찾음 = 그 게임이 이 PC에 있습니다."
    PresetsNew = "GitHub에 새로 추가되거나 업데이트된 SI PRESETS가 {0}개 있습니다:`n`n{1}`n`n지금 다운로드할까요?"
    PresetsNone = "이 검색에 맞는 프리셋이 없습니다."
    PresetsOffline = "GitHub에 연결할 수 없습니다: {0}"
    PresetsSearch = "게임 검색..."
    PresetsTitle = "SI PRESETS"
    PresetsUpToDate = "프리셋이 최신입니다 ({0})."
    PresetsUpdate = "새 프리셋 확인"
    ReqCancel = "취소"
    ReqGame = "게임 (SIGAME가 찾지 못한 게임도 가능):"
    ReqIntro = "조정할 게임과 원하는 것을 SI NEWS에 알려 주세요. 요청이 가장 많은 게임은 SIGAME에 궁극 프리셋이 들어갑니다."
    ReqMessage = "더 하실 말씀이 있나요? (선택)"
    ReqNoGame = "먼저 게임 이름을 쓰세요."
    ReqPreview = "보낼 내용:"
    ReqSend = "보내기"
    ReqSent = "SI NEWS에 요청을 보냈습니다: {0}. 감사합니다!"
    ReqTitle = "SI PRESET 요청"
    ReqWants = "무엇을 원하나요?"
    TelemetryOff = "익명 통계 꺼짐."
    TelemetryOn = "익명 통계 켜짐: 일주일에 한 번 SI NEWS가 게임 이름과 CPU/GPU 모델, RAM을 받습니다 (ID 없음, 파일 없음). 다음 SI PRESETS를 고르기 위해서입니다."
    TelemetryTurnOff = "끄기"
    TelemetryTurnOn = "켜기"
    TrayText = "Auto-Boost가 백그라운드에서 게임을 지켜보고 있습니다."
    TrayTitle = "SIGAME가 트레이에서 실행 중입니다"
    UpdateAsk = "GitHub에 SIGAME {0}이(가) 있습니다 (이 사본은 {1}).`n`n{2}`n`n지금 업데이트할까요? 설정, 백업, 프리셋은 그대로 유지됩니다."
    UpdateBusy = "SIGAME {0} 다운로드 중..."
    UpdateDone = "SIGAME {0} 설치됨. SIGAME가 다시 시작됩니다."
    UpdateFail = "업데이트가 설치되지 않았고, 아무것도 바뀌지 않았습니다: {0}"
    UpdatedTo = "SIGAME가 {0}(으)로 자동 업데이트되었습니다."
    WantFps = "FPS 높이기"
    WantLoad = "더 빠른 로딩"
    WantLowEnd = "저사양 PC에서 실행"
    WantStutter = "끊김 / 충돌 해결"
    WantUltra = "메뉴 한계를 넘는 그래픽"
    WantWide = "울트라와이드 / 144 Hz 이상"
    WhatsNew = "SIGAME가 {0}(으)로 자동 업데이트되었습니다.`n`n새로운 기능:`n{1}"
}
$script:SIFpsText['ko'] = @{
    BtnFps = "FPS"
    FpsAutoAsk = "플레이로 게임을 시작할 때마다 FPS를 자동으로 측정할까요?`n`nSIGAME는 게임 로딩을 90초 기다리고, 팝업 없이 60초 측정한 뒤, 짧은 알림을 띄우고 결과 카드를 저장합니다. 예 = 켜기, 아니요 = 끄기 (FPS 버튼은 계속 작동합니다)."
    FpsAutoDone = "{0}: 평균 {1} FPS, 1% low {2} FPS."
    FpsAutoVBetter = "지난번보다 빠름."
    FpsAutoVMixed = "지난번과 비교해 엇갈림."
    FpsAutoVNoise = "지난번과 비교해 실제 변화 없음."
    FpsAutoVWorse = "지난번보다 느림: 게임을 닫으면 그 뒤에 추가한 프리셋을 되돌릴지 SIGAME가 묻습니다."
    FpsBest = "`n`n최근 {0}번 측정 중 최고: 평균 {1} FPS, 1% low {2} FPS ({3}){4}"
    FpsBestSet = ", SI PRESETS: {0}"
    FpsBoundBal = "`n`n병목: 균형 잡힘 (그래픽 카드가 각 프레임의 {0}% 동안 작동)."
    FpsBoundCPU = "`n`n병목: CPU 또는 FPS 제한 (그래픽 카드가 각 프레임의 {0}%만 작동). 먼저 FPS 제한 / V-Sync를 확인하세요. 여기서는 그래픽 설정을 올려도 FPS가 거의 줄지 않습니다."
    FpsBoundGPU = "`n`n병목: GPU (그래픽 카드가 각 프레임의 {0}% 동안 작동). FPS를 높이려면 해상도, 그림자, 업스케일링 품질을 낮추세요. CPU 조정은 도움이 안 됩니다."
    FpsBusy = "FPS 측정이 이미 실행 중입니다."
    FpsCard = "`n`n결과 카드를 {0}에 저장하고 복사했습니다: Discord나 Reddit에 Ctrl+V로 붙여 넣으세요."
    FpsCompare = "`n`n이전 측정 ({0}): 평균 {1} FPS, 1% low {2} FPS`n변화: 평균 {3}, 1% low {4}"
    FpsGetTool = "FPS를 측정하기 위해 SIGAME가 공식 GitHub 페이지에서 PresentMon (Intel, 오픈 소스 MIT, 1 MB)을 다운로드하고 SHA-256 지문을 확인합니다.`n`n지금 다운로드할까요?"
    FpsInput = "`n입력에서 화면까지: {0} ms (중앙값, 측정 중 키와 마우스 입력 기준)."
    FpsKeyNoGame = "SIGAME 목록의 게임이 실행 중이 아닙니다."
    FpsKeyNoTool = "PresentMon을 받으려면 먼저 SIGAME에서 FPS를 한 번 누르세요."
    FpsKeyStart = "{0}: {1}초 측정 중, 계속 플레이하세요."
    FpsNoFrames = "{0}에서 프레임이 오지 않습니다: 측정하는 동안 게임을 화면에 띄워 두고 다시 시도하세요."
    FpsNotRun = "{0}이(가) 실행 중이 아닙니다.`n`n게임을 시작한 뒤 FPS를 클릭하세요: SIGAME가 게임으로 돌아갈 수 있도록 {1}초 기다린 다음, 플레이하는 동안 {2}초 측정합니다."
    FpsPresets = "`n`n활성 SI PRESETS: {0}"
    FpsPro = "`n0.1% low: {0} FPS`n가장 느린 프레임: {1} ms`n끊김: {2} (중앙값의 2배보다 느린 프레임)"
    FpsProShort = "`n가장 느린 프레임: {0} ms`n끊김: {1} (중앙값의 2배보다 느린 프레임)"
    FpsResult = "{0}`n`n평균: {1} FPS`n1% low: {2} FPS`n({4}초 동안 {3} 프레임)"
    FpsShared = "`n`n익명 통계 켜짐: 이 수치는 CPU/GPU 모델과 함께 SI NEWS로 전송됩니다 (파일 없음, ID 없음)."
    FpsStart = "{0} FPS 측정`n`n지금 게임으로 돌아가 평소처럼 플레이하세요. {1}초 후 시작해 {2}초 동안 진행됩니다. 끝나면 SIGAME가 결과를 보여 줍니다."
    FpsStatus = "{0} FPS 측정 중... 게임으로 돌아가 플레이하세요."
    FpsStutCmp = "`n이전 끊김: {0}, 지금: {1}"
    FpsTip = "플레이하는 동안 이 게임의 FPS를 측정합니다 (60초). SI PRESET 전후에 측정하세요."
    FpsTitle = "SIGAME FPS"
    FpsToolBad = "PresentMon 다운로드에 실패했거나 지문이 맞지 않습니다: 아무것도 실행하지 않았습니다."
    FpsUndoAsk = "SI PRESET {0} 이후 FPS가 떨어졌습니다.`n`n지금 원래 설정으로 복원할까요 (되돌리기)? 그다음 게임을 다시 시작하고 다시 측정하세요."
    FpsUndoDone = "SI PRESET {0}을(를) 되돌렸습니다: 원래 설정으로 돌아왔습니다. 게임을 다시 시작하고 다시 측정하세요."
    FpsVBetter = "`n`n판정: 이전 측정보다 빠름."
    FpsVMixed = "`n`n판정: 엇갈림. 평균과 1% low가 반대 방향으로 움직였습니다: 게임의 같은 장소에서 다시 측정하세요."
    FpsVNoise = "`n`n판정: 실제 변화 없음. SIGAME는 평균 또는 1% low가 {0}% 이상 바뀐 경우만 셉니다."
    FpsVUnsteady = "`n`n판정: 뚜렷한 변화 없음. 아무것도 바꾸지 않은 한 번의 측정 안에서도 평균은 {0}%, 1% low는 {1}% 움직였습니다: 그보다 작은 차이는 세지 않습니다. 다른 것은 열지 말고 같은 장면에서 다시 측정하세요."
    FpsVWorse = "`n`n판정: 이전 측정보다 느림. 마지막 프리셋이나 조정을 되돌리고 다시 측정하세요."
}
$script:SIGuardText['ko'] = @{
    Line = "GUARD: 최적화 {0}개가 꺼졌습니다 ({1}). {2}을(를) 눌러 다시 적용하세요."
    Title = "SIGAME GUARD"
}
$script:SIProText['ko'] = @{
    BtnDriver = "{0} 드라이버 페이지"
    BtnExport = "프로필 내보내기"
    BtnImport = "프로필 가져오기"
    BtnWhatsNew = "새로운 기능"
    BtnZip = "지원 zip"
    DriverTip = "GPU 제조사의 공식 드라이버 다운로드 페이지를 엽니다."
    ExportDone = "프로필 저장됨:`n{0}"
    Gpu = "GPU: {0}  -  드라이버 {1} ({2})"
    HintBattery = "{0}이(가) 배터리로 시작되었습니다. 최대 속도를 원하면 충전기를 연결하세요."
    HintPreset = "{0}의 SI PRESET `"{1}`"이(가) 준비되어 있지만 아직 적용되지 않았습니다. SIGAME > SI PRESETS를 여세요."
    ImportBad = "이 파일은 SIGAME 프로필이 아닙니다."
    ImportDone = "프로필 가져옴: 부스트 목록에 게임 {0}개."
    ImportPreset = "이 프로필에는 여기에서 찾았지만 아직 적용되지 않은 게임의 SI PRESETS가 {0}개 있습니다. 지금 적용할까요? 각각 먼저 묻습니다."
    LaunchOpt = "{0}에 한 단계가 더 있습니다: 실행 옵션 {1}을(를) 복사했습니다.`n`nSteam에서: 게임 오른쪽 클릭 > 속성 > 실행 옵션에 붙여 넣으세요 (Ctrl+V)."
    NoNotes = "아직 노트가 없습니다: 다음 업데이트 후에 표시됩니다."
    PowerAc = "전원: 전원 어댑터 연결됨."
    PowerBat = "전원: 배터리 사용 중 ({0}%). 플레이 전에 충전기를 연결하세요: 많은 노트북이 배터리 사용 시 CPU와 GPU를 제한합니다."
    PowerNone = "전원: 배터리 없음 (데스크톱)."
    ProfileTip = "부스트 목록, 적용한 SI PRESETS, 익명 통계 선택을 하나의 파일로: 보관하거나 새로 설치한 뒤 가져오세요."
    Title = "PC 점검과 PRO 도구"
    VoteDown = "이 프리셋은 나에게 안 맞음"
    VoteLocal = "{0} 투표를 여기에 저장했습니다. 익명 통계가 꺼져 있어 전송되지 않습니다."
    VoteThanks = "감사합니다, {0} 투표를 보냈습니다."
    VoteUp = "이 프리셋이 도움이 됨"
    ZipDone = "바탕 화면에 저장됨:`n{0}`n`nSIGAME 보고서와 로그가 들어 있습니다. 비밀번호는 없습니다. 로그에 폴더 경로가 있을 수 있으니 공유하기 전에 확인하세요."
    ZipFail = "지원 zip을 만들 수 없습니다: {0}"
    ZipTip = "SIGAME 보고서와 로그를 바탕 화면의 zip 하나로 모읍니다. GitHub issue에 첨부하세요."
}
$script:SIHudTextMore['ko'] = @{
    AuditInitSub = "시스템 조정, 네트워크 지연, 설치된 게임을 확인하는 중..."
    AuditInitTitle = "PC 스캔 중..."
    AuditNeedFmt = "PC 상태: 최적화 필요 ({0}% - 조정 {1}/{2}, 게임 {3}/{4})"
    AuditOptFmt = "PC 상태: {0}% 최적화됨 (조정 {1}/{2}, 게임 {3}/{4})"
    AuditPartFmt = "PC 상태: 일부 최적화됨 ({0}% - 조정 {1}/{2}, 게임 {3}/{4})"
    AuditSubNeedFmt = "감지된 프로필: {0}. 최적화 {1}개가 준비되었습니다. {2}을(를) 누르면 모두 자동으로 최적화합니다."
    AuditSubOptFmt = "활성 프로필: {0}. PC와 게임이 최고 성능으로 조정되어 있습니다."
    AutoStartWindows = "Windows와 함께 시작 (Auto-Boost와 함께 시스템 트레이에 최소화)"
    BadgeActive = "[활성]"
    BadgePending = "[대기]"
    BarGames = "게임 및 GPU 최대"
    BarKernel = "커널 및 시스템"
    BtnAddGame = "+ 게임 추가 (.exe)"
    BtnInspect = "검사"
    BtnOptimize = "최적화"
    BtnPlay = "플레이"
    BtnRebootNow = "지금 다시 시작"
    BtnTest = "테스트"
    BtnUndo = "모두 되돌리기"
    Card1Title = "1. 프레임 타임 측정과 활성 커널 조정"
    Card2Sub = "최적화하면 모든 게임에 고성능 GPU, 높은 CPU/IO 우선순위, 전체 화면 지연 없음, RAM Auto-Boost가 적용됩니다."
    Card2Title = "2. 감지된 PC 게임"
    Card2TitleFmt = "2. 감지된 PC 게임 ({0}개, {1}개 최적화됨)"
    DiskFreeFmt = "{0} (여유 {1} GB)"
    GameNeedBadge = "[최적화 필요]"
    GameOptBadge = "[최적화됨]"
    GamesEmpty = "스토어에서 자동으로 감지된 게임이 없습니다. `"+ 게임 추가 (.exe)`"로 원하는 게임을 추가하세요."
    GaugePing = "PING MS"
    GaugeReactivity = "반응성 %"
    GaugeTimer = "타이머 MS"
    HeaderBackupInit = "백업: 확인 중..."
    HeaderRestoreInit = "복원 지점: 확인 중..."
    HealthChecking = "게이밍 상태 확인 중 (GPU 드라이버, VBS, 페이지 파일)..."
    HwDetecting = "하드웨어 감지 중..."
    HwSummaryFmt = "CPU: {0}`nGPU: {1}`nRAM: {2}  |  디스크: {3}  |  프로필: {4}"
    LeftHudHeader = "시스템 측정 // PC 상태"
    LogHeader = "자세한 로그 보기 (로그)"
    MetricStartup = "  |  시작: "
    ModeMaxFps = "최대 FPS"
    ModeSession = "이번 세션만 (레지스트리 없음)"
    ModeStreaming = "스트리밍"
    RamDoneFmt = "RAM Panic Boost 완료: +{0} MB 확보 (대기 목록 + 작업 집합), 타이머 0.5ms."
    ReadyStatusFmt = "준비 완료. {0}을(를) 누르면 PC, 네트워크, 게임을 자동으로 최적화합니다."
    RebootBannerText = "HAGS, BCD, CPU 우선순위 26hex를 적용하려면 다시 시작을 권장합니다."
    RebootConfirmMsg = "모든 하드웨어 및 네트워크 최적화를 적용하기 위해 지금 Windows를 다시 시작할까요?"
    RebootConfirmTitle = "Windows 다시 시작"
    RightHudHeader = "하드웨어 진단 및 게이밍 모드"
    StatusStarting = "시작 중..."
    SubHeader = "CYBER-HUD 커널 & e스포츠 최적화 도구"
    TabDashboard = "대시보드 HUD"
    TabInspect = "투명성 및 안티치트"
    TabKernel = "커널 및 조정"
    TabRam = "RAM 확보"
    TrustInit = "SIGAME 보안 실드: 자동 JSON 백업 + 복원 지점 + 안티치트 100% 안전"
    UndoConfirmMsg = "백업에서 PC와 게임의 원래 설정을 모두 복원할까요?"
    UndoConfirmTitle = "모두 되돌리기"
    UndoDoneMsg = "모든 변경(Hard/BCD 조정 포함)이 되돌려졌습니다."
}
$script:SITweakText['ko'] = @{
    GameMode = @("게임 모드", "Windows가 실행 중인 게임을 우선하고 리소스를 몰아줍니다.")
    MouseAcceleration = @("마우스 가속", "마우스 가속을 꺼서 포인터가 조준점을 지나치지 않게 합니다.")
    BackgroundApps = @("백그라운드 앱", "Microsoft Store 앱이 백그라운드에서 실행되지 않게 합니다.")
    VisualEffects = @("시각 효과", "시각 효과를 최적 성능으로 설정합니다.")
    DeliveryOptimization = @("전송 최적화", "Windows가 내 인터넷으로 다른 PC에 업데이트를 보내지 않게 합니다.")
    Telemetry = @("원격 분석", "Microsoft 원격 분석, 오류 보고 서비스, 광고 ID를 끕니다.")
    ActivityHistory = @("활동 기록", "Windows가 활동을 게시하고 업로드하지 않게 합니다.")
    MultiplaneOverlay = @("Multiplane Overlay", "일부 그래픽 카드는 Windows 오버레이와 잘 맞지 않습니다. MPO 동작 방식을 고르세요.")
    Widgets = @("위젯", "작업 표시줄에서 위젯 패널을 제거합니다. 되돌리기로 복원됩니다.")
    WindowsAI = @("Windows AI / Recall", "AI 설정을 숨기고 Recall 기능과 AI 서비스를 끕니다.")
    UltimatePerformance = @("최고의 성능", "전원 관리 옵션 `"최고의 성능`"을 추가하고 켭니다. 노트북에서는 건너뜁니다.")
    GameDVR = @("Game Bar 캡처", "Game Bar 백그라운드 녹화를 꺼서 게임이 몰래 녹화되지 않게 합니다.")
    HAGS = @("하드웨어 가속 GPU 예약", "하드웨어 가속 GPU 예약 (HAGS). 다시 시작이 필요합니다.")
    WindowedGameOptimizations = @("창 모드 게임 최적화", "Windows가 전체 화면 최적화를 창 모드 게임에도 적용합니다.")
    MemoryIntegrity = @("메모리 무결성", "코어 격리 (HVCI). 표시만 하며 SIGAME는 바꾸지 않습니다.")
    TCPAutoTuning = @("TCP 수신 창 자동 조정", "TCP 수신 창이 거의 모든 상황에서 커질 수 있게 합니다. Windows 기본값은 `"normal`"입니다.")
    DNSServer = @("DNS 서버", "사용 중인 네트워크 어댑터의 DNS를 설정합니다. 먼저 고급에서 DNS 테스트를 하세요.")
    NetworkThrottling = @("네트워크 제한 인덱스", "Windows는 네트워크의 10%를 백그라운드용으로 남겨 둡니다. 이 예약을 없앱니다. 다시 시작이 필요합니다.")
    SystemResponsiveness = @("시스템 응답성", "Windows는 프로세서의 20%를 백그라운드용으로 남겨 둡니다. 이를 10%로 줄여 게임 몫을 늘립니다. 다시 시작이 필요합니다.")
    TransparencyEffects = @("투명 효과", "창의 투명 효과를 끕니다. 설정 > 개인 설정 > 색과 같은 항목입니다.")
    HibernationOff = @("최대 절전 모드", "최대 절전 모드를 끄고 hiberfil.sys 공간을 확보합니다. 노트북에는 권장하지 않습니다.")
    TaskbarEndTask = @("작업 표시줄 작업 끝내기", "작업 표시줄 오른쪽 클릭 메뉴에 `"작업 끝내기`"를 추가해 멈춘 게임을 한 번에 닫습니다. Windows 11 전용.")
    MmcssGamesTask = @("Games 작업 우선순위 (MMCSS)", "Windows Games 작업에 High 범주, 우선순위 6, 높은 I/O 우선순위를 설정합니다. 되돌리기로 원래 값이 복원됩니다. 다시 시작이 필요합니다.")
    LongPaths = @("긴 파일 경로 (260자 초과)", "지원하는 Windows와 앱이 260자를 넘는 경로를 쓰게 해서, 깊은 모드와 게임 폴더가 경로가 너무 길다는 오류로 실패하지 않습니다. 되돌리기로 원래 값이 복원됩니다.")
    VerboseStatus = @("시작 및 종료 자세한 메시지", "시작, 종료, 로그인, 로그아웃 때 Windows가 하는 일을 보여 주어 어느 단계가 느리거나 멈췄는지 알 수 있습니다. 되돌리기로 원래 값이 복원됩니다.")
    CrashNoAutoReboot = @("충돌 후 블루스크린에 머무르기", "시스템 충돌 후 바로 다시 시작하지 않고 블루스크린에 머물러, 게임 충돌의 원인 드라이버를 알려 주는 중지 코드를 읽을 수 있습니다. 되돌리기로 원래 값이 복원됩니다.")
    AccessHotkeysOff = @("게임 중 고정 키 바로 가기 끄기", "고정 키 (SHIFT 다섯 번), 필터 키 (오른쪽 SHIFT 8초), 토글 키 (NUM LOCK 누르고 있기)를 여는 바로 가기를 꺼서 게임이 바탕 화면으로 밀려나지 않습니다. 기능 자체는 그대로입니다. 되돌리기로 바로 가기가 복원됩니다.")
    NtfsLastAccessOff = @("NTFS 마지막 액세스 시간 끄기", "NTFS 드라이브에서 폴더를 나열할 때 Windows가 각 폴더의 마지막 액세스 시간을 업데이트하지 않아, 큰 게임과 모드 폴더를 나열할 때 디스크 쓰기가 줄어듭니다. 되돌리기로 원래 값이 복원됩니다. 다시 시작해야 합니다.")
    PcieAspmOff = @("PCIe 링크 절전 끄기", "활성 전원 계획의 PCI Express 링크 상태 전원 관리를 전원 연결 시와 배터리 사용 시 모두 끔으로 설정해, 유휴 PCIe 링크 (그래픽 카드, NVMe 드라이브)가 저전력 상태로 내려가지 않습니다. 전력 사용이 늘며 특히 노트북에서 그렇습니다. UNDO로 이전 값이 돌아옵니다.")
    DiskIdleOff = @("하드 디스크 끄지 않음", "활성 전원 관리 옵션의 '다음 시간 이후에 하드 디스크 끄기'를 전원 연결 시와 배터리 사용 시 모두 0 = 안 함으로 설정합니다. 게임이 로딩하는 동안 하드 디스크가 멈췄다가 다시 회전하지 않습니다. 전력 소모가 늘며 특히 노트북에서 그렇습니다. UNDO로 이전 값을 되돌립니다.")
    CoreParkingOff = @("CPU 코어 파킹 끄기", "활성 전원 관리 옵션의 파킹되지 않는 최소 코어 수(CPMinCores)를 전원 연결 시와 배터리 사용 시 모두 100%로 설정합니다. Microsoft는 100%에서 코어 파킹 알고리즘이 비활성화된다고 설명하므로 모든 논리 프로세서가 활성 상태로 유지됩니다. 코어 클래스가 두 가지인 CPU에서는 두 번째 클래스에도 적용합니다. 전력 소모가 늘어납니다. UNDO로 이전 값을 되돌립니다.")
    MinProcessorState100 = @("전원 연결 시 최소 프로세서 상태 100%", "전원 연결 시 활성 전원 관리 옵션의 최소 프로세서 상태를 100%로 설정해 게임 중 CPU가 최대 성능 상태 아래로 내려가지 않습니다. 코어 클래스가 두 가지인 CPU에서는 두 번째 클래스에도 적용합니다. 배터리 값은 그대로입니다. 전력 소모와 발열이 늘어납니다. UNDO로 이전 값을 되돌립니다.")
    BoostAggressive = @("전원 연결 시 프로세서 부스트 모드 적극적", "전원 연결 시 활성 전원 관리 옵션의 프로세서 성능 부스트 모드를 '적극적'으로 설정합니다. Microsoft는 적극적일 때 CPPC 프로세서에서 OS가 최대 부스트를 선택하고, 사용일 때는 목표 부스트를 선택한다고 설명합니다. 배터리 값은 그대로입니다. 전력 소모와 발열이 늘어납니다. UNDO로 이전 값을 되돌립니다.")
    AhciLinkActive = @("전원 연결 시 SATA 링크 절전 끄기", "전원 연결 시 활성 전원 관리 옵션의 AHCI 링크 전원 관리 - HIPM/DIPM을 '활성'으로 설정합니다. Microsoft는 활성일 때 AHCI(SATA)로 연결된 디스크와 SSD에 링크 전원 관리가 사용되지 않는다고 설명합니다. 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    DeviceIdlePerformance = @("전원 연결 시 장치 유휴 정책 성능", "전원 연결 시 활성 전원 관리 옵션의 장치 유휴 정책을 '성능'으로 설정합니다. Microsoft는 성능일 때 Windows 커널 전원 관리자가 감시하는 장치에 절전용 대신 성능용 유휴 시간 제한이 사용된다고 설명합니다. 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    EnergyPreferencePerformance = @("전원 연결 시 CPU 에너지 기본 설정을 성능 우선으로", "전원 연결 시 활성 전원 관리 옵션의 PerfEnergyPreference를 모든 프로세서 클래스에서 0으로 설정합니다. Microsoft는 0이면 에너지 성능 기본 설정 레지스터가 성능을 우선하도록 설정된다고 설명합니다. CPPC 버전 2와 자율 모드가 켜진 시스템에서 작동합니다. 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    IncreasePolicyRocket = @("전원 연결 시 CPU 속도를 바로 최고 상태로", "전원 연결 시 활성 전원 관리 옵션의 PerfIncreasePolicy를 모든 프로세서 클래스에서 Rocket으로 설정합니다. Microsoft는 이 값이면 CPU에 더 많은 성능이 필요할 때 단계적으로 올리지 않고 가장 빠른 성능 상태를 선택한다고 설명합니다. Microsoft는 자율 성능 상태가 켜진 시스템에는 적용되지 않는다고 밝힙니다. 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    LatencyHintMax = @("전원 연결 시 클릭과 터치에 CPU 최대 속도", "전원 연결 시 활성 전원 관리 옵션의 PerfLatencyHint를 모든 프로세서 클래스에서 100%로 설정합니다. Microsoft는 지연 민감도 힌트가 마우스 버튼을 놓는 동작이나 터치 제스처 같은 이벤트에서 생성되며, 그때 시스템 전체 성능이 설정한 수준까지 올라간다고 설명합니다. 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    DutyCyclingOff = @("전원 연결 시 CPU 듀티 사이클링 끄기", "전원 연결 시 활성 전원 관리 옵션의 DutyCycling을 '사용 안 함'으로 설정합니다. Microsoft는 사용 안 함일 때 프로세서 듀티 사이클링이 허용되지 않는다고 설명합니다(지원하는 시스템). 배터리 값은 그대로입니다. UNDO로 이전 값을 되돌립니다.")
    WakeTimersOff = @("절전 모드 해제 타이머 끄기 (전원 관리 옵션)", "활성 전원 관리 옵션의 '절전 모드 해제 타이머 허용'(RTCWAKE)을 전원 연결 시와 배터리 사용 시 모두 '사용 안 함'으로 설정해 예약된 작업이 더 이상 PC를 절전 모드에서 깨우지 않게 합니다. Windows 값: 0 = 사용 안 함, 1 = 사용, 2 = 중요한 절전 모드 해제 타이머만. Microsoft는 msched.admx에서 운영 체제의 절전 모드 해제 정책이 명시적으로 사용 안 함이면 자동 유지 관리 절전 모드 해제 정책은 효과가 없다고 설명합니다. UNDO로 이전 값을 되돌립니다.")
    FastStartupOff = @("빠른 시작 끄기", "HiberbootEnabled를 0으로 설정합니다. Microsoft가 빠른 시작을 끄는 값으로 설명하는 값이며, 종료할 때 더 이상 빠른 시작을 사용하지 않습니다. UNDO로 이전 값을 되돌립니다.")
    PowerThrottlingOff = @("Power Throttling 끄기", "Microsoft 정책 Turn off Power Throttling을 사용으로 설정합니다. Microsoft 설명: 이 정책을 사용하면 Power Throttling이 꺼지고, 사용 안 함 또는 구성되지 않음이면 사용자가 이 설정을 제어합니다. Microsoft는 이 정책을 Pro, Enterprise, Education 에디션용으로 안내합니다. UNDO로 이전 값을 되돌립니다.")
    FeedbackNotificationsOff = @("피드백 알림 없음", "Microsoft 정책 Do not show feedback notifications를 사용으로 설정합니다. Microsoft 설명: 이 정책을 사용하면 사용자는 피드백 허브 앱을 통한 피드백 알림을 더 이상 보지 않습니다. UNDO로 이전 값을 되돌립니다.")
    TailoredExperiencesOff = @("진단 데이터로 맞춤형 환경 사용 안 함", "Microsoft 정책 Do not use diagnostic data for tailored experiences를 현재 사용자에 대해 사용으로 설정합니다. Microsoft 설명: 이 정책을 사용하면 Windows는 이 장치의 진단 데이터를 사용해 잠금 화면 콘텐츠, Windows 팁, Microsoft 소비자 기능 등을 맞춤화하지 않습니다. 팁과 제안은 계속 표시되지만 관련성이 낮을 수 있습니다. UNDO로 이전 값을 되돌립니다.")
    ThirdPartySuggestionsOff = @("Windows 추천에서 타사 제안 없음", "Microsoft 정책 Do not suggest third-party content in Windows spotlight를 현재 사용자에 대해 사용으로 설정합니다. Microsoft 설명: 이 정책은 잠금 화면 추천, 시작 메뉴의 추천 앱, Windows 팁 같은 Windows 추천 기능에서 타사 게시자의 앱과 콘텐츠 제안을 제어합니다. Microsoft 기능, 앱, 서비스 제안은 계속 표시될 수 있습니다. UNDO로 이전 값을 되돌립니다.")
    SearchLocationOff = @("검색에서 위치 사용 안 함", "Microsoft 정책 Allow search and Cortana to use location을 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 정책은 검색과 Cortana가 위치 기반 결과를 제공할 수 있는지 정하며, 0이 가장 제한적인 값입니다. 검색이 위치를 사용하지 않습니다. UNDO로 이전 값을 되돌립니다.")
    RemovableDriveIndexingOff = @("이동식 드라이브 색인 안 함", "Microsoft 정책 Do not allow locations on removable drives to be added to libraries를 사용으로 설정합니다. Microsoft 설명: 이 정책을 사용하면 이동식 드라이브의 위치를 라이브러리에 추가할 수 없고 색인할 수도 없습니다. UNDO로 이전 값을 되돌립니다.")
    ClipboardHistoryOff = @("클립보드 검색 기록 끔", "Microsoft 정책 Allow Clipboard History를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 정책은 클립보드 내용 기록을 메모리에 저장할 수 있는지 정하며, 사용 안 함으로 하면 기록이 저장되지 않습니다. 변경은 즉시 적용됩니다. Win+V에 기록이 표시되지 않습니다. UNDO로 이전 값을 되돌립니다.")
    CrossDeviceClipboardOff = @("장치 간 클립보드 동기화 안 함", "Microsoft 정책 Allow Clipboard synchronization across devices를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 정책을 사용 안 함으로 하면 장치끼리 클립보드 내용을 공유할 수 없습니다. 0이 가장 제한적인 값이며 변경은 즉시 적용됩니다. UNDO로 이전 값을 되돌립니다.")
    CortanaOff = @("Cortana 끔", "Microsoft 정책 Allow Cortana를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 설정을 사용 안 함으로 하면 Cortana가 꺼지며, 장치에서 항목을 찾는 검색은 계속 사용할 수 있습니다. UNDO로 이전 값을 되돌립니다.")
    FindMyDeviceOff = @("내 장치 찾기 끔", "Microsoft 정책 Turn On/Off Find My Device를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 내 장치 찾기가 켜져 있으면 장치와 위치가 클라우드에 등록되고, 꺼져 있으면 등록되지 않으며 내 장치 찾기 기능이 작동하지 않습니다. UNDO로 이전 값을 되돌립니다.")
    BrowserSyncOff = @("브라우저 설정 동기화 안 함", "Microsoft 정책 Do not sync browser settings를 Disable Syncing(2)으로 설정합니다. Microsoft 설명: 이 PC와 브라우저 그룹이 동기화되지 않으며, 기록과 즐겨찾기 같은 정보가 동기화되지 않고 설정 동기화 페이지에서 꺼집니다. UNDO로 이전 값을 되돌립니다.")
    OnlineSpeechOff = @("온라인 음성 인식 끔", "Microsoft 정책 Allow users to enable online speech recognition services를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 정책을 사용 안 함으로 하면 음성 서비스가 꺼지고 사용자가 설정에서 켤 수 없습니다. 0이 가장 제한적인 값입니다. UNDO로 이전 값을 되돌립니다.")
    AdvertisingIdPolicyOff = @("모든 사용자 광고 ID 끔 (정책)", "Microsoft 정책 Turn off the advertising ID를 PC 전체에 사용(1)으로 설정합니다. Microsoft 설명: 이 정책을 사용하면 광고 ID가 꺼지고 앱이 앱 간 환경에 ID를 사용할 수 없습니다. 일반 광고 ID tweak는 현재 사용자만 바꾸며, 이것은 장치 정책입니다. UNDO로 이전 값을 되돌립니다.")
    SearchHighlightsOff = @("검색 하이라이트 끔", "Microsoft 정책 Allow search highlights를 끔(0)으로 설정합니다. Microsoft 설명: 이 설정을 사용 안 함으로 하면 검색 홈과 작업 표시줄 검색 상자(Windows 10) 또는 시작 메뉴 검색 상자(Windows 11)의 검색 하이라이트가 꺼집니다. UNDO로 이전 값을 되돌립니다.")
    WebSearchResultsOff = @("Windows 검색에 웹 결과 없음", "Microsoft 정책 Do not search the web or display web results in Search를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 사용자가 검색할 때 웹에서 쿼리가 수행되지 않고 웹 결과가 표시되지 않습니다. UNDO로 이전 값을 되돌립니다.")
    MapsAutoUpdateOff = @("지도 자동 다운로드 안 함", "Microsoft 정책 Turn off Automatic Download and Update of Map Data를 강제 끔(0)으로 설정합니다. Microsoft 설명: 지도 데이터의 자동 다운로드와 업데이트를 사용하지 않으며, 시스템 > 오프라인 지도에서 확인할 수 있습니다. UNDO로 이전 값을 되돌립니다.")
    WerPolicyOff = @("Windows 오류 보고 끔 (정책)", "Microsoft 정책 Disable Windows Error Reporting를 사용(1)으로 설정합니다. Microsoft 설명: 소프트웨어가 작동을 멈추거나 실패해도 보고서가 수집되거나 Microsoft로 전송되지 않으며, 제어판의 보안 및 유지 관리에서 해결 정보를 사용할 수 없습니다. UNDO로 이전 값을 되돌립니다.")
    WerAdditionalDataOff = @("오류 보고 추가 데이터 안 보냄", "Microsoft 정책 Do not send additional data를 사용(1)으로 설정합니다. Microsoft 설명: Windows 오류 보고 보고서에 대한 Microsoft의 추가 데이터 요청은 사용자에게 알리지 않고 자동으로 거부됩니다. UNDO로 이전 값을 되돌립니다.")
    TileNotificationsOff = @("라이브 타일 알림 끔", "Microsoft 정책 Turn off tile notifications를 현재 사용자에 사용(1)으로 설정합니다. Microsoft 설명: 앱과 시스템 기능이 시작 화면의 타일과 타일 배지를 업데이트할 수 없으며, 다시 시작할 필요가 없습니다. UNDO로 이전 값을 되돌립니다.")
    LinguisticDataOff = @("잉크 및 입력 데이터 Microsoft로 보내지 않음", "Microsoft 정책 Improve inking and typing recognition을 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 정책은 Windows에서 실행되는 앱과 서비스의 언어 인식 및 제안 기능을 개선하기 위해 잉크 및 입력 데이터를 Microsoft로 보내는 기능을 제어합니다. UNDO로 이전 값을 되돌립니다.")
    GameDvrPolicyOff = @("모든 사용자 게임 녹화 끔 (정책)", "Microsoft 정책 Enables or disables Windows Game Recording and Broadcasting를 PC 전체에 허용 안 함(0)으로 설정합니다. Microsoft 설명: 이 설정을 사용 안 함으로 하면 Windows 게임 녹화가 허용되지 않습니다. 일반 Game DVR tweak는 현재 사용자만 바꾸며, 이것은 장치 정책입니다. UNDO로 이전 값을 되돌립니다.")
    FontProvidersOff = @("온라인 글꼴 다운로드 안 함", "Microsoft 정책 Enable Font Providers를 허용 안 함(0)으로 설정합니다. Microsoft 설명: fs.microsoft.com으로의 트래픽이 없고 로컬에 설치된 글꼴만 사용할 수 있습니다. 다시 시작한 후(또는 FontCache 서비스를 다시 시작한 후) 적용됩니다. UNDO로 이전 값을 되돌립니다.")
    PhoneLinkOff = @("휴대폰-PC 연결 끔", "Microsoft 정책 Phone-PC linking on this device를 연결 안 함(0)으로 설정합니다. Microsoft 설명: 장치를 휴대폰에 연결할 수 없고, 연결된 휴대폰의 장치 목록에서 자신을 제거하며, PC에서 계속 환경에 참여할 수 없습니다. 다시 시작한 후 적용됩니다. UNDO로 이전 값을 되돌립니다.")
    SpeechModelUpdateOff = @("백그라운드 음성 모델 다운로드 안 함", "Microsoft 정책 Allow automatic update of Speech Data를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 사용(기본값)이면 장치가 업데이트된 음성 인식 및 음성 합성 모델을 주기적으로 확인하고 BITS로 Microsoft 서비스에서 다운로드합니다. 0이면 이 업데이트가 중지됩니다. UNDO로 이전 값을 되돌립니다.")
    NotificationMirroringOff = @("알림 미러링 끔", "Microsoft 정책 Turn off notification mirroring을 현재 사용자에 사용(1)으로 설정합니다. Microsoft 설명: 앱과 시스템의 알림이 다른 장치로 미러링되지 않으며, 다시 시작할 필요가 없습니다. UNDO로 이전 값을 되돌립니다.")
    WiFiSenseOff = @("추천 개방형 핫스폿에 자동 연결 안 함", "Microsoft 정책 Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services를 허용 안 함(0)으로 설정합니다. Microsoft 설명: 추천 개방형 핫스폿에 연결, 연락처가 공유한 네트워크에 연결, 유료 서비스 사용이 꺼지고 사용자가 켤 수 없습니다. UNDO로 이전 값을 되돌립니다.")
    InkSuggestedAppsOff = @("Windows Ink 작업 영역에 추천 앱 없음", "Microsoft 정책 Allow suggested apps in Windows Ink Workspace를 허용 안 함(0)으로 설정합니다. Microsoft는 값 0 허용 안 함, 1(기본값) 허용을 문서화합니다. UNDO로 이전 값을 되돌립니다.")
    CortanaAboveLockOff = @("잠금 화면에서 Cortana 음성 사용 안 함", "Microsoft 정책 Allow Cortana above lock screen을 허용 안 함(0)으로 설정합니다. Microsoft 설명: 사용 안 함으로 하면 사용자가 음성으로 Cortana를 사용하려면 시스템 잠금을 해제해야 합니다. UNDO로 이전 값을 되돌립니다.")
    PeopleBarOff = @("People 표시줄 끔", "Microsoft 정책 Remove the People Bar from the taskbar를 현재 사용자에 사용(1)으로 설정합니다. Microsoft 설명: 작업 표시줄에서 사람 아이콘이 제거되고 작업 표시줄 설정의 해당 토글도 사라지며 사용자가 사람을 작업 표시줄에 고정할 수 없습니다. UNDO로 이전 값을 되돌립니다.")
    DriverUpdatesOff = @("Windows Update에서 드라이버 제외 (정책)", "Microsoft 정책 Do not include drivers with Windows Updates를 PC 전체에 사용(1)으로 설정합니다. Microsoft 설명: 사용하면 Windows 품질 업데이트에 드라이버가 포함되지 않습니다. Microsoft는 Pro, Enterprise, Education용으로 안내합니다(Home 제외). 그래픽 드라이버를 제조사에서 직접 설치할 때 유용합니다. UNDO로 원래 값을 되돌립니다.")
    RecallSnapshotsOff = @("Recall 스냅숏 없음 (정책)", "Microsoft 정책 Turn off saving snapshots for use with Recall를 PC 전체에 1로 설정합니다. Microsoft 설명: 1이면 Recall용 스냅숏이 저장되지 않습니다. Microsoft는 Pro, Enterprise, Education(Home 제외), KB5055627 이후의 Windows 11 24H2용으로 안내합니다. Windows AI / Recall 조정은 AI 설정을 숨기고, 이것은 문서화된 장치 정책입니다. UNDO로 원래 값을 되돌립니다.")
    WidgetsPolicyOff = @("PC 전체 위젯 끄기 (정책)", "Microsoft 정책 Allow widgets를 PC 전체에 0(허용 안 함)으로 설정합니다. Microsoft 설명: 작업 표시줄의 콘텐츠를 포함한 위젯 기능 전체에 적용됩니다. Microsoft는 Pro, Enterprise, Education(Home 제외), Windows 11용으로 안내합니다. Widgets 조정은 내 사용자의 버튼만 숨기고, 이것은 문서화된 장치 정책입니다. UNDO로 원래 값을 되돌립니다.")
    SearchBoxHistoryOff = @("파일 탐색기 검색 기록 없음 (정책)", "Microsoft 정책 Turn off display of recent search entries in the File Explorer search box를 내 사용자에 사용(1)으로 설정합니다. Microsoft 설명: 파일 탐색기가 검색 상자에 입력하는 동안 추천을 표시하지 않고 검색 상자 입력을 레지스트리에 저장하지 않습니다. Microsoft는 Pro, Enterprise, Education용으로 안내합니다(Home 제외). UNDO로 원래 값을 되돌립니다.")
    BackgroundAppsPolicyOff = @("Windows 앱 백그라운드 실행 차단 (정책)", "Microsoft 정책 Let Windows apps run in the background를 PC 전체에 Force Deny(2)로 설정합니다. Microsoft는 2를 가장 제한적인 값으로 설명하며, Windows 앱의 문자, 이메일, 음성 메일 알림이 멈출 수 있다고 경고합니다. Microsoft는 Pro, Enterprise, Education용으로 안내합니다(Home 제외). 백그라운드 앱 조정은 내 사용자 설정만 바꾸고, 이것은 문서화된 장치 정책입니다. UNDO로 원래 값을 되돌립니다.")
    CloudSearchOff = @("Windows 검색에서 클라우드 원본 사용 안 함 (정책)", "Microsoft 정책 Allow Cloud Search를 PC 전체에 0(허용 안 함)으로 설정합니다. Microsoft 설명: 이 정책은 검색이 OneDrive, SharePoint 같은 클라우드 원본을 검색할 수 있는지 정합니다. Microsoft는 Pro, Enterprise, Education용으로 안내합니다(Home 제외). UNDO로 원래 값을 되돌립니다.")
    IndexerBatteryPause = @("배터리 사용 시 인덱싱 일시 중지 (정책)", "Microsoft 그룹 정책 Prevent indexing when running on battery power to conserve energy를 PC 전체에 사용(1)으로 설정합니다. Microsoft Search.admx 설명: 사용하면 컴퓨터가 배터리로 작동할 때마다 인덱서가 일시 중지됩니다. 기본값은 사용 안 함입니다. 노트북용. UNDO로 원래 값을 되돌립니다.")
    NoAutoRebootLoggedOn = @("로그인 중 업데이트 자동 다시 시작 안 함 (정책)", "Microsoft 그룹 정책 NoAutoRebootWithLoggedOnUsers를 PC 전체에 사용(1)으로 설정합니다. Microsoft WindowsUpdate.admx 설명: 사용하면 사용자가 로그인해 있는 동안 자동 업데이트가 예약된 설치 중에 컴퓨터를 자동으로 다시 시작하지 않고, 대신 사용자에게 다시 시작하라고 알립니다. Microsoft에 따르면 자동 업데이트가 설치를 예약하도록 설정된 경우(Configure Automatic Updates)에만 적용되며, 그렇지 않으면 효과가 없습니다. UNDO로 원래 값을 되돌립니다.")
    AccountNotifStartOff = @("시작 메뉴 계정 알림 끄기 (정책)", "Microsoft 정책 Turn off account notifications in Start(DisableAccountNotifications)를 내 사용자에 대해 1로 설정합니다. Microsoft 설명: 사용하면 Windows는 Microsoft 계정과 로컬 사용자에 대해 시작 메뉴의 사용자 타일에 계정 관련 알림을 보내지 않습니다. Microsoft는 Windows 11 24H2 이상의 Pro, Enterprise, Education용으로 안내합니다(Home 제외). UNDO로 원래 값을 되돌립니다.")
    SettingsOnlineTipsOff = @("설정 앱 온라인 팁 끄기 (정책)", "Microsoft 그룹 정책 Allow Online Tips(AllowOnlineTips)를 PC 전체에 사용 안 함(0)으로 설정합니다. Microsoft ControlPanel.admx 설명: 사용 안 함으로 설정하면 설정 앱이 팁과 도움말 콘텐츠를 가져오기 위해 Microsoft 콘텐츠 서비스에 연결하지 않습니다. UNDO로 원래 값을 되돌립니다.")
    NewsFeedsPolicyOff = @("작업 표시줄 뉴스 및 관심사 끄기 (Windows 10 정책)", "Microsoft 그룹 정책 EnableFeeds(작업 표시줄의 뉴스 및 관심사)를 PC 전체에 사용 안 함(0)으로 설정합니다. Microsoft Feeds.admx 설명: 이 정책은 장치에서 뉴스 및 관심사를 허용할지 정합니다. Windows 10 작업 표시줄 피드이며, Windows 11은 위젯 정책 조정이 담당합니다. UNDO로 원래 값을 되돌립니다.")
    LockScreenToastsOff = @("잠금 화면 알림 메시지 끄기 (정책)", "Microsoft 그룹 정책 NoToastApplicationNotificationOnLockScreen을 내 사용자에 대해 사용(1)으로 설정합니다. Microsoft WPN.admx 설명: 사용하면 앱이 잠금 화면에 알림 메시지를 표시할 수 없으며, 컴퓨터나 서비스를 다시 시작할 필요가 없습니다. UNDO로 원래 값을 되돌립니다.")
    CloudNotificationsOff = @("알림에 네트워크 사용 안 함 (WNS, 정책)", "Microsoft 그룹 정책 NoCloudApplicationNotification을 PC 전체에 사용(1)으로 설정합니다. Microsoft WPN.admx 설명: Windows와 Windows 푸시 알림 서비스(WNS) 간의 연결을 끕니다. 앱과 시스템 기능은 WNS나 알림 폴링 API를 통해 네트워크에서 알림을 받을 수 없고, 앱은 타일 업데이트를 위해 서비스를 폴링할 수 없습니다. PC에서 실행되는 앱이 로컬 API 호출로 보내는 알림은 계속 작동합니다. 다시 시작할 필요가 없습니다. 주의: Store 앱의 푸시 알림이 멈춥니다. UNDO로 원래 값을 되돌립니다.")
    AppTelemetryOff = @("애플리케이션 원격 분석 끄기 (정책)", "Microsoft 그룹 정책 '애플리케이션 원격 분석 끄기'(AITEnable = 0)를 PC 전체에 설정합니다. Microsoft AppCompat.admx 설명: 애플리케이션 원격 분석은 앱이 특정 Windows 시스템 구성 요소를 익명으로 사용하는 것을 추적하는 메커니즘이며, 이 정책은 해당 사용 데이터 수집을 중지합니다. 새로 시작한 앱에 적용되며, 모든 앱에서 중지하려면 PC를 다시 시작하라고 Microsoft는 설명합니다. UNDO로 원래 값을 되돌립니다.")
    StepsRecorderOff = @("단계 레코더 끄기 (정책)", "Microsoft 그룹 정책 '단계 레코더 끄기'(DisableUAR = 1)를 PC 전체에 설정합니다. Microsoft AppCompat.admx 설명: 단계 레코더는 사용자가 수행한 단계를 기록하며 키보드와 마우스 입력, 사용자 인터페이스 데이터, 스크린샷을 포함합니다. 이 데이터는 Windows 오류 보고 같은 피드백 시스템에서 쓰일 수 있습니다. 이 정책을 사용하면 단계 레코더가 사용 안 함으로 설정됩니다. UNDO로 원래 값을 되돌립니다.")
    CeipOff = @("고객 환경 개선 프로그램 끄기 (정책)", "Microsoft 그룹 정책 'Windows 고객 환경 개선 프로그램 끄기'(CEIPEnable = 0)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: 이 프로그램은 하드웨어 구성과 소프트웨어 및 서비스 사용 방식에 대한 정보를 수집해 추세와 사용 패턴을 파악합니다. 이 정책을 사용하면 모든 사용자가 참여하지 않게 됩니다. AppCompat.admx에도 이 프로그램이 꺼지면 애플리케이션 원격 분석도 꺼진다고 나와 있습니다. UNDO로 원래 값을 되돌립니다.")
    AutoPlayOffAllDrives = @("모든 드라이브에서 자동 실행 끄기 (정책)", "Microsoft 그룹 정책 '자동 실행 끄기'를 '모든 드라이브'(NoDriveTypeAutoRun = 255)로 PC 전체에 설정합니다. Microsoft AutoPlay.admx 설명: 자동 실행은 미디어를 넣자마자 드라이브를 읽기 시작해 프로그램 설치 파일과 음악 또는 오디오 미디어가 바로 시작됩니다. 이 정책은 이동식 및 CD-ROM 드라이브 또는 모든 드라이브에서 자동 실행을 끄며, 이 조정은 '모든 드라이브'를 사용합니다. 기본적으로 꺼진 드라이브에서 자동 실행을 켤 수는 없습니다. UNDO로 원래 값을 되돌립니다.")
    AutorunCommandsOff = @("AutoRun 명령 실행 안 함 (정책)", "Microsoft 그룹 정책 'AutoRun의 기본 동작 설정'을 'AutoRun 명령 실행 안 함'(NoAutorun = 1)으로 PC 전체에 설정합니다. Microsoft AutoPlay.admx 설명: AutoRun 명령은 보통 autorun.inf 파일에 있으며 설치 프로그램이나 다른 루틴을 시작합니다. 사용자 모르게 코드가 실행되는 것은 보안 문제이며, Windows Vista부터 기본 동작은 사용자에게 묻는 것입니다. 이 선택으로 AutoRun 명령이 완전히 꺼집니다. UNDO로 원래 값을 되돌립니다.")
    HandwritingSharingOff = @("필기 샘플 공유 안 함 (정책)", "Microsoft 그룹 정책 '필기 개인 설정 데이터 공유 끄기'(PreventHandwritingDataSharing = 1)를 PC 전체에 설정합니다. Microsoft ShapeCollector.admx 설명: 필기 인식 개인 설정 도구를 사용하면 태블릿 PC 사용자가 필기 샘플을 제공해 인식을 자신의 글씨체에 맞출 수 있습니다. 이 도구는 샘플을 선택적으로 Microsoft와 공유할 수 있고 보안 연결로 Microsoft에 보고서를 보냅니다. 이 정책을 사용하면 사용자는 샘플을 Microsoft와 공유하도록 선택할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    HandwritingErrorReportsOff = @("필기 인식 오류 보고 끄기 (정책)", "Microsoft 그룹 정책 '필기 인식 오류 보고 끄기'(PreventHandwritingErrorReports = 1)를 PC 전체에 설정합니다. Microsoft InkWatson.admx 설명: 이 도구로 사용자는 태블릿 PC 입력 패널에서 발견한 오류를 보고할 수 있으며, 도구는 오류 보고서를 만들어 보안 연결로 Microsoft에 보냅니다. 이 정책을 사용하면 사용자는 도구를 시작하거나 Microsoft에 오류 보고서를 보낼 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    WebWizardDownloadOff = @("웹 마법사 공급자 다운로드 안 함 (정책)", "Microsoft 그룹 정책 '웹 게시 및 온라인 주문 마법사의 인터넷 다운로드 끄기'(NoWebServices = 1)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: 이 마법사로 사용자는 온라인 저장소, 사진 인쇄 같은 서비스 회사를 고를 수 있습니다. 기본적으로 Windows는 Windows 웹 사이트에서 다운로드한 공급자와 레지스트리의 공급자를 표시합니다. 이 정책을 사용하면 Windows는 공급자를 다운로드하지 않고 로컬 레지스트리에 캐시된 공급자만 표시합니다. UNDO로 원래 값을 되돌립니다.")
    WebWizardTasksOff = @("'인화 주문' 및 '웹에 게시' 작업 끄기 (정책)", "Microsoft 그룹 정책 2개를 PC 전체에 설정합니다: '사진 인화 주문 작업 끄기'(NoOnlinePrintsWizard = 1)와 '파일 및 폴더의 웹에 게시 작업 끄기'(NoPublishingWizard = 1). Microsoft ICM.admx 설명: 온라인 인화 주문 마법사와 웹 게시 마법사는 사용자가 인화를 주문하거나 콘텐츠를 웹에 게시할 수 있도록 공급자 목록을 다운로드합니다. 이 정책을 사용하면 해당 작업이 Windows 폴더에서 제거됩니다. UNDO로 원래 값을 되돌립니다.")
    LockScreenCameraOff = @("잠금 화면 카메라 사용 안 함 (정책)", "Microsoft 그룹 정책 '잠금 화면 카메라 사용 금지'(NoLockScreenCamera = 1)를 PC 전체에 설정합니다. Microsoft ControlPanelDisplay.admx 설명: 기본적으로 사용자는 잠금 화면에서 사용 가능한 카메라 호출을 켤 수 있습니다. 이 정책을 사용하면 PC 설정의 잠금 화면 카메라 토글이 비활성화되고 잠금 화면에서 카메라를 호출할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    LockScreenSlideshowOff = @("잠금 화면 슬라이드 쇼 사용 안 함 (정책)", "Microsoft 그룹 정책 '잠금 화면 슬라이드 쇼 사용 금지'(NoLockScreenSlideshow = 1)를 PC 전체에 설정합니다. Microsoft ControlPanelDisplay.admx 설명: 기본적으로 사용자는 PC를 잠근 뒤 실행되는 슬라이드 쇼를 켤 수 있습니다. 이 정책을 사용하면 사용자는 PC 설정에서 슬라이드 쇼 설정을 바꿀 수 없고 슬라이드 쇼가 시작되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    StoreOpenWithOff = @("'연결 프로그램'에서 Store 검색 사용 안 함 (정책)", "Microsoft 그룹 정책 'Store 액세스 끄기'(NoUseStoreOpenWith = 1)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: 컴퓨터의 어떤 앱에도 연결되지 않은 파일 형식이나 프로토콜을 열면 사용자는 로컬 앱을 선택하거나 Store 서비스로 앱을 찾을 수 있습니다. 이 정책을 사용하면 '연결 프로그램' 대화 상자의 'Store에서 앱 찾기' 항목이 제거됩니다. UNDO로 원래 값을 되돌립니다.")
    HttpPrintingOff = @("HTTP를 통한 인쇄 사용 안 함 (정책)", "Microsoft 그룹 정책 'HTTP를 통한 인쇄 끄기'(DisableHTTPPrinting = 1)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: HTTP를 통한 인쇄를 사용하면 클라이언트가 인트라넷과 인터넷의 프린터로 인쇄할 수 있습니다. 이 정책은 클라이언트 쪽에만 적용되며, 사용하면 클라이언트는 HTTP를 통해 인터넷 프린터로 인쇄할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    WebPnPDownloadOff = @("HTTP를 통한 인쇄 드라이버 다운로드 사용 안 함 (정책)", "Microsoft 그룹 정책 'HTTP를 통한 인쇄 드라이버 다운로드 끄기'(DisableWebPnPDownload = 1)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: 이 정책은 클라이언트가 HTTP를 통해 인쇄 드라이버 패키지를 다운로드할 수 있는지 지정합니다. 로컬에 아직 설치되지 않은 드라이버의 다운로드만 막으며 HTTP를 통한 인쇄는 막지 않습니다. 사용하면 인쇄 드라이버를 HTTP를 통해 다운로드할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    EventViewerLinksOff = @("이벤트 뷰어의 Events.asp 링크 사용 안 함 (정책)", "Microsoft 그룹 정책 '이벤트 뷰어 Events.asp 링크 끄기'(MicrosoftEventVwrDisableLinks = 1)를 PC 전체에 설정합니다. Microsoft ICM.admx 설명: 이벤트 뷰어는 보통 HTTP(S) URL을 하이퍼링크로 바꾸고 Microsoft 구성 요소가 만든 이벤트에 '추가 정보' 링크를 추가하며, 이 링크는 이벤트 정보를 Microsoft에 보냅니다. 이 정책을 사용하면 이벤트 설명의 하이퍼링크가 활성화되지 않고 '추가 정보' 텍스트가 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    StartRecentlyAddedOff = @("시작에 '최근에 추가한 앱' 목록 표시 안 함 (정책)", "Microsoft 그룹 정책 '시작 메뉴에서 최근에 추가한 앱 목록 제거'(HideRecentlyAddedApps = 1)를 PC 전체에 설정합니다. Microsoft StartMenu.admx 설명: 이 정책을 사용하면 시작 메뉴에 최근에 설치한 앱의 '최근에 추가한 앱' 목록이 표시되지 않으며, 설정의 해당 옵션도 사용할 수 없게 됩니다. UNDO로 원래 값을 되돌립니다.")
    StartMostUsedOff = @("시작에 '가장 많이 사용하는 앱' 목록 표시 안 함 (정책)", "Microsoft 그룹 정책 '시작 메뉴의 가장 많이 사용하는 앱 목록 표시 또는 숨기기'를 '숨기기'(ShowOrHideMostUsedApps = 2)로 PC 전체에 설정합니다. Microsoft StartMenu.admx 설명: '숨기기'는 사용자 설정과 관계없이 시작의 '가장 많이 사용하는 앱' 목록을 강제로 숨기며, 사용자는 설정 앱에서 다시 표시할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    NewAppAlertOff = @("새 앱 설치 알림 표시 안 함 (정책)", "Microsoft 그룹 정책 '새 응용 프로그램 설치됨 알림 표시 안 함'(NoNewAppAlert = 1)을 PC 전체에 설정합니다. Microsoft WindowsExplorer.admx 설명: 이 정책은 파일 형식(예: *.txt)이나 프로토콜(예: http:)에 대한 새 앱 연결 알림을 제거하며, 사용하면 새로 설치한 앱이 호출된 파일 형식이나 프로토콜을 처리할 수 있어도 알림이 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    RecentDocsHistoryOff = @("최근 문서 기록 유지 안 함 (정책)", "Microsoft 그룹 정책 '최근에 연 문서 기록 유지 안 함'(NoRecentDocsHistory = 1)을 PC 전체에 설정합니다. Microsoft StartMenu.admx 설명: Windows와 Windows 프로그램은 연 문서의 바로 가기를 만들지 않고, 기존 바로 가기는 유지하지만 표시하지 않으며, '최근 항목' 메뉴가 비워지고, Windows 프로그램은 [파일] 메뉴 아래쪽에 바로 가기를 표시하지 않으며, 시작과 작업 표시줄의 점프 목록에 최근 또는 자주 사용한 파일, 폴더, 사이트가 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    CrossDeviceOff = @("장치 간 환경 사용 안 함 (정책)", "Microsoft 그룹 정책 '이 장치에서 환경 계속'을 '사용 안 함'(EnableCdp = 0)으로 PC 전체에 설정합니다. Microsoft GroupPolicy.admx 설명: 이 정책을 사용하지 않으면 Windows 장치를 다른 장치가 검색할 수 없고 장치 간 환경에 참여할 수 없으며, 이 정책의 변경 내용은 다시 시작한 후에 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    LogonClearBackground = @("로그온 배경 선명하게 표시 (정책)", "Microsoft 그룹 정책 '선명한 로그온 배경 표시'(DisableAcrylicBackgroundOnLogon = 1)를 PC 전체에 설정합니다. Microsoft Logon.admx 설명: 이 정책은 로그온 배경 이미지의 젖빛 유리(아크릴) 흐림 효과를 끄며, 이미지는 흐림 없이 표시됩니다. UNDO로 원래 값을 되돌립니다.")
    InventoryCollectorOff = @("인벤토리 수집기 사용 안 함 (정책)", "Microsoft 그룹 정책 '인벤토리 수집기 끄기'(DisableInventory = 1)를 PC 전체에 설정합니다. Microsoft AppCompat.admx 설명: 인벤토리 수집기는 시스템의 앱, 파일, 장치, 드라이버 목록을 만들어 호환성 문제 진단을 위해 Microsoft로 보냅니다. 이 정책을 사용하면 수집기가 꺼지고 데이터가 전송되지 않으며 프로그램 호환성 관리자를 통한 설치 데이터 수집도 사용 안 함이 됩니다. 사용자 환경 개선 프로그램이 이미 꺼져 있으면 이 정책은 효과가 없습니다. UNDO로 원래 값을 되돌립니다.")
    ProgramCompatAssistantOff = @("프로그램 호환성 관리자 사용 안 함 (정책)", "Microsoft 그룹 정책 '프로그램 호환성 관리자 끄기'(DisablePCA = 1)를 PC 전체에 설정합니다. Microsoft AppCompat.admx 설명: PCA는 실행하는 앱을 모니터링하고 호환성 문제 가능성을 감지하면 권장 해결 방법을 제시합니다. 이 정책을 사용하면 PCA가 꺼지고 알려진 호환성 문제에 대한 해결 방법을 더 이상 받지 않습니다. Microsoft는 더 나은 성능이 필요하고 앱의 호환성 문제를 이미 알고 있는 관리자에게 유용할 수 있다고 설명합니다. UNDO로 원래 값을 되돌립니다.")
    SettingSyncOff = @("설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '동기화 안 함'을 '사용'(DisableSettingSync = 2)으로 PC 전체에 설정하고, '사용자가 동기화를 켤 수 있도록 허용' 옵션은 선택 해제(DisableSettingSyncUserOverride = 1)합니다. Microsoft SettingSync.admx 설명: 이 PC와의 동기화를 막으며, '설정 동기화'가 꺼지고 비활성화되고 어떤 설정 그룹도 PC에서 동기화되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    OneSettingsOff = @("OneSettings 다운로드 사용 안 함 (정책)", "Microsoft 그룹 정책 'OneSettings 다운로드 사용 안 함'(DisableOneSettingsDownloads = 1)을 PC 전체에 설정합니다. Microsoft DataCollection.admx 설명: 이 정책을 사용하면 Windows는 OneSettings 서비스에 연결하지 않으며, 사용 안 함 또는 구성되지 않음이면 Windows는 구성 설정을 다운로드하기 위해 주기적으로 OneSettings 서비스에 연결합니다. UNDO로 원래 값을 되돌립니다.")
    WerLoggingOff = @("Windows 오류 보고 이벤트 로그 기록 안 함 (정책)", "Microsoft 그룹 정책 '로깅 사용 안 함'(LoggingDisabled = 1)을 PC 전체에 설정합니다. Microsoft ErrorReporting.admx 설명: 이 정책을 사용하면 Windows 오류 보고 이벤트가 시스템 이벤트 로그에 기록되지 않으며, 사용 안 함 또는 구성되지 않음이면 Windows 오류 보고 이벤트와 오류가 다른 Windows 프로그램처럼 시스템 이벤트 로그에 기록됩니다. 참고: WER 충돌 기록이 이벤트 뷰어에 더 이상 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    PcLocationOff = @("위치 끄기 (정책)", "Microsoft 그룹 정책 '위치 끄기'(DisableLocation = 1)를 PC 전체에 설정합니다. Microsoft Sensors.admx 설명: 이 정책을 사용하면 위치 기능이 꺼지고 이 컴퓨터의 모든 프로그램이 위치 정보를 사용할 수 없으며, 사용 안 함 또는 구성되지 않음이면 어떤 프로그램도 위치 정보 사용이 차단되지 않습니다. 참고: 위치를 사용하는 앱(지도, 현재 위치 날씨, 내 장치 찾기)은 위치를 더 이상 받지 못합니다. UNDO로 원래 값을 되돌립니다.")
    HelpFeedbackOff = @("도움말 피드백 프로그램 사용 안 함 (정책)", "Microsoft 그룹 정책 두 개를 사용자에게 설정합니다: '도움말 향상 프로그램 끄기'(NoImplicitFeedback = 1)와 '도움말 등급 끄기'(NoExplicitFeedback = 1). Microsoft HelpAndSupport.admx 설명: 도움말 향상 프로그램은 Microsoft가 Windows 도움말을 개선할 수 있도록 고객이 도움말을 사용하는 방식에 대한 정보를 수집하며, 정책을 사용하면 사용자가 참여할 수 없습니다. 등급을 끄면 도움말 콘텐츠에 등급 컨트롤이 추가되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    BalloonAdsOff = @("기능 광고 풍선 표시 안 함 (정책)", "Microsoft 그룹 정책 '기능 광고 풍선 알림 끄기'(NoBalloonFeatureAdvertisements = 1)를 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책을 사용하면 기능 광고로 표시된 일부 알림 풍선이 표시되지 않으며, 사용 안 함 또는 구성되지 않음이면 기능 광고 풍선이 표시됩니다. UNDO로 원래 값을 되돌립니다.")
    NewHardwareBalloonsOff = @("'새 하드웨어 발견' 풍선 표시 안 함 (정책)", "Microsoft 그룹 정책 '장치 설치 중 새 하드웨어 발견 풍선 끄기'(DisableBalloonTips = 1)를 PC 전체에 설정합니다. Microsoft DeviceSetup.admx 설명: 이 정책을 사용하면 장치를 설치하는 동안 이 풍선이 표시되지 않으며, 사용 안 함 또는 구성되지 않음이면 장치 드라이버가 억제하지 않는 한 설치 중에 표시됩니다. 장치는 이전처럼 설치됩니다. UNDO로 원래 값을 되돌립니다.")
    TelemetryNoticeOff = @("원격 분석 변경 알림 표시 안 함 (정책)", "Microsoft 그룹 정책 '원격 분석 옵트인 변경 알림 구성'을 '원격 분석 변경 알림 사용 안 함'(DisableTelemetryOptInChangeNotification = 1)으로 PC 전체에 설정합니다. Microsoft DataCollection.admx 설명: 이 정책은 첫 로그온 시나 설정이 변경될 때 원격 분석 수준 알림을 표시할지 제어합니다. 사용 안 함이면 알림이 더 이상 표시되지 않고, 사용 또는 구성되지 않음이면 첫 로그온 시와 설정 변경 시 표시됩니다. 알림만 바뀌고 원격 분석 수준은 바뀌지 않습니다. UNDO로 원래 값을 되돌립니다.")
    AppDiagnosticInfoOff = @("앱이 다른 앱의 진단 정보를 읽지 못함 (정책)", "Microsoft 그룹 정책 'Windows 앱이 다른 앱에 대한 진단 정보에 액세스하도록 허용'을 '강제 거부'(LetAppsGetDiagnosticInfo = 2)로 PC 전체에 설정합니다. Microsoft AppPrivacy.admx 설명: 이 정책은 Windows 앱이 사용자 이름을 포함한 다른 Windows 앱의 진단 정보를 가져올 수 있는지 지정합니다. 강제 거부이면 가져올 수 없고 사용자가 설정 > 개인 정보에서 바꿀 수 없으며, 사용 안 함 또는 구성되지 않음이면 사용자가 설정 > 개인 정보에서 결정합니다. 이미 열린 앱은 앱이나 PC를 다시 시작하면 변경이 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    AppNotificationAccessOff = @("앱이 알림에 액세스하지 못함 (정책)", "Microsoft 그룹 정책 'Windows 앱이 알림에 액세스하도록 허용'을 '강제 거부'(LetAppsAccessNotifications = 2)로 PC 전체에 설정합니다. Microsoft AppPrivacy.admx 설명: 이 정책은 Windows 앱이 알림에 액세스할 수 있는지 지정합니다. 강제 거부이면 액세스할 수 없고 사용자가 설정 > 개인 정보에서 바꿀 수 없으며, 사용 안 함 또는 구성되지 않음이면 사용자가 설정 > 개인 정보에서 결정합니다. 이미 열린 앱은 앱이나 PC를 다시 시작하면 변경이 적용됩니다. 알림을 읽는 앱은 이 액세스를 잃습니다. UNDO로 원래 값을 되돌립니다.")
    CopilotPolicyOff = @("Windows Copilot 사용 안 함 (정책)", "Microsoft 그룹 정책 'Windows Copilot 끄기'(TurnOffWindowsCopilot = 1)를 사용자에게 설정합니다. Microsoft WindowsCopilot.admx 설명: 이 정책을 사용하면 사용자가 Copilot을 사용할 수 없고 Copilot 아이콘도 작업 표시줄에 나타나지 않으며, 사용 안 함 또는 구성되지 않음이면 사용 가능할 때 Copilot을 사용할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    AppUnpairedDevicesOff = @("앱이 페어링되지 않은 장치와 통신하지 못함 (정책)", "Microsoft 그룹 정책 'Windows 앱이 페어링되지 않은 장치와 통신하도록 허용'을 '강제 거부'(LetAppsSyncWithDevices = 2)로 PC 전체에 설정합니다. Microsoft AppPrivacy.admx 설명: 이 정책은 Windows 앱이 페어링되지 않은 무선 장치와 통신할 수 있는지 지정합니다. 강제 거부이면 통신할 수 없고 사용자가 바꿀 수 없으며, 사용 안 함 또는 구성되지 않음이면 사용자가 설정 > 개인 정보에서 결정합니다. 이미 열린 앱은 앱이나 PC를 다시 시작하면 변경이 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    MtpAutoplayOff = @("휴대폰과 카메라 자동 실행 안 함 (정책)", "Microsoft 그룹 정책 '볼륨이 아닌 장치에 대해 자동 실행 허용 안 함'(NoAutoplayfornonVolume = 1)을 PC 전체에 설정합니다. Microsoft AutoPlay.admx 설명: 이 정책을 사용하면 카메라나 휴대폰 같은 MTP 장치에서 자동 실행이 허용되지 않으며, 사용 안 함 또는 구성되지 않음이면 볼륨이 아닌 장치에서 자동 실행이 사용됩니다. UNDO로 원래 값을 되돌립니다.")
    StorePinOff = @("작업 표시줄에 Store 고정 안 함 (정책)", "Microsoft 그룹 정책 '작업 표시줄에 Store 앱 고정 허용 안 함'(NoPinningStoreToTaskbar = 1)을 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책을 사용하면 사용자가 Store 앱을 작업 표시줄에 고정할 수 없고, 이미 고정되어 있으면 다음 로그인 때 작업 표시줄에서 제거되며, 사용 안 함 또는 구성되지 않음이면 고정할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    AllBalloonsOff = @("풍선 알림 없음 (정책)", "Microsoft 그룹 정책 '모든 풍선 알림 끄기'(TaskbarNoNotification = 1)를 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책을 사용하면 사용자에게 알림 풍선이 표시되지 않으며, 사용 안 함 또는 구성되지 않음이면 알림 풍선이 사용자에게 표시됩니다. UNDO로 원래 값을 되돌립니다.")
    SpiAnimationsOff = @("창 및 컨트롤 애니메이션 없음 (정책)", "Microsoft 그룹 정책 '일반 컨트롤 및 창 애니메이션 끄기'(TurnOffSPIAnimations = 1)를 사용자에게 설정합니다. Microsoft Explorer.admx 설명: 이 정책은 컴퓨터 사용자가 직접 사용할 수 있는 설정과 비슷하며, 애니메이션을 끄면 일부 시각 장애가 있는 사용자의 사용 편의성이 높아지고 일부 시나리오에서 성능과 배터리 수명도 향상될 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    BgMotionAppsOff = @("백그라운드 앱이 사용자 움직임을 읽지 못함 (정책)", "Microsoft 그룹 정책 '백그라운드에서 실행 중인 Windows 앱이 사용자 움직임에 액세스하도록 허용'을 PC 전체에 '강제 거부'(LetAppsAccessBackgroundSpatialPerception = 2)로 설정합니다. Microsoft AppPrivacy.admx 설명: 이 정책은 Windows 앱이 백그라운드에서 실행되는 동안 사용자의 머리와 손 움직임, 모션 컨트롤러 및 기타 추적 가능한 개체에 액세스할 수 있는지 여부를 지정합니다. UNDO로 원래 값을 되돌립니다.")
    MeteredSyncOff = @("데이터 통신 연결에서 설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '데이터 통신 연결에서 동기화 안 함'(DisableSyncOnPaidNetwork = 1)을 PC 전체에 설정합니다. Microsoft SettingSync.admx 설명: 데이터 통신 인터넷 연결에서는 이 PC와의 동기화를 막으며, PC 설정의 '설정 동기화' 페이지에서 '데이터 통신 연결에서 설정 동기화'를 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    PasswordSyncOff = @("암호 동기화 안 함 (정책)", "Microsoft 그룹 정책 '암호 동기화 안 함'을 PC 전체에 사용(DisableCredentialsSettingSync = 2)으로 설정하고, '사용자가 암호 동기화를 켤 수 있도록 허용' 옵션은 선택하지 않습니다(DisableCredentialsSettingSyncUserOverride = 1). Microsoft SettingSync.admx 설명: '암호' 그룹이 이 PC와 동기화되지 않도록 하며, PC 설정의 '설정 동기화' 페이지에서 '암호' 그룹을 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    WinSettingsSyncOff = @("기타 Windows 설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '기타 Windows 설정 동기화 안 함'을 PC 전체에 사용(DisableWindowsSettingSync = 2)으로 설정하고, '사용자가 기타 Windows 설정 동기화를 켤 수 있도록 허용' 옵션은 선택하지 않습니다(DisableWindowsSettingSyncUserOverride = 1). Microsoft SettingSync.admx 설명: '기타 Windows 설정' 그룹이 이 PC와 동기화되지 않도록 하며, PC 설정의 '설정 동기화' 페이지에서 '기타 Windows 설정'을 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    AppSettingsSyncOff = @("앱 설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '앱 설정 동기화 안 함'을 PC 전체에 사용(DisableApplicationSettingSync = 2)으로 설정하고, '사용자가 앱 설정 동기화를 켤 수 있도록 허용' 옵션은 선택하지 않습니다(DisableApplicationSettingSyncUserOverride = 1). Microsoft SettingSync.admx 설명: '앱 설정' 그룹이 이 PC와 동기화되지 않도록 하며, PC 설정의 '설정 동기화' 페이지에서 '앱 설정'을 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    ThemeSyncOff = @("바탕 화면 개인 설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '바탕 화면 개인 설정 동기화 안 함'을 PC 전체에 사용(DisableDesktopThemeSettingSync = 2)으로 설정하고, '사용자가 바탕 화면 개인 설정 동기화를 켤 수 있도록 허용' 옵션은 선택하지 않습니다(DisableDesktopThemeSettingSyncUserOverride = 1). Microsoft SettingSync.admx 설명: '바탕 화면 개인 설정' 그룹이 이 PC와 동기화되지 않도록 하며, PC 설정의 '설정 동기화' 페이지에서 '바탕 화면 개인 설정'을 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    PersonalizeSyncOff = @("개인 설정 동기화 안 함 (정책)", "Microsoft 그룹 정책 '개인 설정 동기화 안 함'을 PC 전체에 사용(DisablePersonalizationSettingSync = 2)으로 설정하고, '사용자가 개인 설정 동기화를 켤 수 있도록 허용' 옵션은 선택하지 않습니다(DisablePersonalizationSettingSyncUserOverride = 1). Microsoft SettingSync.admx 설명: '개인 설정' 그룹이 이 PC와 동기화되지 않도록 하며, PC 설정의 '설정 동기화' 페이지에서 '개인 설정'을 끄고 사용할 수 없게 합니다. UNDO로 원래 값을 되돌립니다.")
    RestartNotifOff = @("업데이트 자동 다시 시작 알림 없음 (정책)", "Microsoft 그룹 정책 '업데이트 설치에 대한 자동 다시 시작 알림 끄기'(SetAutoRestartNotificationDisable = 1)를 PC 전체에 설정합니다. Microsoft WindowsUpdate.admx 설명: 이 정책은 사용자가 업데이트 설치에 대한 자동 다시 시작 알림(미리 알림 및 경고 알림 포함)을 받을지 여부를 제어하며, 사용하면 모든 자동 다시 시작 알림이 비활성화됩니다. UNDO로 원래 값을 되돌립니다.")
    AppUsageTrackOff = @("앱 사용 추적 안 함 (정책)", "Microsoft 그룹 정책 '앱 사용 추적 끄기'(DisableMFUTracking = 1)를 사용자에게 설정합니다. Microsoft EdgeUI.admx 설명: 이 정책은 Windows가 가장 자주 사용하고 검색하는 앱을 계속 추적하지 않도록 합니다. 사용하면 검색 결과, 검색 및 공유 창, 선택기의 앱 드롭다운 목록에서 앱이 사전순으로 정렬됩니다. 사용 안 함 또는 구성되지 않음이면 Windows가 가장 자주 사용하는 앱을 추적하고 해당 앱이 맨 위에 표시됩니다. UNDO로 원래 값을 되돌립니다.")
    NotifCenterOff = @("작업 표시줄의 알림 센터 없음 (정책)", "Microsoft 그룹 정책 '알림 및 알림 센터 제거'(DisableNotificationCenter = 1)를 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책은 작업 표시줄의 알림 영역에서 알림 센터와 알림을 제거합니다. 사용하면 알림 영역에 알림 센터와 알림이 표시되지 않으며, 사용자는 알림이 나타날 때 읽을 수 있지만 놓친 알림은 검토할 수 없습니다. 사용 안 함 또는 구성되지 않음이면 알림과 보안 및 유지 관리가 작업 표시줄에 표시됩니다. 이 정책을 적용하려면 다시 시작해야 합니다. UNDO로 원래 값을 되돌립니다.")
    DiagViewerOff = @("진단 데이터 뷰어 없음 (정책)", "Microsoft 그룹 정책 '진단 데이터 뷰어 사용 안 함'(DisableDiagnosticDataViewer = 1)을 PC 전체에 설정합니다. Microsoft DataCollection.admx 설명: 이 정책은 사용자가 '진단 및 피드백' 설정 페이지에서 진단 데이터 뷰어를 사용하도록 설정하고 시작할 수 있는지를 제어합니다. 사용하면 설정 페이지에서 진단 데이터 뷰어가 사용되지 않으며, 뷰어가 Microsoft가 장치에서 수집한 진단 데이터를 표시하지 못하게 됩니다. 사용 안 함 또는 구성되지 않음이면 설정 페이지에서 진단 데이터 뷰어가 사용됩니다. UNDO로 원래 값을 되돌립니다.")
    DwmAnimOff = @("창 애니메이션 없음 (DWM 정책)", "Microsoft 그룹 정책 '창 애니메이션 허용 안 함'(DisallowAnimations = 1)을 사용자에게 설정합니다. Microsoft DWM.admx 설명: 이 정책은 창을 복원, 최소화, 최대화할 때와 같은 창 애니메이션의 모양을 제어합니다. 사용하면 창 애니메이션이 꺼집니다. 사용 안 함 또는 구성되지 않음이면 창 애니메이션이 켜집니다. 이 정책 변경을 적용하려면 로그오프해야 합니다. UNDO로 원래 값을 되돌립니다.")
    LockAppNotifOff = @("잠금 화면에 앱 알림 없음 (정책)", "Microsoft 그룹 정책 '잠금 화면에서 앱 알림 끄기'(DisableLockScreenAppNotifications = 1)를 PC 전체에 설정합니다. Microsoft Logon.admx 설명: 이 정책을 사용하면 잠금 화면에 앱 알림이 표시되지 않도록 할 수 있습니다. 사용하면 잠금 화면에 앱 알림이 표시되지 않습니다. 사용 안 함 또는 구성되지 않음이면 사용자가 잠금 화면에 알림을 표시할 앱을 선택할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    CloudContentOff = @("클라우드 최적화 콘텐츠 없음 (정책)", "Microsoft 그룹 정책 '클라우드 최적화 콘텐츠 끄기'(DisableCloudOptimizedContent = 1)를 PC 전체에 설정합니다. Microsoft CloudContent.admx 설명: 이 정책을 사용하면 모든 Windows 환경에서 클라우드 최적화 콘텐츠를 끌 수 있습니다. 사용하면 클라우드 최적화 콘텐츠 클라이언트 구성 요소를 사용하는 Windows 환경이 대신 기본 대체 콘텐츠를 표시합니다. 사용 안 함 또는 구성되지 않음이면 Windows 환경이 클라우드 최적화 콘텐츠를 사용할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    AcctStateContentOff = @("클라우드 소비자 계정 상태 콘텐츠 없음 (정책)", "Microsoft 그룹 정책 '클라우드 소비자 계정 상태 콘텐츠 끄기'(DisableConsumerAccountStateContent = 1)를 PC 전체에 설정합니다. Microsoft CloudContent.admx 설명: 이 정책을 사용하면 모든 Windows 환경에서 클라우드 소비자 계정 상태 콘텐츠를 끌 수 있습니다. 사용하면 클라우드 소비자 계정 상태 콘텐츠 클라이언트 구성 요소를 사용하는 Windows 환경이 기본 대체 콘텐츠를 표시합니다. 사용 안 함 또는 구성되지 않음이면 Windows 환경이 클라우드 소비자 계정 상태 콘텐츠를 사용할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    FirstLogonAnimOff = @("첫 로그인 애니메이션 없음 (정책)", "Microsoft 그룹 정책 '첫 로그인 애니메이션 표시'를 PC 전체에 사용 안 함(EnableFirstLogonAnimation = 0)으로 설정합니다. Microsoft Logon.admx 설명: 이 정책은 초기 설정을 완료한 첫 번째 사용자와 나중에 추가된 사용자가 컴퓨터에 처음 로그인할 때 첫 로그인 애니메이션을 볼지 여부와, Microsoft 계정 사용자에게 첫 로그인 중 서비스 옵트인 프롬프트를 제공할지 여부를 제어합니다. 사용 안 함으로 설정하면 사용자에게 애니메이션이 표시되지 않고 Microsoft 계정 사용자에게 서비스 옵트인 프롬프트가 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    MsgCloudSyncOff = @("메시지 클라우드 동기화 안 함 (정책)", "Microsoft 그룹 정책 '메시지 서비스 클라우드 동기화 허용'을 PC 전체에 사용 안 함(AllowMessageSync = 0)으로 설정합니다. Microsoft Messaging.admx 설명: 이 정책은 휴대폰 문자 메시지를 Microsoft 클라우드 서비스에 백업하고 복원할 수 있게 합니다. UNDO로 원래 값을 되돌립니다.")
    PrivacyOobeOff = @("로그온 시 개인 정보 설정 화면 없음 (정책)", "Microsoft 그룹 정책 '사용자 로그온 시 개인 정보 설정 환경 시작 안 함'(DisablePrivacyExperience = 1)을 PC 전체에 설정합니다. Microsoft OOBE.admx 설명: 새 사용자 계정으로 처음 로그온하거나 일부 시나리오에서 업그레이드 후에, 계정의 개인 정보 설정을 선택하라는 화면이 표시될 수 있습니다. 이 정책을 사용하면 새로 만든 사용자 계정이나 업그레이드 후 개인 정보 설정 선택을 요청받는 계정에서 개인 정보 환경이 시작되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    StandbyNetBattOff = @("배터리 사용 시 대기 중 네트워크 보장 안 함 (정책)", "Microsoft 그룹 정책 '연결된 대기 중 네트워크 연결 허용(배터리 사용)'을 PC 전체에 사용 안 함(DCSettingIndex = 0)으로 설정합니다. Microsoft Power.admx 설명: 이 정책은 최신 대기 모드를 지원하는 시스템에서 대기 중 네트워크 연결 상태를 제어합니다. 사용 안 함으로 설정하면 대기 중 네트워크 연결이 보장되지 않습니다. 이 연결 제한은 현재 WLAN 네트워크에만 적용되며 변경될 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    StandbyNetACOff = @("전원 연결 시 대기 중 네트워크 보장 안 함 (정책)", "Microsoft 그룹 정책 '연결된 대기 중 네트워크 연결 허용(전원 연결됨)'을 PC 전체에 사용 안 함(ACSettingIndex = 0)으로 설정합니다. Microsoft Power.admx 설명: 이 정책은 최신 대기 모드를 지원하는 시스템에서 대기 중 네트워크 연결 상태를 제어합니다. 사용 안 함으로 설정하면 대기 중 네트워크 연결이 보장되지 않습니다. 이 연결 제한은 현재 WLAN 네트워크에만 적용되며 변경될 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    MapsSettingsTrafficOff = @("오프라인 지도 설정 페이지의 요청하지 않은 네트워크 트래픽 없음 (정책)", "Microsoft 그룹 정책 '오프라인 지도 설정 페이지에서 요청하지 않은 네트워크 트래픽 끄기'(AllowUntriggeredNetworkTrafficOnSettingsPage = 0)를 PC 전체에 설정합니다. Microsoft WinMaps.admx 설명: 이 정책을 사용하면 설정 > 시스템 > 오프라인 지도의 오프라인 지도 페이지에서 요청하지 않은 네트워크 트래픽을 켜거나 끌 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    SigninAccountDetailsOff = @("로그인 화면에 계정 세부 정보 표시 안 함 (정책)", "Microsoft 그룹 정책 '로그인 시 사용자가 계정 세부 정보를 표시하지 못하도록 차단'(BlockUserFromShowingAccountDetailsOnSignin = 1)을 PC 전체에 설정합니다. Microsoft Logon.admx 설명: 이 정책은 사용자가 로그인 화면에 계정 세부 정보(전자 메일 주소 또는 사용자 이름)를 표시하지 못하게 합니다. 사용하면 사용자가 로그인 화면에 계정 세부 정보를 표시하도록 선택할 수 없습니다. 사용 안 함 또는 구성되지 않음이면 사용자가 표시를 선택할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    ExplorerMenuBarOn = @("파일 탐색기에 메뉴 모음 항상 표시 (정책)", "Microsoft 그룹 정책 '파일 탐색기에 메뉴 모음 표시'(AlwaysShowClassicMenu = 1)를 사용자에게 설정합니다. Microsoft Explorer.admx 설명: 이 정책은 파일 탐색기에서 메뉴 모음을 항상 표시하도록 구성합니다. 기본적으로 파일 탐색기에는 메뉴 모음이 표시되지 않습니다. 사용하면 파일 탐색기에 메뉴 모음이 표시됩니다. 사용 안 함 또는 구성되지 않음이면 메뉴 모음이 표시되지 않습니다. 메뉴 모음이 표시되지 않을 때는 ALT 키를 눌러 액세스할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    FastUserSwitchHide = @("사용자 전환 진입점 숨기기 (정책)", "Microsoft 그룹 정책 '빠른 사용자 전환 진입점 숨기기'(HideFastUserSwitching = 1)를 PC 전체에 설정합니다. Microsoft Logon.admx 설명: 이 정책을 사용하면 로그온 UI, 시작 메뉴, 작업 관리자에서 '사용자 전환' 인터페이스를 숨길 수 있습니다. 사용하면 이 정책이 적용된 컴퓨터에 로그온하려는 사용자 또는 로그온한 사용자에게 '사용자 전환' 인터페이스가 숨겨집니다. 사용 안 함 또는 구성되지 않음이면 세 위치 모두에서 '사용자 전환' 인터페이스를 사용할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    BalloonNotificationsOn = @("토스트 대신 기존 풍선 알림 (정책)", "Microsoft 그룹 정책 '풍선 알림을 토스트로 표시하지 않음'(EnableLegacyBalloonNotifications = 1)을 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책은 풍선을 토스트 알림으로 변환하는 기능을 끕니다. 사용하면 시스템 및 앱 알림이 토스트 알림 대신 풍선으로 표시됩니다. 풍선 알림을 사용하는 특정 앱이나 시스템 구성 요소에 토스트 알림과의 호환성 문제가 있으면 사용하십시오. 사용 안 함 또는 구성되지 않음이면 모든 알림이 토스트 알림으로 표시됩니다. 정책이 적용되려면 다시 시작해야 합니다. UNDO로 원래 값을 되돌립니다.")
    TrayIconPromotionOff = @("새 알림 아이콘 자동 승격 안 함 (정책)", "Microsoft 그룹 정책 '작업 표시줄에 알림 아이콘 자동 승격 끄기'(NoSystraySystemPromotion = 1)를 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책 설정을 사용하면 작업 표시줄로의 알림 아이콘 자동 승격을 끌 수 있습니다. 사용하면 새로 추가된 알림 아이콘이 작업 표시줄로 일시적으로 승격되지 않습니다. 사용자는 여전히 알림 제어판에서 아이콘 표시 또는 숨기기를 구성할 수 있습니다. 사용 안 함 또는 구성되지 않음이면 새로 추가된 알림 아이콘이 작업 표시줄로 일시적으로 승격됩니다. UNDO로 원래 값을 되돌립니다.")
    AeroShakeOff = @("Aero Shake 창 최소화 끄기 (정책)", "Microsoft 그룹 정책 'Aero Shake 창 최소화 마우스 제스처 끄기'(NoWindowMinimizingShortcuts = 1)를 사용자에게 설정합니다. Microsoft Desktop.admx 설명: 이 정책은 활성 창을 마우스로 앞뒤로 흔들 때 창이 최소화되거나 복원되지 않도록 합니다. 사용하면 활성 창을 마우스로 앞뒤로 흔들어도 응용 프로그램 창이 최소화되거나 복원되지 않습니다. 사용 안 함 또는 구성되지 않음이면 이 창 최소화 및 복원 제스처가 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    ControlPanelIconView = @("항상 모든 제어판 항목 열기 (정책)", "Microsoft 그룹 정책 '제어판을 열 때 항상 모든 제어판 항목 열기'(ForceClassicControlPanel = 1)를 사용자에게 설정합니다. Microsoft ControlPanel.admx 설명: 이 정책은 제어판의 기본 보기(범주 또는 아이콘)를 제어합니다. 사용하면 제어판이 아이콘 보기로 열립니다. 사용 안 함이면 범주 보기로 열립니다. 구성되지 않음이면 마지막 제어판 세션에서 사용한 보기로 열립니다. 참고: 아이콘 크기는 사용자가 이전 세션에서 설정했는지에 따라 달라집니다. UNDO로 원래 값을 되돌립니다.")
    AutocorrectOff = @("맞춤법 오류 자동 수정 끄기 (정책)", "Microsoft 그룹 정책 '맞춤법 오류 자동 수정 끄기'(TurnOffAutocorrectMisspelledWords = 1)를 사용자에게 설정합니다. Microsoft Globalization.admx 설명: 이 정책은 입력한 텍스트의 오류를 자동으로 수정할지 여부를 제어하는 맞춤법 오류 자동 수정 옵션을 끕니다. 사용하면 옵션이 맞춤법 오류를 자동 수정하지 않도록 잠깁니다. 사용 안 함 또는 구성되지 않음이면 사용자가 설정을 자유롭게 변경할 수 있습니다. 사용자나 앱이 프로그래밍 방식으로 설정을 변경하는 것은 막지 않으며, 사용 가능 여부와 기능은 지원되는 언어가 사용하도록 설정되어 있는지에 따라 다릅니다. UNDO로 원래 값을 되돌립니다.")
    TextPredictionsOff = @("입력할 때 텍스트 예측 제공 끄기 (정책)", "Microsoft 그룹 정책 '입력할 때 텍스트 예측 제공 끄기'(TurnOffOfferTextPredictions = 1)를 사용자에게 설정합니다. Microsoft Globalization.admx 설명: 이 정책은 화상 키보드에서 사용자에게 텍스트 예측 제안을 표시할지 여부를 제어하는 '입력할 때 텍스트 예측 제공' 옵션을 끕니다. 사용하면 옵션이 텍스트 예측을 제공하지 않도록 잠깁니다. 사용 안 함 또는 구성되지 않음이면 사용자가 설정을 자유롭게 변경할 수 있습니다. 사용자나 앱이 프로그래밍 방식으로 설정을 변경하는 것은 막지 않으며, 사용 가능 여부와 기능은 지원되는 언어가 사용하도록 설정되어 있는지에 따라 다릅니다. UNDO로 원래 값을 되돌립니다.")
    HighlightMisspelledOff = @("맞춤법 오류 강조 표시 끄기 (정책)", "Microsoft 그룹 정책 '맞춤법 오류 강조 표시 끄기'(TurnOffHighlightMisspelledWords = 1)를 사용자에게 설정합니다. Microsoft Globalization.admx 설명: 이 정책은 입력한 텍스트의 맞춤법 오류를 강조 표시할지 여부를 제어하는 맞춤법 오류 강조 표시 옵션을 끕니다. 사용하면 옵션이 맞춤법 오류를 강조 표시하지 않도록 잠깁니다. 사용 안 함 또는 구성되지 않음이면 사용자가 설정을 자유롭게 변경할 수 있습니다. 사용자나 앱이 프로그래밍 방식으로 설정을 변경하는 것은 막지 않으며, 사용 가능 여부와 기능은 지원되는 언어가 사용하도록 설정되어 있는지에 따라 다릅니다. UNDO로 원래 값을 되돌립니다.")
    InsertSpaceAfterPredictionOff = @("텍스트 예측 선택 후 공백 삽입 끄기 (정책)", "Microsoft 그룹 정책 '텍스트 예측 선택 후 공백 삽입 끄기'(TurnOffInsertSpace = 1)를 사용자에게 설정합니다. Microsoft Globalization.admx 설명: 이 정책은 화상 키보드에서 사용자가 텍스트 예측 후보를 선택한 후 공백을 삽입할지 여부를 제어하는 옵션을 끕니다. 사용하면 옵션이 선택 후 공백을 삽입하지 않도록 잠깁니다. 사용 안 함 또는 구성되지 않음이면 사용자가 설정을 자유롭게 변경할 수 있습니다. 사용자나 앱이 프로그래밍 방식으로 설정을 변경하는 것은 막지 않으며, 사용 가능 여부와 기능은 지원되는 언어가 사용하도록 설정되어 있는지에 따라 다릅니다. UNDO로 원래 값을 되돌립니다.")
    ContentViewSnippetsOff = @("콘텐츠 보기에서 코드 조각 표시 안 함 (정책)", "Microsoft 그룹 정책 '콘텐츠 보기 모드에서 코드 조각 표시 끄기'(HideContentViewModeSnippets = 1)를 사용자에게 설정합니다. Microsoft WindowsExplorer.admx 설명: 이 정책으로 콘텐츠 보기 모드에서 코드 조각 표시를 끌 수 있습니다. 사용하면 파일 탐색기가 콘텐츠 보기 모드에서 코드 조각을 표시하지 않습니다. 사용 안 함 또는 구성되지 않음이면 파일 탐색기는 기본적으로 콘텐츠 보기 모드에서 코드 조각을 표시합니다. UNDO로 원래 값을 되돌립니다.")
    RemoteJumpListItemsOff = @("점프 목록에 원격 항목 표시 안 함 (정책)", "Microsoft 그룹 정책 '원격 위치의 항목을 점프 목록에 표시하거나 추적하지 않음'(NoRemoteDestinations = 1)을 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 사용하면 시작 메뉴와 작업 표시줄은 사용자가 이 컴퓨터에서 로컬로 연 파일만 추적합니다. 사용자가 네트워크를 통해 원격 컴퓨터에서 연 파일은 점프 목록에서 추적되거나 표시되지 않습니다. Microsoft는 특히 느린 네트워크 연결에서 네트워크 트래픽을 줄이기 위해 이 설정을 사용하라고 설명합니다. 사용자가 점프 목록에 명시적으로 고정한 원격 파일의 표시는 막지 않습니다. UNDO로 원래 값을 되돌립니다.")
    RemoteIndexQueriesOff = @("인덱스 원격 쿼리 차단 (정책)", "Microsoft 그룹 정책 '클라이언트가 인덱스를 원격으로 쿼리하지 못하도록 방지'(PreventRemoteQueries = 1)를 PC 전체에 설정합니다. Microsoft Search.admx 설명: 사용하면 클라이언트가 이 컴퓨터의 인덱스를 원격으로 쿼리할 수 없으므로, 이 컴퓨터에 저장된 네트워크 공유를 탐색할 때 인덱스를 사용해 검색할 수 없습니다. 사용 안 함이면 클라이언트 검색 요청이 이 컴퓨터의 인덱스를 사용합니다. 기본값은 사용 안 함입니다. UNDO로 원래 값을 되돌립니다.")
    LocalSecurityQuestionsOff = @("로컬 계정에 보안 질문 사용 안 함 (정책)", "Microsoft 그룹 정책 '로컬 계정에 보안 질문 사용 방지'(NoLocalPasswordResetQuestions = 1)를 PC 전체에 설정합니다. Microsoft CredUI.admx 설명: 이 정책 설정을 켜면 로컬 사용자가 암호를 재설정하기 위한 보안 질문을 설정하고 사용할 수 없습니다. UNDO로 원래 값을 되돌립니다.")
    DefenderScanLowCpu = @("예약된 검사를 낮은 CPU 우선 순위로 (정책)", "Microsoft 그룹 정책 '예약된 검사에 낮은 CPU 우선 순위 구성'(LowCpuPriority = 1)을 PC 전체에 설정합니다. Microsoft WindowsDefender.admx 설명: 이 정책으로 예약된 검사의 낮은 CPU 우선 순위를 사용하거나 사용하지 않을 수 있습니다. 사용하면 예약된 검사 중에 낮은 CPU 우선 순위가 사용되고, 사용 안 함 또는 구성되지 않음이면 예약된 검사의 CPU 우선 순위가 변경되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    RestartAutoSignOnOff = @("다시 시작 후 자동 로그인 및 잠금 안 함 (정책)", "Microsoft 그룹 정책 '다시 시작 후 마지막 대화형 사용자로 자동 로그인 및 잠금'을 PC 전체에 사용 안 함(DisableAutomaticRestartSignOn = 1)으로 설정합니다. Microsoft WinLogon.admx 설명: 이 정책은 시스템을 다시 시작한 후 또는 종료 및 콜드 부팅 후에 장치가 마지막 대화형 사용자로 자동 로그인하고 잠글지 여부를 제어합니다. 구성하지 않으면 기본적으로 사용됩니다. 사용 안 함으로 설정하면 장치가 자동 로그인을 구성하지 않으며 시스템을 다시 시작한 후 사용자의 잠금 화면 앱이 다시 시작되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    DefenderEnhancedNotifyOff = @("Microsoft Defender 바이러스 백신 고급 알림 없음 (정책)", "Microsoft 그룹 정책 '고급 알림 끄기'(DisableEnhancedNotifications = 1)를 PC 전체에 설정합니다. Microsoft WindowsDefender.admx 설명: 이 정책은 Microsoft Defender 바이러스 백신 고급 알림을 클라이언트에 표시할지 여부를 지정합니다. 사용 안 함 또는 구성되지 않음이면 표시되고, 사용하면 표시되지 않습니다. UNDO로 원래 값을 되돌립니다.")
    DefenderRestorePointOn = @("Defender가 정리 전에 매일 복원 지점 만들기 (정책)", "Microsoft 그룹 정책 '시스템 복원 지점 만들기'를 PC 전체에 사용(DisableRestorePoint = 0)으로 설정합니다. Microsoft WindowsDefender.admx 설명: 이 정책으로 정리 전에 매일 컴퓨터에 시스템 복원 지점을 만들 수 있습니다. 사용하면 시스템 복원 지점이 만들어지고, 사용 안 함 또는 구성되지 않음이면 만들어지지 않습니다. UNDO로 원래 값을 되돌립니다.")
    StartRunAsOtherUserOn = @("시작에 '다른 사용자로 실행' 표시 (정책)", "Microsoft 그룹 정책 '시작에 다른 사용자로 실행 명령 표시'(ShowRunAsDifferentUserInStart = 1)를 사용자에게 설정합니다. Microsoft StartMenu.admx 설명: 이 정책은 시작 앱 바에서 '다른 사용자로 실행' 명령을 표시하거나 숨깁니다. 사용하면 이 기능을 지원하는 앱에 대해 사용자가 시작에서 '다른 사용자로 실행' 명령을 사용할 수 있습니다. 사용 안 함 또는 구성되지 않음이면 어떤 앱에서도 시작에서 이 명령을 사용할 수 없습니다. 이 정책은 작업 표시줄의 앱 점프 목록에서 Shift + 마우스 오른쪽 클릭 같은 다른 방법을 막지 않습니다. UNDO로 원래 값을 되돌립니다.")
    MeetNowIconOff = @("알림 영역에 '지금 모임' 아이콘 없음 (정책)", "Microsoft 그룹 정책 '지금 모임 아이콘 제거'(HideSCAMeetNow = 1)를 사용자에게 설정합니다. Microsoft Taskbar.admx 설명: 이 정책을 사용하면 시스템 제어 영역에서 '지금 모임' 아이콘을 제거할 수 있습니다. 사용하면 '지금 모임' 아이콘이 시스템 알림 영역에 표시되지 않습니다. 사용 안 함 또는 구성되지 않음이면 '지금 모임' 아이콘이 시스템 알림 영역에 표시됩니다. UNDO로 원래 값을 되돌립니다.")
    HibernateMenuOn = @("전원 옵션 메뉴에 최대 절전 표시 (정책)", "Microsoft 그룹 정책 '전원 옵션 메뉴에 최대 절전 표시'(ShowHibernateOption = 1)를 PC 전체에 설정합니다. Microsoft WindowsExplorer.admx 설명: 이 정책은 전원 옵션 메뉴에서 최대 절전을 표시하거나 숨깁니다. 사용하면 최대 절전 옵션이 전원 옵션 메뉴에 표시됩니다(컴퓨터 하드웨어에서 지원하는 경우). 사용 안 함이면 최대 절전 옵션이 전원 옵션 메뉴에 표시되지 않습니다. 구성되지 않음이면 사용자가 제어판의 전원 옵션에서 최대 절전 표시 여부를 선택할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    WmpMusicMetadataOff = @("Windows Media Player가 인터넷에서 음악 파일 미디어 정보를 가져오지 않음 (정책)", "Microsoft 그룹 정책 '음악 파일 미디어 정보 검색 금지'(PreventMusicFileMetadataRetrieval = 1)를 사용자에게 설정합니다. Microsoft WindowsMediaPlayer.admx 설명: 이 정책은 음악 파일의 미디어 정보가 인터넷에서 검색되지 않도록 합니다. 사용하면 플레이어가 WMA 및 MP3 같은 음악 파일의 미디어 정보를 인터넷에서 자동으로 가져올 수 없으며, 처음 사용 대화 상자와 플레이어의 개인 정보 및 미디어 라이브러리 탭에 있는 '인터넷에서 누락된 미디어 정보를 검색하여 음악 파일(WMA 및 MP3) 업데이트' 확인란이 선택 해제되고 사용할 수 없습니다. 사용 안 함 또는 구성되지 않음이면 사용자가 이 확인란을 변경할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    WmpDiscMetadataOff = @("Windows Media Player가 인터넷에서 CD 및 DVD 미디어 정보를 가져오지 않음 (정책)", "Microsoft 그룹 정책 'CD 및 DVD 미디어 정보 검색 금지'(PreventCDDVDMetadataRetrieval = 1)를 사용자에게 설정합니다. Microsoft WindowsMediaPlayer.admx 설명: 이 정책은 CD 및 DVD의 미디어 정보가 인터넷에서 검색되지 않도록 합니다. 사용하면 플레이어가 사용자가 재생하는 CD 및 DVD의 미디어 정보를 인터넷에서 자동으로 가져올 수 없으며, 처음 사용 대화 상자의 개인 정보 옵션 탭과 플레이어의 개인 정보 탭에 있는 '인터넷에서 CD 및 DVD 미디어 정보 검색' 확인란이 선택 해제되고 사용할 수 없습니다. 사용 안 함 또는 구성되지 않음이면 사용자가 이 확인란을 변경할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    DeviceMetadataAppsOff = @("Windows가 장치 메타데이터에 연결된 앱을 다운로드하지 않음 (정책)", "Microsoft 그룹 정책 '장치 메타데이터에 연결된 앱의 자동 다운로드 금지'(PreventDeviceMetadataFromNetwork = 1)를 PC 전체에 설정합니다. Microsoft DeviceSetup.admx 설명: 이 정책은 Windows가 장치 메타데이터에 연결된 앱을 다운로드하지 않도록 합니다. 사용하면 Windows는 설치된 장치에 대해 장치 메타데이터에 연결된 앱을 다운로드하지 않으며, 이 정책은 장치 설치 설정 대화 상자(제어판, 시스템 및 보안, 시스템, 고급 시스템 설정, 하드웨어 탭)의 설정보다 우선합니다. 사용 안 함 또는 구성되지 않음이면 이 대화 상자의 설정이 다운로드 여부를 결정합니다. UNDO로 원래 값을 되돌립니다.")
    PerfTrackOff = @("Windows PerfTrack 응답성 추적 끄기 (정책)", "Microsoft 그룹 정책 'PerfTrack 사용/사용 안 함'을 사용 안 함(ScenarioExecutionEnabled = 0)으로 PC 전체에 설정합니다. Microsoft PerformancePerftrack.admx 설명: 이 정책은 응답성 이벤트 추적을 사용할지 여부를 지정합니다. 사용하면 응답성 이벤트가 처리 및 집계되고 집계된 데이터는 SQM을 통해 Microsoft로 전송됩니다. 사용 안 함이면 응답성 이벤트가 처리되지 않습니다. 구성하지 않으면 DPS가 기본적으로 Windows Performance PerfTrack을 사용합니다. UNDO로 원래 값을 되돌립니다.")
    LegacyShutdownPipeOff = @("레거시 원격 종료 인터페이스(명명된 파이프) 끄기 (정책)", "Microsoft 그룹 정책 '레거시 원격 종료 인터페이스 끄기'(DisableShutdownNamedPipe = 1)를 PC 전체에 설정합니다. Microsoft WinInit.admx 설명: 이 정책은 레거시 원격 종료 인터페이스(명명된 파이프)를 제어합니다. 명명된 파이프 원격 종료 인터페이스는 원격 Windows XP 또는 Windows Server 2003 시스템에서 이 시스템을 종료하는 데 필요합니다. 사용하면 시스템이 명명된 파이프 원격 종료 인터페이스를 만들지 않습니다. 사용 안 함 또는 구성되지 않음이면 시스템이 이 인터페이스를 만듭니다. UNDO로 원래 값을 되돌립니다.")
    WmpMediaSharingOff = @("Windows Media Player 미디어 공유 차단 (정책)", "Microsoft 그룹 정책 '미디어 공유 금지'(PreventLibrarySharing = 1)를 PC 전체에 설정합니다. Microsoft WindowsMediaPlayer.admx 설명: 이 정책은 Windows Media Player의 미디어 공유를 금지합니다. 사용하면 이 컴퓨터의 모든 사용자가 Windows Media Player의 디지털 미디어 콘텐츠를 같은 네트워크의 다른 컴퓨터 및 장치와 공유할 수 없으며, 미디어 공유는 Windows Media Player 또는 플레이어의 미디어 공유 기능에 의존하는 프로그램에서 해제됩니다. 사용 안 함 또는 구성되지 않음이면 Windows Media Player 사용자는 누구나 미디어 공유를 켜거나 끌 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    ScheduledDiagnosticsOff = @("Windows 예약 진단(유지 관리 문제 해결) 끄기 (정책)", "Microsoft 그룹 정책 '예약된 유지 관리 동작 구성'을 사용 안 함(EnabledExecution = 0)으로 PC 전체에 설정합니다. Microsoft sdiagschd.admx 설명: 이 정책은 시스템 문제를 미리 검색하고 해결하기 위해 예약 진단을 실행할지 결정합니다. 사용하면 실행 수준을 선택해야 하며, 검색 및 문제 해결만 선택하면 Windows가 주기적으로 문제를 검색하고 사용자에게 대화형 해결을 알리고, 검색, 문제 해결 및 해결을 선택하면 일부 문제를 사용자 개입 없이 자동으로 해결합니다. 사용 안 함이면 Windows는 일정에 따라 문제를 검색, 해결할 수 없습니다. 구성하지 않으면 제어판의 로컬 설정이 우선하며, 설정이 없으면 기본적으로 예약 진단이 사용됩니다. 다시 시작은 필요 없고 변경 사항은 즉시 적용됩니다. 이 정책은 작업 스케줄러 서비스가 실행 중일 때만 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    LocationScriptingOff = @("Windows 위치 스크립팅 끄기 (정책, 내 사용자)", "Microsoft 그룹 정책 '위치 스크립팅 끄기'를 사용(DisableLocationScripting = 1)으로 내 사용자에 설정합니다. Microsoft Sensors.admx 설명: 이 정책은 위치 기능의 스크립팅을 끕니다. 사용하면 위치 기능의 스크립트가 실행되지 않습니다. 사용 안 함 또는 구성하지 않으면 모든 위치 스크립트가 실행됩니다. UNDO로 원래 값을 되돌립니다.")
    WmpCodecDownloadOff = @("Windows Media Player 코덱 자동 다운로드 차단 (정책, 내 사용자)", "Microsoft 그룹 정책 '코덱 다운로드 금지'를 사용(PreventCodecDownload = 1)으로 내 사용자에 설정합니다. Microsoft WindowsMediaPlayer.admx 설명: 이 정책으로 Windows Media Player의 코덱 다운로드를 막을 수 있습니다. 사용하면 Player가 코덱을 컴퓨터에 자동으로 다운로드할 수 없고 [플레이어] 탭의 [자동으로 코덱 다운로드] 확인란을 사용할 수 없습니다. 사용 안 함이면 코덱이 자동으로 다운로드되고 확인란을 사용할 수 없습니다. 구성하지 않으면 사용자가 이 확인란을 변경할 수 있습니다. UNDO로 원래 값을 되돌립니다.")
    ActiveHelpLinksOff = @("Windows 도움말 활성 링크(ShellExecute, 단계별 도움말) 끄기 (정책)", "Microsoft 그룹 정책 '활성 도움말 끄기'를 사용(NoActiveHelp = 1)으로 PC 전체에 설정합니다. Microsoft HelpAndSupport.admx 설명: 이 정책은 신뢰할 수 있는 지원 콘텐츠의 활성 콘텐츠 링크를 표시할지 지정합니다. 기본적으로 도움말 뷰어는 ShellExecute 링크와 단계별 도움말 링크 같은 활성 요소와 함께 콘텐츠를 표시합니다. 사용하면 이러한 링크가 표시되지 않으며 텍스트는 보이지만 클릭할 링크가 없습니다. 사용 안 함 또는 구성하지 않으면 기본 동작이 적용됩니다. UNDO로 원래 값을 되돌립니다.")
    AppsUserInfoAccessOff = @("앱(데스크톱 앱 제외)이 사용자 이름, 계정 사진, 도메인을 읽지 못함 (정책)", "Microsoft 그룹 정책 '앱(데스크톱 앱 제외)과 사용자 이름, 계정 사진 및 도메인 정보 공유에 대한 사용자 관리'를 사용, 항상 끄기(AllowUserInfoAccess = 2)로 PC 전체에 설정합니다. Microsoft UserProfiles.admx 설명: 항상 끄기에서는 사용자가 이 설정을 바꿀 수 없고 사용자 이름과 계정 사진이 앱(데스크톱 앱 제외)과 공유되지 않습니다. 또한 엔터프라이즈 인증 기능이 있는 앱은 사용자의 UPN, SIP/URI, DNS를 가져올 수 없습니다. 이 설정이 보호하는 도메인 정보로 네트워크 리소스에 연결하는 일부 기업용 소프트웨어와 LOB 앱에 나쁜 영향을 줄 수 있습니다. 구성하지 않거나 사용 안 함이면 사용자가 이 설정을 완전히 제어합니다. UNDO로 원래 값을 되돌립니다.")
    RecommendedTroubleshootingAsk = @("Windows 권장 문제 해결이 실행 전에 확인 (정책)", "Microsoft 그룹 정책 '문제 해결: 알려진 문제에 대한 권장 문제 해결에 사용자 액세스 허용'을 사용, 값 2(TroubleshootingAllowRecommendations = 2)로 PC 전체에 설정합니다. Microsoft MSDT.admx 설명: 이 정책은 장치의 알려진 문제에 권장 문제 해결을 적용합니다. 구성하지 않으면 사용자가 적용 여부와 방법을 정합니다. 사용하면 적용 방법을 고를 수 있습니다: 0 = 기능 끄기, 1 = 기능을 끄되 중요한 문제 해결은 적용, 2 = 권장 문제 해결이 있으면 사용자에게 알리고 실행하거나 무시하게 함, 3 = 자동 실행 후 알림, 4 = 알리지 않고 자동 실행, 5 = 사용자가 직접 설정 선택. UNDO로 원래 값을 되돌립니다.")
    EdgeBackgroundOff = @("Edge가 백그라운드에서 실행되지 않음", "Microsoft Edge 정책 StartupBoostEnabled와 BackgroundModeEnabled를 사용 안 함으로 설정합니다. Microsoft는 이 정책들이 Windows 로그인 시 Edge 프로세스를 시작하고 마지막 창을 닫은 뒤에도 계속 실행되게 한다고 설명합니다. 사용 안 함은 시작 부스트와 백그라운드 모드를 끕니다. 정책이 설정되어 있는 동안 Edge 설정의 두 스위치는 정책을 따릅니다. UNDO로 이전 값을 되돌립니다.")
}
$script:SITweakStateText['ko'] = @{
    GameMode = @("게임 모드 켜짐", "게임 모드 꺼짐")
    MouseAcceleration = @("가속 꺼짐", "가속 켜짐")
    BackgroundApps = @("백그라운드 앱 꺼짐", "백그라운드 앱 허용됨")
    VisualEffects = @("최적 성능으로 설정됨", "최적 성능이 아님")
    DeliveryOptimization = @("전송 최적화 꺼짐", "전송 최적화 허용됨")
    Telemetry = @("원격 분석 줄어듦", "원격 분석 줄어들지 않음")
    ActivityHistory = @("활동 기록 꺼짐", "활동 기록 켜짐")
    MultiplaneOverlay = @("Multiplane Overlay 비활성화됨", "Multiplane Overlay가 Windows 기본 모드")
    Widgets = @("위젯 제거됨", "위젯 설치됨")
    WindowsAI = @("AI 기능 꺼짐", "AI 기능 아직 켜짐")
    UltimatePerformance = @("최고의 성능 사용 가능", "최고의 성능 설치 안 됨")
    GameDVR = @("백그라운드 녹화 꺼짐", "백그라운드 녹화 켜짐")
    HAGS = @("하드웨어 예약 켜짐", "하드웨어 예약 꺼짐")
    WindowedGameOptimizations = @("창 모드 최적화 켜짐", "창 모드 최적화 꺼짐")
    TCPAutoTuning = @("TCP 자동 조정 normal", "TCP 자동 조정 normal 아님")
    DNSServer = @("DNS 서버 설정됨", "Windows DNS 서버")
    NetworkThrottling = @("네트워크 제한 꺼짐 (0xFFFFFFFF)", "네트워크 제한 Windows 기본값 (10)")
    SystemResponsiveness = @("시스템 응답성 10 (Windows: 20)", "시스템 응답성 Windows 기본값 (20)")
    TransparencyEffects = @("투명 효과 꺼짐", "투명 효과 켜짐")
    HibernationOff = @("최대 절전 모드 꺼짐", "최대 절전 모드 켜짐")
    TaskbarEndTask = @("작업 끝내기가 작업 표시줄 메뉴에 있음", "작업 끝내기가 작업 표시줄 메뉴에 없음")
    MmcssGamesTask = @("Games 작업 High, 우선순위 6", "Games 작업 High, 우선순위 6 아님")
    LongPaths = @("긴 경로 허용", "경로는 260자까지")
    VerboseStatus = @("자세한 메시지 켜짐", "자세한 메시지 꺼짐")
    CrashNoAutoReboot = @("블루스크린에 머무름", "충돌 후 바로 다시 시작함")
    AccessHotkeysOff = @("고정, 필터, 토글 키 바로 가기 꺼짐", "고정, 필터 또는 토글 키 바로 가기 켜짐")
    NtfsLastAccessOff = @("마지막 액세스 업데이트 꺼짐", "마지막 액세스 업데이트 켜짐")
    PcieAspmOff = @("PCIe 링크 절전 꺼짐", "PCIe 링크 절전 켜짐")
    DiskIdleOff = @("하드 디스크가 꺼지지 않음", "유휴 시 하드 디스크가 꺼짐")
    CoreParkingOff = @("CPU 코어 파킹 꺼짐", "CPU 코어 파킹 켜짐")
    MinProcessorState100 = @("전원 연결 시 최소 프로세서 상태 100%", "전원 연결 시 최소 프로세서 상태 100% 미만")
    BoostAggressive = @("전원 연결 시 부스트 적극적", "전원 연결 시 부스트 적극적 아님")
    AhciLinkActive = @("전원 연결 시 SATA 링크 절전 꺼짐", "전원 연결 시 SATA 링크 절전 켜짐")
    DeviceIdlePerformance = @("전원 연결 시 장치 유휴 성능", "전원 연결 시 장치 유휴 절전")
    EnergyPreferencePerformance = @("전원 연결 시 CPU 에너지 설정 성능 우선", "전원 연결 시 CPU 에너지 설정 성능 우선 아님")
    IncreasePolicyRocket = @("전원 연결 시 CPU 바로 최고로", "전원 연결 시 CPU 단계적 상승")
    LatencyHintMax = @("전원 연결 시 클릭과 터치에 CPU 최대 속도", "전원 연결 시 클릭과 터치에 CPU 최대 속도 아님")
    DutyCyclingOff = @("전원 연결 시 CPU 듀티 사이클링 꺼짐", "전원 연결 시 CPU 듀티 사이클링 허용")
    WakeTimersOff = @("절전 모드 해제 타이머 꺼짐", "절전 모드 해제 타이머 이전 상태")
    FastStartupOff = @("빠른 시작 꺼짐", "빠른 시작 켜짐")
    PowerThrottlingOff = @("Power Throttling이 정책으로 꺼짐", "사용자가 Power Throttling을 제어")
    FeedbackNotificationsOff = @("Windows가 피드백을 요청하지 않음", "Windows가 피드백을 요청할 수 있음")
    TailoredExperiencesOff = @("진단 데이터로 환경을 맞춤화하지 않음", "진단 데이터로 환경이 맞춤화될 수 있음")
    ThirdPartySuggestionsOff = @("타사 제안 꺼짐", "타사 제안이 표시될 수 있음")
    SearchLocationOff = @("검색이 위치를 사용하지 않음", "검색이 위치를 사용할 수 있음")
    RemovableDriveIndexingOff = @("이동식 드라이브가 색인되지 않음", "이동식 드라이브가 색인될 수 있음")
    ClipboardHistoryOff = @("클립보드 기록이 저장되지 않음", "클립보드 기록이 저장될 수 있음")
    CrossDeviceClipboardOff = @("클립보드가 장치 간에 동기화되지 않음", "클립보드가 장치 간에 동기화될 수 있음")
    CortanaOff = @("Cortana 꺼짐", "Cortana 허용됨")
    FindMyDeviceOff = @("내 장치 찾기 꺼짐", "내 장치 찾기 허용됨")
    BrowserSyncOff = @("브라우저 설정이 동기화되지 않음", "브라우저 설정이 동기화될 수 있음")
    OnlineSpeechOff = @("온라인 음성 인식 꺼짐", "온라인 음성 인식은 사용자 선택")
    AdvertisingIdPolicyOff = @("정책으로 광고 ID 꺼짐", "광고 ID는 사용자 선택")
    SearchHighlightsOff = @("검색 하이라이트 꺼짐", "검색 하이라이트 켜짐")
    WebSearchResultsOff = @("검색에 웹 결과 표시 안 함", "검색에 웹 결과가 표시될 수 있음")
    MapsAutoUpdateOff = @("지도가 자동 업데이트되지 않음", "지도 자동 업데이트는 사용자 선택")
    WerPolicyOff = @("Windows 오류 보고 꺼짐", "오류 보고는 제어판 설정을 따름")
    WerAdditionalDataOff = @("추가 오류 데이터 거부됨", "추가 데이터는 동의 설정을 따름")
    TileNotificationsOff = @("타일이 업데이트되지 않음", "타일이 업데이트될 수 있음")
    LinguisticDataOff = @("잉크 및 입력 데이터 전송 안 함", "잉크 및 입력 데이터가 전송될 수 있음")
    GameDvrPolicyOff = @("게임 녹화 허용 안 됨", "게임 녹화 허용됨")
    FontProvidersOff = @("로컬 글꼴만, 글꼴 트래픽 없음", "Windows가 글꼴을 다운로드할 수 있음")
    PhoneLinkOff = @("이 PC는 휴대폰에 연결되지 않음", "휴대폰-PC 연결 허용")
    SpeechModelUpdateOff = @("음성 모델이 업데이트되지 않음", "음성 모델이 업데이트될 수 있음")
    NotificationMirroringOff = @("알림이 미러링되지 않음", "알림이 미러링될 수 있음")
    WiFiSenseOff = @("추천 핫스폿에 자동 연결 안 함", "추천 핫스폿 자동 연결 허용")
    InkSuggestedAppsOff = @("Ink 작업 영역에 추천 앱 없음", "Ink 작업 영역 추천 앱 허용")
    CortanaAboveLockOff = @("Cortana는 잠금 해제 필요", "Cortana가 잠금 화면에서 작동")
    PeopleBarOff = @("People 표시줄 숨김", "People 표시줄 표시 가능")
    DriverUpdatesOff = @("Windows Update가 드라이버를 설치하지 않음", "Windows Update가 드라이버를 설치할 수 있음")
    RecallSnapshotsOff = @("Recall이 스냅숏을 저장하지 않음", "Recall이 스냅숏을 저장할 수 있음")
    WidgetsPolicyOff = @("위젯이 허용되지 않음", "위젯이 허용됨")
    SearchBoxHistoryOff = @("탐색기 검색이 기록을 남기지 않음", "탐색기 검색이 기록을 남김")
    BackgroundAppsPolicyOff = @("Windows 앱 백그라운드 차단됨", "Windows 앱이 백그라운드에서 실행 가능")
    CloudSearchOff = @("검색이 클라우드를 사용하지 않음", "검색이 클라우드를 사용할 수 있음")
    IndexerBatteryPause = @("배터리 사용 시 인덱싱 중지", "배터리 사용 시에도 인덱싱")
    NoAutoRebootLoggedOn = @("로그인 중 자동 다시 시작 안 함", "로그인 중에도 업데이트가 다시 시작할 수 있음")
    AccountNotifStartOff = @("시작 메뉴 계정 알림 없음", "시작 메뉴 계정 알림 있음")
    SettingsOnlineTipsOff = @("설정 앱 온라인 팁 없음", "설정 앱이 온라인 팁을 가져올 수 있음")
    NewsFeedsPolicyOff = @("뉴스 및 관심사 허용 안 함", "뉴스 및 관심사 허용")
    LockScreenToastsOff = @("잠금 화면 알림 메시지 없음", "잠금 화면 알림 메시지 허용")
    CloudNotificationsOff = @("WNS 네트워크 알림 꺼짐", "WNS 네트워크 알림 켜짐")
    AppTelemetryOff = @("애플리케이션 원격 분석 꺼짐", "애플리케이션 원격 분석 켜짐")
    StepsRecorderOff = @("단계 레코더 꺼짐", "단계 레코더 켜짐")
    CeipOff = @("모든 사용자 CEIP 꺼짐", "CEIP 이전 상태")
    AutoPlayOffAllDrives = @("모든 드라이브 자동 실행 꺼짐", "자동 실행 이전 상태")
    AutorunCommandsOff = @("AutoRun 명령 실행 안 됨", "AutoRun 명령 이전 상태")
    HandwritingSharingOff = @("필기 샘플 공유 안 됨", "필기 공유 이전 상태")
    HandwritingErrorReportsOff = @("필기 오류 보고 꺼짐", "필기 오류 보고 이전 상태")
    WebWizardDownloadOff = @("웹 마법사 공급자 다운로드 안 됨", "웹 마법사 공급자 이전 상태")
    WebWizardTasksOff = @("인화 주문과 웹 게시 꺼짐", "인화 주문과 웹 게시 이전 상태")
    LockScreenCameraOff = @("잠금 화면 카메라 꺼짐", "잠금 화면 카메라 이전 상태")
    LockScreenSlideshowOff = @("잠금 화면 슬라이드 쇼 꺼짐", "잠금 화면 슬라이드 쇼 이전 상태")
    StoreOpenWithOff = @("연결 프로그램의 Store 검색 꺼짐", "연결 프로그램의 Store 검색 이전 상태")
    HttpPrintingOff = @("HTTP 인쇄 꺼짐", "HTTP 인쇄 이전 상태")
    WebPnPDownloadOff = @("HTTP 인쇄 드라이버 다운로드 꺼짐", "HTTP 인쇄 드라이버 다운로드 이전 상태")
    EventViewerLinksOff = @("이벤트 뷰어 링크 꺼짐", "이벤트 뷰어 링크 이전 상태")
    StartRecentlyAddedOff = @("'최근에 추가한 앱' 목록 숨김", "'최근에 추가한 앱' 목록 이전 상태")
    StartMostUsedOff = @("'가장 많이 사용하는 앱' 목록 숨김", "'가장 많이 사용하는 앱' 목록 이전 상태")
    NewAppAlertOff = @("새 앱 알림 꺼짐", "새 앱 알림 이전 상태")
    RecentDocsHistoryOff = @("최근 문서 기록 꺼짐", "최근 문서 기록 이전 상태")
    CrossDeviceOff = @("장치 간 환경 꺼짐", "장치 간 환경 이전 상태")
    LogonClearBackground = @("로그온 배경 선명함", "로그온 배경 이전 상태")
    InventoryCollectorOff = @("인벤토리 수집기 꺼짐", "인벤토리 수집기 이전 상태")
    ProgramCompatAssistantOff = @("프로그램 호환성 관리자 꺼짐", "프로그램 호환성 관리자 이전 상태")
    SettingSyncOff = @("설정 동기화 꺼짐", "설정 동기화 이전 상태")
    OneSettingsOff = @("OneSettings 다운로드 꺼짐", "OneSettings 다운로드 이전 상태")
    WerLoggingOff = @("WER 이벤트 로그 기록 꺼짐", "WER 이벤트 로그 기록 이전 상태")
    PcLocationOff = @("위치 꺼짐", "위치 이전 상태")
    HelpFeedbackOff = @("도움말 피드백 꺼짐", "도움말 피드백 이전 상태")
    BalloonAdsOff = @("광고 풍선 꺼짐", "광고 풍선 이전 상태")
    NewHardwareBalloonsOff = @("새 하드웨어 풍선 꺼짐", "새 하드웨어 풍선 이전 상태")
    TelemetryNoticeOff = @("원격 분석 알림 꺼짐", "원격 분석 알림 이전 상태")
    AppDiagnosticInfoOff = @("앱 간 진단 정보 차단", "앱 간 진단 정보 이전 상태")
    AppNotificationAccessOff = @("앱 알림 액세스 차단", "앱 알림 액세스 이전 상태")
    CopilotPolicyOff = @("Windows Copilot 꺼짐", "Windows Copilot 이전 상태")
    AppUnpairedDevicesOff = @("페어링되지 않은 장치 통신 차단", "페어링되지 않은 장치 통신 이전 상태")
    MtpAutoplayOff = @("휴대폰과 카메라 자동 실행 꺼짐", "휴대폰과 카메라 자동 실행 이전 상태")
    StorePinOff = @("작업 표시줄 Store 고정 없음", "작업 표시줄 Store 이전 상태")
    AllBalloonsOff = @("풍선 알림 꺼짐", "풍선 알림 이전 상태")
    SpiAnimationsOff = @("창 및 컨트롤 애니메이션 꺼짐", "애니메이션 이전 상태")
    BgMotionAppsOff = @("백그라운드 앱 움직임 액세스 차단", "백그라운드 움직임 액세스 이전 상태")
    MeteredSyncOff = @("데이터 통신 연결에서 동기화 안 함", "데이터 통신 동기화 이전 상태")
    PasswordSyncOff = @("암호 동기화 꺼짐", "암호 동기화 이전 상태")
    WinSettingsSyncOff = @("기타 Windows 설정 동기화 꺼짐", "기타 설정 동기화 이전 상태")
    AppSettingsSyncOff = @("앱 설정 동기화 꺼짐", "앱 설정 동기화 이전 상태")
    ThemeSyncOff = @("바탕 화면 개인 설정 동기화 꺼짐", "바탕 화면 개인 설정 동기화 이전 상태")
    PersonalizeSyncOff = @("개인 설정 동기화 꺼짐", "개인 설정 동기화 이전 상태")
    RestartNotifOff = @("자동 다시 시작 알림 꺼짐", "자동 다시 시작 알림 이전 상태")
    AppUsageTrackOff = @("앱 사용 추적 꺼짐", "앱 사용 추적 이전 상태")
    NotifCenterOff = @("알림 센터 제거됨", "알림 센터 이전 상태")
    DiagViewerOff = @("진단 데이터 뷰어 꺼짐", "진단 데이터 뷰어 이전 상태")
    DwmAnimOff = @("창 애니메이션 꺼짐 (정책)", "창 애니메이션 이전 상태")
    LockAppNotifOff = @("잠금 화면 앱 알림 꺼짐", "잠금 화면 알림 이전 상태")
    CloudContentOff = @("클라우드 최적화 콘텐츠 꺼짐", "클라우드 최적화 콘텐츠 이전 상태")
    AcctStateContentOff = @("계정 상태 콘텐츠 꺼짐", "계정 상태 콘텐츠 이전 상태")
    FirstLogonAnimOff = @("첫 로그인 애니메이션 꺼짐", "첫 로그인 애니메이션 이전 상태")
    MsgCloudSyncOff = @("메시지 클라우드 동기화 꺼짐", "메시지 동기화 이전 상태")
    PrivacyOobeOff = @("로그온 시 개인 정보 화면 꺼짐", "개인 정보 화면 이전 상태")
    StandbyNetBattOff = @("배터리 대기 중 네트워크 보장 안 함", "대기 중 네트워크 이전 상태")
    StandbyNetACOff = @("전원 연결 대기 중 네트워크 보장 안 함", "대기 중 네트워크 이전 상태")
    MapsSettingsTrafficOff = @("오프라인 지도 페이지 트래픽 꺼짐", "오프라인 지도 페이지 트래픽 이전 상태")
    SigninAccountDetailsOff = @("로그인 시 계정 세부 정보 차단됨", "로그인 시 계정 세부 정보 이전 상태")
    ExplorerMenuBarOn = @("파일 탐색기 메뉴 모음 항상 표시", "파일 탐색기 메뉴 모음 이전 상태")
    FastUserSwitchHide = @("사용자 전환 숨김", "사용자 전환 이전 상태")
    BalloonNotificationsOn = @("알림이 풍선으로 표시 (다시 시작 후)", "알림 이전 상태")
    TrayIconPromotionOff = @("새 알림 아이콘 숨김 유지", "아이콘 승격 이전 상태")
    AeroShakeOff = @("Aero Shake 꺼짐", "Aero Shake 이전 상태")
    ControlPanelIconView = @("제어판 아이콘 보기로 열림", "제어판 보기 이전 상태")
    AutocorrectOff = @("자동 수정 꺼짐", "자동 수정 이전 상태")
    TextPredictionsOff = @("텍스트 예측 꺼짐", "텍스트 예측 이전 상태")
    HighlightMisspelledOff = @("맞춤법 오류 강조 표시 꺼짐", "맞춤법 오류 강조 표시 이전 상태")
    InsertSpaceAfterPredictionOff = @("예측 후 공백 없음", "예측 후 공백 이전 상태")
    ContentViewSnippetsOff = @("콘텐츠 보기 코드 조각 꺼짐", "콘텐츠 보기 코드 조각 이전 상태")
    RemoteJumpListItemsOff = @("점프 목록 원격 항목 꺼짐", "점프 목록 원격 항목 이전 상태")
    RemoteIndexQueriesOff = @("인덱스 원격 쿼리 차단됨", "인덱스 원격 쿼리 이전 상태")
    LocalSecurityQuestionsOff = @("로컬 보안 질문 꺼짐", "로컬 보안 질문 이전 상태")
    DefenderScanLowCpu = @("예약된 검사 낮은 CPU 우선 순위", "예약된 검사 우선 순위 이전 상태")
    RestartAutoSignOnOff = @("다시 시작 후 자동 로그인 꺼짐", "다시 시작 후 자동 로그인 이전 상태")
    DefenderEnhancedNotifyOff = @("Defender 고급 알림 꺼짐", "Defender 고급 알림 이전 상태")
    DefenderRestorePointOn = @("Defender 매일 복원 지점 켜짐", "Defender 복원 지점 이전 상태")
    StartRunAsOtherUserOn = @("시작에 '다른 사용자로 실행' 표시됨", "'다른 사용자로 실행' 이전 상태")
    MeetNowIconOff = @("'지금 모임' 아이콘 숨김", "'지금 모임' 아이콘 이전 상태")
    HibernateMenuOn = @("전원 메뉴에 최대 절전 표시됨", "전원 메뉴의 최대 절전 이전 상태")
    WmpMusicMetadataOff = @("Media Player 음악 정보 검색 꺼짐", "음악 정보 검색 이전 상태")
    WmpDiscMetadataOff = @("Media Player CD 및 DVD 정보 검색 꺼짐", "CD 및 DVD 정보 검색 이전 상태")
    DeviceMetadataAppsOff = @("장치 메타데이터 앱 다운로드 꺼짐", "장치 메타데이터 앱 다운로드 이전 상태")
    PerfTrackOff = @("PerfTrack 추적 꺼짐", "PerfTrack 추적 이전 상태")
    LegacyShutdownPipeOff = @("레거시 원격 종료 인터페이스 꺼짐", "레거시 원격 종료 인터페이스 이전 상태")
    WmpMediaSharingOff = @("Media Player 미디어 공유 차단됨", "미디어 공유 이전 상태")
    ScheduledDiagnosticsOff = @("예약 진단 꺼짐", "예약 진단 이전 상태")
    LocationScriptingOff = @("위치 스크립팅 꺼짐", "위치 스크립팅 이전 상태")
    WmpCodecDownloadOff = @("코덱 다운로드 차단됨", "코덱 다운로드 이전 상태")
    ActiveHelpLinksOff = @("도움말 활성 링크 꺼짐", "도움말 활성 링크 이전 상태")
    AppsUserInfoAccessOff = @("사용자 정보 앱에 숨김", "사용자 정보 공유 이전 상태")
    RecommendedTroubleshootingAsk = @("권장 문제 해결 먼저 확인", "권장 문제 해결 이전 상태")
    EdgeBackgroundOff = @("Edge가 로그인 시 시작되지 않고 백그라운드에 남지 않음", "Edge가 로그인 시 시작되어 백그라운드에 남을 수 있음")
}

$script:SIText['zh-Hans'] = @{
    Advanced = "高级"
    AutoBoost = "AUTO-BOOST"
    BoostDiscord = "Discord 覆盖层不会被关闭。"
    BoostDone = "GAME BOOST 已开启。"
    BoostHint = "勾选游戏时要关闭的程序。一开始什么都没有勾选。"
    BoostNoApps = "没有勾选任何程序，所以不会关闭任何东西。"
    BoostNothing = "常见的后台程序现在都没有运行。"
    BoostPickFirst = "没有勾选任何项。在 BOOST LIST 中勾选要关闭的程序，然后再按一次 GAME BOOST。"
    BoostPickLabel = "在 BOOST LIST 中勾选程序。"
    BoostPlan = "电源计划：{0}"
    BoostResult = "+{0} MB 可用内存"
    BottleneckDetails = "CPU {0} - GPU {1} - 内存 {2} - 磁盘 {3}"
    BottleneckLine = "最大限制：{0}"
    BottleneckOk = "最大限制：无。这台电脑看起来没问题。"
    BtnApplyChecked = "应用勾选项"
    BtnBoost = "GAME BOOST"
    BtnGameOver = "GAME OVER"
    BtnGaming = "游戏预设"
    BtnMeasure = "测量"
    BtnOpenLog = "打开日志文件夹"
    BtnOptimize = "优化"
    BtnPickGame = "添加游戏"
    BtnRefresh = "刷新状态"
    BtnRestorePoint = "还原点"
    BtnSaveCard = "保存结果"
    BtnUndoAll = "全部撤销"
    CardAfter = "之后"
    CardBefore = "之前"
    CardMade = "用 SIGAME 制作 - YouTube @SINEWS-q5x"
    CardNoMeasure = "尚无测量"
    CardSaved = "分享卡片已保存：{0}"
    CardTitle = "SIGAME - 我的结果"
    FooterBase = "SIGAME by SI NEWS。日志：{0}"
    GameEpic = "Epic Games"
    GameFullscreen = "关闭全屏优化"
    GameGpu = "GPU 高性能"
    GameNothing = "在这台电脑上没有找到 Steam 或 Epic 游戏。"
    GameOverDone = "电源计划和已关闭的程序已恢复。"
    GameSteam = "Steam"
    LabelDns = "DNS 响应"
    LabelFreeRam = "可用内存"
    LabelSpeed = "下载速度"
    LabelStartupApps = "已启用的启动应用"
    LimitDisk = "系统盘可用空间低于 15%"
    LimitGpu = "集成显卡"
    LimitHdd = "系统盘是机械硬盘 (HDD)"
    LimitNone = "没有大问题：{0}"
    LimitRam = "内存 {0} GB"
    OptimizeHint = "一键为这台电脑应用所有安全的调整。"
    ProveIt = "证明一下"
    SectionBoost = "BOOST LIST"
    SectionGames = "你的游戏"
    SectionMachine = "你的电脑"
    SectionNetwork = "网络和下载"
    SectionPerGame = "按游戏"
    SectionStartup = "启动应用"
    SectionTemp = "临时文件"
    StatusDone = "完成"
    StatusMeasuring = "正在测量 ..."
    StatusPreparing = "正在创建系统还原点和 JSON 备份，并读取每项调整的实际状态 ..."
    StatusProgress = "{0} / {1}"
    StatusReady = "准备就绪。勾选调整后按应用，或使用游戏预设。"
    StatusStarting = "正在启动 SIGAME ..."
    StatusWorking = "SIGAME 仍在启动中。请稍候。"
    Subtitle = "Windows 10 / Windows 11 游戏调整"
    TrustFooter = "开源。所有更改都可以撤销。已创建还原点：{0}"
    TrustFooterWaiting = "开源。所有更改都可以撤销。还原点：等待中 ..."
}
$script:SICommunityText['zh-Hans'] = @{
    AddDone = "游戏已加入列表：{0}。按 优化 或 开始游戏 来优化它。"
    AddFail = "无法添加游戏：{0}"
    AddLauncher = "{0} 看起来是启动器，而不是游戏。SIGAME 需要游戏本身的 exe（在游戏文件夹里，通常是 Bin 或 Binaries 文件夹）。`n`n仍然添加 {0} 吗？"
    AddTitle = "选择要添加的游戏可执行文件 (.exe)"
    AskAfterAdd = "游戏已添加：{0}。想让 SI NEWS 为这个游戏制作终极 SI PRESET 吗？"
    BtnFeedback = "游戏请求 / 反馈"
    BtnPreset = "SI PRESET"
    BtnPresets = "SI PRESETS"
    BtnRequest = "请求"
    GamesScanning = "正在这台电脑上查找游戏..."
    PresetApplied = "已应用"
    PresetApply = "应用"
    PresetConfirm = "{0} - {1}`n`n{2}`n`n现在应用吗？"
    PresetDone = "SI PRESET {0} 已应用。详情在 SI-GAME.log 中。"
    PresetFail = "SI PRESET {0} 未应用：{1}"
    PresetPickGame = "在此电脑上未找到 {0}。`n`n{1}`n`n是 = 告诉 SIGAME 游戏 .exe 的位置，然后重新应用`n否 = 关闭"
    PresetPickTitle = "{0} 的 .exe 在哪里？"
    PresetRunning   = "{0} 正在运行。`n`n{1}`n`n现在关闭游戏，然后：`n是 = 重新应用`n否 = 取消"
    PresetFound = "在这台电脑上找到"
    PresetNotFound = "未找到"
    PresetUndoAsk = "SI PRESET {0} 已经应用。`n`n是 = 恢复原始设置（撤销）`n否 = 再次应用"
    PresetsAuto = "已下载新的 SI PRESETS：{0}"
    PresetsGot = "已下载 {0} 个 SI PRESETS。"
    PresetsIntro = "SI NEWS 视频中做出的终极设置。找到 = 这个游戏在这台电脑上。"
    PresetsNew = "GitHub 上有 {0} 个新的或更新的 SI PRESETS：`n`n{1}`n`n现在下载吗？"
    PresetsNone = "没有符合此搜索的预设。"
    PresetsOffline = "无法连接 GitHub：{0}"
    PresetsSearch = "搜索游戏..."
    PresetsTitle = "SI PRESETS"
    PresetsUpToDate = "预设已是最新（{0}）。"
    PresetsUpdate = "检查新预设"
    ReqCancel = "取消"
    ReqGame = "游戏（也可以是 SIGAME 没找到的）："
    ReqIntro = "告诉 SI NEWS 要调整哪个游戏以及你想要什么。请求最多的游戏会在 SIGAME 中获得终极预设。"
    ReqMessage = "还有别的吗？（可选）"
    ReqNoGame = "请先写游戏名称。"
    ReqPreview = "将发送的内容："
    ReqSend = "发送"
    ReqSent = "请求已发送给 SI NEWS：{0}。谢谢！"
    ReqTitle = "请求 SI PRESET"
    ReqWants = "你想要什么？"
    TelemetryOff = "匿名统计 关闭。"
    TelemetryOn = "匿名统计 开启：每周一次，SI NEWS 会收到你的游戏名称以及 CPU/GPU 型号和内存（无 ID，无文件），用来选择下一批 SI PRESETS。"
    TelemetryTurnOff = "关闭"
    TelemetryTurnOn = "开启"
    TrayText = "Auto-Boost 正在后台关注你的游戏。"
    TrayTitle = "SIGAME 正在托盘中运行"
    UpdateAsk = "GitHub 上有 SIGAME {0}（当前版本 {1}）。`n`n{2}`n`n现在更新吗？你的设置、备份和预设都会保留。"
    UpdateBusy = "正在下载 SIGAME {0}..."
    UpdateDone = "SIGAME {0} 已安装。SIGAME 将重新启动。"
    UpdateFail = "更新未安装，没有任何更改：{0}"
    UpdatedTo = "SIGAME 已自动更新到 {0}。"
    WantFps = "更高 FPS"
    WantLoad = "更快加载"
    WantLowEnd = "在低配电脑上运行"
    WantStutter = "修复卡顿 / 崩溃"
    WantUltra = "超越菜单上限的画质"
    WantWide = "超宽屏 / 144 Hz 以上"
    WhatsNew = "SIGAME 已自动更新到 {0}。`n`n新功能：`n{1}"
}
$script:SIFpsText['zh-Hans'] = @{
    BtnFps = "FPS"
    FpsAutoAsk = "每次用 开始游戏 启动游戏时自动测量 FPS 吗？`n`nSIGAME 会等待游戏加载 90 秒，在没有弹窗的情况下测量 60 秒，然后显示简短通知并保存结果卡片。是 = 开启，否 = 关闭（FPS 按钮照常可用）。"
    FpsAutoDone = "{0}：平均 {1} FPS，1% low {2} FPS。"
    FpsAutoVBetter = "比上次快。"
    FpsAutoVMixed = "与上次相比有升有降。"
    FpsAutoVNoise = "与上次相比没有实际变化。"
    FpsAutoVWorse = "比上次慢：关闭游戏后，SIGAME 会询问是否撤销之后添加的预设。"
    FpsBest = "`n`n最近 {0} 次测量中的最佳：平均 {1} FPS，1% low {2} FPS（{3}）{4}"
    FpsBestSet = "，SI PRESETS：{0}"
    FpsBoundBal = "`n`n瓶颈：均衡（显卡在每帧中工作 {0}% 的时间）。"
    FpsBoundCPU = "`n`n瓶颈：CPU 或 FPS 上限（显卡只在每帧中工作 {0}% 的时间）。先检查 FPS 上限 / 垂直同步；在这里提高画质设置几乎不会降低 FPS。"
    FpsBoundGPU = "`n`n瓶颈：GPU（显卡在每帧中工作 {0}% 的时间）。要提高 FPS，请降低分辨率、阴影或超分辨率质量；CPU 调整没有帮助。"
    FpsBusy = "FPS 测量已在进行中。"
    FpsCard = "`n`n结果卡片已保存到 {0} 并已复制：用 Ctrl+V 粘贴到 Discord 或 Reddit。"
    FpsCompare = "`n`n上次测量（{0}）：平均 {1} FPS，1% low {2} FPS`n变化：平均 {3}，1% low {4}"
    FpsGetTool = "为了测量 FPS，SIGAME 会从官方 GitHub 页面下载 PresentMon（Intel，开源 MIT，1 MB）并检查其 SHA-256 指纹。`n`n现在下载吗？"
    FpsInput = "`n从输入到显示：{0} ms（中位数，来自测量期间的按键和鼠标操作）。"
    FpsKeyNoGame = "SIGAME 列表中没有正在运行的游戏。"
    FpsKeyNoTool = "请先在 SIGAME 中按一次 FPS 以获取 PresentMon。"
    FpsKeyStart = "{0}：正在测量 {1} 秒，请继续游戏。"
    FpsNoFrames = "{0} 没有帧数据：测量期间请让游戏保持在屏幕上，然后再试一次。"
    FpsNotRun = "{0} 没有运行。`n`n先启动游戏，再点击 FPS：SIGAME 会等待 {1} 秒让你回到游戏，然后在你游戏时测量 {2} 秒。"
    FpsPresets = "`n`n已启用的 SI PRESETS：{0}"
    FpsPro = "`n0.1% low：{0} FPS`n最慢帧：{1} ms`n卡顿：{2}（比中位数慢 2 倍以上的帧）"
    FpsProShort = "`n最慢帧：{0} ms`n卡顿：{1}（比中位数慢 2 倍以上的帧）"
    FpsResult = "{0}`n`n平均：{1} FPS`n1% low：{2} FPS`n（{4} 秒内 {3} 帧）"
    FpsShared = "`n`n匿名统计 开启：这些数字会和 CPU/GPU 型号一起发送给 SI NEWS（无文件，无 ID）。"
    FpsStart = "{0} 的 FPS 测量`n`n现在回到游戏正常玩。{1} 秒后开始，持续 {2} 秒；结束后 SIGAME 会显示结果。"
    FpsStatus = "正在测量 {0} 的 FPS... 回到游戏继续玩。"
    FpsStutCmp = "`n之前的卡顿：{0}，现在：{1}"
    FpsTip = "在你游戏时测量这个游戏的 FPS（60 秒）。在应用 SI PRESET 前后各测一次。"
    FpsTitle = "SIGAME FPS"
    FpsToolBad = "PresentMon 下载失败或指纹不匹配：没有运行任何东西。"
    FpsUndoAsk = "应用 SI PRESET {0} 后 FPS 下降了。`n`n现在恢复原始设置吗（撤销）？之后重启游戏再测量一次。"
    FpsUndoDone = "SI PRESET {0} 已撤销：原始设置已恢复。重启游戏再测量一次。"
    FpsVBetter = "`n`n结论：比上次测量快。"
    FpsVMixed = "`n`n结论：有升有降。平均值和 1% low 朝相反方向变化：请在游戏中的同一位置再测一次。"
    FpsVNoise = "`n`n结论：没有实际变化。SIGAME 只计算平均值或 1% low 超过 {0}% 的变化。"
    FpsVUnsteady = "`n`n结论：没有明确变化。即使在一次什么都没改的测量中，平均值也波动了 {0}%，1% low 波动了 {1}%：小于这个的差异不计。不要打开其他程序，在同一场景再测一次。"
    FpsVWorse = "`n`n结论：比上次测量慢。撤销最后一个预设或调整，然后再测一次。"
}
$script:SIGuardText['zh-Hans'] = @{
    Line = "GUARD：有 {0} 项优化被关闭了（{1}）。按 {2} 重新应用。"
    Title = "SIGAME GUARD"
}
$script:SIProText['zh-Hans'] = @{
    BtnDriver = "{0} 驱动页面"
    BtnExport = "导出配置"
    BtnImport = "导入配置"
    BtnWhatsNew = "新功能"
    BtnZip = "支持 zip"
    DriverTip = "打开 GPU 厂商的官方驱动下载页面。"
    ExportDone = "配置已保存：`n{0}"
    Gpu = "GPU：{0}  -  驱动 {1}（{2}）"
    HintBattery = "{0} 在电池供电下启动。要全速运行，请插上充电器。"
    HintPreset = "{0} 的 SI PRESET `"{1}`" 已准备好但尚未应用。打开 SIGAME > SI PRESETS。"
    ImportBad = "这个文件不是 SIGAME 配置。"
    ImportDone = "配置已导入：加速列表中有 {0} 个游戏。"
    ImportPreset = "这个配置包含 {0} 个 SI PRESETS，对应的游戏在这里找到了但尚未应用。现在应用吗？每一个都会先询问。"
    LaunchOpt = "{0} 还需要一步：启动选项 {1} 已复制。`n`n在 Steam 中：右键游戏 > 属性 > 启动选项，粘贴（Ctrl+V）。"
    NoNotes = "还没有说明：下次更新后会显示。"
    PowerAc = "电源：已接通电源。"
    PowerBat = "电源：使用电池（{0}%）。游戏前请插上充电器：很多笔记本在电池模式下会限制 CPU 和 GPU。"
    PowerNone = "电源：无电池（台式机）。"
    ProfileTip = "把你的加速列表、已应用的 SI PRESETS 和匿名统计选择存成一个文件：保存好，或在重新安装后导入。"
    Title = "电脑检查与 PRO 工具"
    VoteDown = "这个预设不适合我"
    VoteLocal = "对 {0} 的投票已保存在本地；匿名统计已关闭，所以不会发送。"
    VoteThanks = "谢谢，已发送对 {0} 的投票。"
    VoteUp = "这个预设有帮助"
    ZipDone = "已保存到桌面：`n{0}`n`n里面有 SIGAME 的报告和日志。没有密码；日志可能包含文件夹路径：分享前请检查。"
    ZipFail = "无法创建支持 zip：{0}"
    ZipTip = "把 SIGAME 的报告和日志打包成桌面上的一个 zip，可以附加到 GitHub issue。"
}
$script:SIHudTextMore['zh-Hans'] = @{
    AuditInitSub = "正在检查系统调整、网络延迟和已安装的游戏..."
    AuditInitTitle = "正在扫描电脑..."
    AuditNeedFmt = "电脑状态：需要优化（{0}% - 调整 {1}/{2}，游戏 {3}/{4}）"
    AuditOptFmt = "电脑状态：已优化 {0}%（调整 {1}/{2}，游戏 {3}/{4}）"
    AuditPartFmt = "电脑状态：部分优化（{0}% - 调整 {1}/{2}，游戏 {3}/{4}）"
    AuditSubNeedFmt = "检测到的配置：{0}。有 {1} 项优化已准备好。按 {2} 自动优化全部。"
    AuditSubOptFmt = "当前配置：{0}。电脑和游戏已调整到最佳性能。"
    AutoStartWindows = "随 Windows 启动（最小化到系统托盘并开启 Auto-Boost）"
    BadgeActive = "[已启用]"
    BadgePending = "[待处理]"
    BarGames = "游戏和 GPU 最大"
    BarKernel = "内核和系统"
    BtnAddGame = "+ 添加游戏 (.exe)"
    BtnInspect = "查看"
    BtnOptimize = "优化"
    BtnPlay = "开始游戏"
    BtnRebootNow = "立即重启"
    BtnTest = "测试"
    BtnUndo = "全部撤销"
    Card1Title = "1. 帧时间测量和已启用的内核调整"
    Card2Sub = "优化会为所有游戏应用高性能 GPU、高 CPU/IO 优先级、无全屏延迟和内存 Auto-Boost。"
    Card2Title = "2. 检测到的电脑游戏"
    Card2TitleFmt = "2. 检测到的电脑游戏（{0} 个，{1} 个已优化）"
    DiskFreeFmt = "{0}（可用 {1} GB）"
    GameNeedBadge = "[需要优化]"
    GameOptBadge = "[已优化]"
    GamesEmpty = "没有从商店自动检测到游戏。用 `"+ 添加游戏 (.exe)`" 添加任何你想要的游戏。"
    GaugePing = "PING MS"
    GaugeReactivity = "响应度 %"
    GaugeTimer = "计时器 MS"
    HeaderBackupInit = "备份：检查中..."
    HeaderRestoreInit = "还原点：检查中..."
    HealthChecking = "正在检查游戏健康状况（GPU 驱动、VBS、页面文件）..."
    HwDetecting = "正在检测硬件..."
    HwSummaryFmt = "CPU：{0}`nGPU：{1}`n内存：{2}  |  磁盘：{3}  |  配置：{4}"
    LeftHudHeader = "系统测量 // 电脑状态"
    LogHeader = "查看详细日志（日志）"
    MetricStartup = "  |  启动："
    ModeMaxFps = "最高 FPS"
    ModeSession = "仅本次会话（不写注册表）"
    ModeStreaming = "直播"
    RamDoneFmt = "RAM Panic Boost 完成：释放 +{0} MB（备用列表 + 工作集），计时器 0.5ms。"
    ReadyStatusFmt = "准备就绪。按 {0} 自动优化电脑、网络和游戏。"
    RebootBannerText = "建议重启以启用 HAGS、BCD 和 CPU 优先级 26hex。"
    RebootConfirmMsg = "现在重启 Windows 以应用所有硬件和网络优化吗？"
    RebootConfirmTitle = "重启 Windows"
    RightHudHeader = "硬件诊断和游戏模式"
    StatusStarting = "正在启动..."
    SubHeader = "CYBER-HUD 内核与电竞优化器"
    TabDashboard = "仪表盘 HUD"
    TabInspect = "透明度与反作弊"
    TabKernel = "内核与调整"
    TabRam = "释放内存"
    TrustInit = "SIGAME 安全盾：自动 JSON 备份 + 还原点 + 反作弊 100% 安全"
    UndoConfirmMsg = "从备份恢复电脑和游戏的全部原始设置吗？"
    UndoConfirmTitle = "全部撤销"
    UndoDoneMsg = "所有更改（包括 Hard/BCD 调整）都已撤销。"
}
$script:SITweakText['zh-Hans'] = @{
    GameMode = @("游戏模式", "Windows 优先处理正在运行的游戏并把资源交给它。")
    MouseAcceleration = @("鼠标加速", "关闭鼠标加速，让指针不会冲过瞄准点。")
    BackgroundApps = @("后台应用", "阻止 Microsoft Store 应用在后台运行。")
    VisualEffects = @("视觉效果", "把视觉效果设为最佳性能。")
    DeliveryOptimization = @("传递优化", "阻止 Windows 用你的网络向其他电脑发送更新。")
    Telemetry = @("遥测", "关闭 Microsoft 遥测、错误报告服务和广告 ID。")
    ActivityHistory = @("活动历史记录", "阻止 Windows 发布和上传你的活动。")
    MultiplaneOverlay = @("Multiplane Overlay", "有些显卡和 Windows 覆盖层配合不好。选择 MPO 的工作方式。")
    Widgets = @("小组件", "从任务栏移除小组件面板。撤销可恢复。")
    WindowsAI = @("Windows AI / Recall", "隐藏 AI 设置，关闭 Recall 功能和 AI 服务。")
    UltimatePerformance = @("卓越性能", "添加并启用电源计划`"卓越性能`"。笔记本上会跳过。")
    GameDVR = @("Game Bar 捕获", "关闭 Game Bar 后台录制，让游戏不会被偷偷录制。")
    HAGS = @("硬件加速 GPU 计划", "硬件加速 GPU 计划 (HAGS)。需要重启。")
    WindowedGameOptimizations = @("窗口化游戏优化", "Windows 把全屏优化也应用到窗口模式的游戏。")
    MemoryIntegrity = @("内存完整性", "内核隔离 (HVCI)。仅显示，SIGAME 不会更改它。")
    TCPAutoTuning = @("TCP 接收窗口自动调整", "让 TCP 接收窗口在几乎所有情况下都能增大。Windows 默认值是 `"normal`"。")
    DNSServer = @("DNS 服务器", "设置当前网络适配器的 DNS。先在 高级 中做 DNS 测试。")
    NetworkThrottling = @("网络限制索引", "Windows 为后台保留 10% 的网络。这项会取消这个保留。需要重启。")
    SystemResponsiveness = @("系统响应", "Windows 为后台保留 20% 的处理器。这项把它降到 10%，让游戏获得更多。需要重启。")
    TransparencyEffects = @("透明效果", "关闭窗口的透明效果，与 设置 > 个性化 > 颜色 中的选项相同。")
    HibernationOff = @("休眠", "关闭休眠并释放 hiberfil.sys 占用的空间。不建议笔记本使用。")
    TaskbarEndTask = @("任务栏结束任务", "在任务栏右键菜单中添加`"结束任务`"，一键关闭卡死的游戏。仅限 Windows 11。")
    MmcssGamesTask = @("Games 任务优先级 (MMCSS)", "为 Windows 的 Games 任务设置 High 类别、优先级 6 和高 I/O 优先级。撤销会恢复你原来的值。需要重启。")
    LongPaths = @("长文件路径 (超过 260 个字符)", "让 Windows 和支持的应用使用超过 260 个字符的路径，深层的模组和游戏文件夹不再因路径过长而失败。撤销会恢复你原来的值。")
    VerboseStatus = @("详细的启动和关机消息", "Windows 在启动、关机、登录和注销时显示正在做什么，让你看到哪一步很慢或卡住。撤销会恢复你原来的值。")
    CrashNoAutoReboot = @("崩溃后停在蓝屏", "系统崩溃后电脑停在蓝屏而不是立即重启，你可以读到指出游戏崩溃背后驱动程序的停止代码。撤销会恢复你原来的值。")
    AccessHotkeysOff = @("游戏中关闭粘滞键快捷方式", "关闭打开粘滞键 (按 SHIFT 五次)、筛选键 (按住右 SHIFT 八秒) 和切换键 (按住 NUM LOCK) 的快捷方式，游戏不会再被切回桌面。功能本身保持不变。撤销会恢复快捷方式。")
    NtfsLastAccessOff = @("关闭 NTFS 上次访问时间", "在 NTFS 驱动器上列出文件夹时，Windows 不再更新每个文件夹的上次访问时间戳，列出大型游戏和模组文件夹时写入磁盘更少。撤销会恢复你原来的值。需要重启。")
    PcieAspmOff = @("关闭 PCIe 链路节能", "将当前电源计划的 PCI Express 链接状态电源管理在接通电源和使用电池时都设为关闭，空闲的 PCIe 链路 (显卡、NVMe 硬盘) 不会进入低功耗状态。耗电更多，笔记本尤其明显。UNDO 会恢复你原来的值。")
    DiskIdleOff = @("硬盘永不关闭", "将当前电源计划的「在此时间后关闭硬盘」在接通电源和使用电池时都设为 0 = 从不，这样游戏从硬盘加载时硬盘不会停转再重新启动。耗电更多，笔记本上更明显。UNDO 恢复你原来的值。")
    CoreParkingOff = @("关闭 CPU 核心停放", "将当前电源计划的最少未停放核心数 (CPMinCores) 在接通电源和使用电池时都设为 100%：Microsoft 说明在 100% 时核心停放算法被禁用，因此所有逻辑处理器保持活动。对于有两类核心的 CPU，第二类也同样设置。耗电更多。UNDO 恢复你原来的值。")
    MinProcessorState100 = @("接通电源时最小处理器状态 100%", "接通电源时将当前电源计划的最小处理器状态设为 100%，这样游戏时 CPU 不会降到最高性能状态以下。对于有两类核心的 CPU，第二类也同样设置。电池时的值保持不变。耗电和发热更多。UNDO 恢复你原来的值。")
    BoostAggressive = @("接通电源时处理器提升模式为主动", "接通电源时将当前电源计划的处理器性能提升模式设为「主动」。Microsoft 说明在主动模式下，系统会在 CPPC 处理器上选择最大提升（启用时选择目标提升）。电池时的值保持不变。耗电和发热更多。UNDO 恢复你原来的值。")
    AhciLinkActive = @("接通电源时关闭 SATA 链路节能", "接通电源时将当前电源计划的 AHCI 链路电源管理 - HIPM/DIPM 设为「活动」：Microsoft 说明在活动模式下，通过 AHCI (SATA) 连接的硬盘和 SSD 不使用链路电源管理。电池时的值保持不变。UNDO 恢复你原来的值。")
    DeviceIdlePerformance = @("接通电源时设备空闲策略为性能", "接通电源时将当前电源计划的设备空闲策略设为「性能」：Microsoft 说明在性能模式下，由 Windows 内核电源管理器监视的设备使用性能空闲超时，而不是节能空闲超时。电池时的值保持不变。UNDO 恢复你原来的值。")
    EnergyPreferencePerformance = @("接通电源时 CPU 能耗偏好设为性能优先", "接通电源时将当前电源计划所有处理器类别的 PerfEnergyPreference 设为 0：Microsoft 说明 0 会把能耗性能偏好寄存器设为偏向性能。它作用于实现 CPPC 第 2 版并启用自主模式的系统。电池时的值保持不变。UNDO 恢复你原来的值。")
    IncreasePolicyRocket = @("接通电源时 CPU 频率直接升到最高状态", "接通电源时将当前电源计划所有处理器类别的 PerfIncreasePolicy 设为 Rocket：Microsoft 说明此值在 CPU 需要更高性能时直接选择最快的性能状态，而不是逐步提升。Microsoft 注明它不适用于启用自主性能状态的系统。电池时的值保持不变。UNDO 恢复你原来的值。")
    LatencyHintMax = @("接通电源时点击和触摸让 CPU 全速", "接通电源时将当前电源计划所有处理器类别的 PerfLatencyHint 设为 100%：Microsoft 说明延迟敏感提示由松开鼠标按键和触摸手势等事件产生，此时整个系统的性能会提升到你设定的水平。电池时的值保持不变。UNDO 恢复你原来的值。")
    DutyCyclingOff = @("接通电源时关闭 CPU 占空比调节", "接通电源时将当前电源计划的 DutyCycling 设为「已禁用」：Microsoft 说明禁用后不允许处理器占空比调节（适用于支持它的系统）。电池时的值保持不变。UNDO 恢复你原来的值。")
    WakeTimersOff = @("关闭唤醒定时器（电源计划）", "将当前电源计划的「允许使用唤醒定时器」(RTCWAKE) 在接通电源和使用电池时都设为「禁用」，计划任务将不再把电脑从睡眠中唤醒。Windows 的值: 0 = 禁用，1 = 启用，2 = 仅限重要的唤醒定时器。Microsoft 在 msched.admx 中说明: 如果操作系统的唤醒策略被明确禁用，自动维护的唤醒策略将不起作用。UNDO 恢复原来的值。")
    FastStartupOff = @("关闭快速启动", "将 HiberbootEnabled 设为 0，这是 Microsoft 说明的关闭快速启动的值，关机时不再使用快速启动。UNDO 恢复你原来的值。")
    PowerThrottlingOff = @("关闭 Power Throttling", "将 Microsoft 策略 Turn off Power Throttling 设为已启用。Microsoft 说明：启用此策略后，Power Throttling 将被关闭；禁用或未配置时，由用户控制此设置。Microsoft 将此策略列为适用于 Pro、Enterprise 和 Education 版本。UNDO 恢复你原来的值。")
    FeedbackNotificationsOff = @("不显示反馈通知", "将 Microsoft 策略 Do not show feedback notifications 设为已启用。Microsoft 说明：启用此策略后，用户将不再通过反馈中心应用看到反馈通知。UNDO 恢复你原来的值。")
    TailoredExperiencesOff = @("不使用诊断数据提供量身定制的体验", "为你的用户将 Microsoft 策略 Do not use diagnostic data for tailored experiences 设为已启用。Microsoft 说明：启用此策略后，Windows 不会使用此设备的诊断数据来自定义锁屏内容、Windows 提示、Microsoft 消费者功能或其他相关功能；提示和优惠仍会显示，但可能不那么相关。UNDO 恢复你原来的值。")
    ThirdPartySuggestionsOff = @("Windows 聚焦中不显示第三方建议", "为你的用户将 Microsoft 策略 Do not suggest third-party content in Windows spotlight 设为已启用。Microsoft 说明：此策略控制 Windows 聚焦功能（如锁屏聚焦、开始菜单中的建议应用和 Windows 提示）中来自第三方软件发布者的应用和内容建议；Microsoft 功能、应用和服务的建议仍可能出现。UNDO 恢复你原来的值。")
    SearchLocationOff = @("搜索不使用位置", "将 Microsoft 策略 Allow search and Cortana to use location 设为不允许 (0)。Microsoft 说明：此策略决定搜索和 Cortana 能否提供基于位置的结果，0 是限制最严格的值：搜索不使用位置。UNDO 恢复你原来的值。")
    RemovableDriveIndexingOff = @("不为可移动驱动器建立索引", "将 Microsoft 策略 Do not allow locations on removable drives to be added to libraries 设为已启用。Microsoft 说明：启用此策略后，可移动驱动器上的位置不能添加到库中，也不能被编入索引。UNDO 恢复你原来的值。")
    ClipboardHistoryOff = @("剪贴板历史记录关闭", "将 Microsoft 策略 Allow Clipboard History 设为不允许 (0)。Microsoft 说明：此策略决定剪贴板内容的历史记录能否存储在内存中，禁用后不允许存储历史记录；更改立即生效。Win+V 不再显示历史记录。UNDO 恢复你原来的值。")
    CrossDeviceClipboardOff = @("不在设备间同步剪贴板", "将 Microsoft 策略 Allow Clipboard synchronization across devices 设为不允许 (0)。Microsoft 说明：禁用此策略后，设备之间不能共享剪贴板内容；0 是限制最严格的值，更改立即生效。UNDO 恢复你原来的值。")
    CortanaOff = @("关闭 Cortana", "将 Microsoft 策略 Allow Cortana 设为不允许 (0)。Microsoft 说明：禁用此设置后 Cortana 将被关闭，用户仍可使用搜索在设备上查找内容。UNDO 恢复你原来的值。")
    FindMyDeviceOff = @("关闭查找我的设备", "将 Microsoft 策略 Turn On/Off Find My Device 设为不允许 (0)。Microsoft 说明：查找我的设备开启时，设备及其位置会在云中注册；关闭时不会注册，查找我的设备功能将无法使用。UNDO 恢复你原来的值。")
    BrowserSyncOff = @("不同步浏览器设置", "将 Microsoft 策略 Do not sync browser settings 设为 Disable Syncing (2)。Microsoft 说明：阻止浏览器组与此电脑同步：包含历史记录和收藏夹等信息的浏览器组不会同步，并在同步你的设置页面中关闭。UNDO 恢复你原来的值。")
    OnlineSpeechOff = @("关闭联机语音识别", "将 Microsoft 策略 Allow users to enable online speech recognition services 设为不允许 (0)。Microsoft 说明：禁用此策略后语音服务被禁用，用户无法在设置中启用；0 是限制最严格的值。UNDO 恢复你原来的值。")
    AdvertisingIdPolicyOff = @("为所有用户关闭广告 ID（策略）", "为整台电脑将 Microsoft 策略 Turn off the advertising ID 设为已启用 (1)。Microsoft 说明：启用此策略后广告 ID 被关闭，应用不能将其用于跨应用体验。普通的广告 ID tweak 只更改你的用户；这是设备策略。UNDO 恢复你原来的值。")
    SearchHighlightsOff = @("关闭搜索要点", "将 Microsoft 策略 Allow search highlights 设为关闭 (0)。Microsoft 说明：禁用此设置会关闭搜索主页以及任务栏搜索框 (Windows 10) 或开始菜单搜索框 (Windows 11) 中的搜索要点。UNDO 恢复你原来的值。")
    WebSearchResultsOff = @("Windows 搜索中不显示网页结果", "将 Microsoft 策略 Do not search the web or display web results in Search 设为不允许 (0)。Microsoft 说明：用户在搜索中查询时不会在网页上执行查询，也不会显示网页结果。UNDO 恢复你原来的值。")
    MapsAutoUpdateOff = @("不自动下载地图", "将 Microsoft 策略 Turn off Automatic Download and Update of Map Data 设为强制关闭 (0)。Microsoft 说明：禁用地图数据的自动下载和更新；可在 系统 > 离线地图 中确认。UNDO 恢复你原来的值。")
    WerPolicyOff = @("关闭 Windows 错误报告（策略）", "将 Microsoft 策略 Disable Windows Error Reporting 设为已启用 (1)。Microsoft 说明：软件停止工作或失败时不会收集报告或将其发送给 Microsoft，并且控制面板的安全和维护中不提供解决方案信息。UNDO 恢复你原来的值。")
    WerAdditionalDataOff = @("错误报告不发送附加数据", "将 Microsoft 策略 Do not send additional data 设为已启用 (1)。Microsoft 说明：Microsoft 针对 Windows 错误报告提出的任何附加数据请求都会被自动拒绝，且不通知用户。UNDO 恢复你原来的值。")
    TileNotificationsOff = @("关闭动态磁贴通知", "为你的用户将 Microsoft 策略 Turn off tile notifications 设为已启用 (1)。Microsoft 说明：应用和系统功能无法更新开始屏幕中的磁贴和磁贴徽章；无需重启。UNDO 恢复你原来的值。")
    LinguisticDataOff = @("不向 Microsoft 发送墨迹和键入数据", "将 Microsoft 策略 Improve inking and typing recognition 设为不允许 (0)。Microsoft 说明：此策略控制是否向 Microsoft 发送墨迹和键入数据，以改进 Windows 上应用和服务的语言识别和建议功能。UNDO 恢复你原来的值。")
    GameDvrPolicyOff = @("为所有用户关闭游戏录制（策略）", "为整台电脑将 Microsoft 策略 Enables or disables Windows Game Recording and Broadcasting 设为不允许 (0)。Microsoft 说明：禁用此设置后不允许 Windows 游戏录制。普通的 Game DVR tweak 只更改你的用户；这是设备策略。UNDO 恢复你原来的值。")
    FontProvidersOff = @("不在线下载字体", "将 Microsoft 策略 Enable Font Providers 设为不允许 (0)。Microsoft 说明：不会连接 fs.microsoft.com，只能使用本地安装的字体。重启后（或重启 FontCache 服务后）生效。UNDO 恢复你原来的值。")
    PhoneLinkOff = @("关闭手机与电脑链接", "将 Microsoft 策略 Phone-PC linking on this device 设为不链接 (0)。Microsoft 说明：设备不允许链接到手机，会从任何已链接手机的设备列表中移除自己，并且无法参与在电脑上继续体验。重启后生效。UNDO 恢复你原来的值。")
    SpeechModelUpdateOff = @("不在后台下载语音模型", "将 Microsoft 策略 Allow automatic update of Speech Data 设为不允许 (0)。Microsoft 说明：启用时（默认）设备会定期检查更新的语音识别和语音合成模型，并通过 BITS 从 Microsoft 服务下载；0 会停止这些更新。UNDO 恢复你原来的值。")
    NotificationMirroringOff = @("关闭通知镜像", "为你的用户将 Microsoft 策略 Turn off notification mirroring 设为已启用 (1)。Microsoft 说明：应用和系统的通知不会镜像到你的其他设备；无需重启。UNDO 恢复你原来的值。")
    WiFiSenseOff = @("不自动连接建议的开放热点", "将 Microsoft 策略 Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services 设为不允许 (0)。Microsoft 说明：连接到建议的开放热点、连接到联系人共享的网络和启用付费服务会被关闭，用户无法启用。UNDO 恢复你原来的值。")
    InkSuggestedAppsOff = @("Windows Ink 工作区中不显示建议的应用", "将 Microsoft 策略 Allow suggested apps in Windows Ink Workspace 设为不允许 (0)。Microsoft 记录的值为 0 不允许，1（默认）允许。UNDO 恢复你原来的值。")
    CortanaAboveLockOff = @("锁屏时不使用 Cortana 语音", "将 Microsoft 策略 Allow Cortana above lock screen 设为不允许 (0)。Microsoft 说明：禁用后，用户需要先解锁系统才能用语音与 Cortana 交互。UNDO 恢复你原来的值。")
    PeopleBarOff = @("关闭人脉栏", "为你的用户将 Microsoft 策略 Remove the People Bar from the taskbar 设为已启用 (1)。Microsoft 说明：任务栏上的人脉图标被移除，任务栏设置中的对应开关也被移除，用户无法将联系人固定到任务栏。UNDO 恢复你原来的值。")
    DriverUpdatesOff = @("从 Windows 更新中排除驱动程序（策略）", "为整台电脑将 Microsoft 策略 Do not include drivers with Windows Updates 设为已启用 (1)。Microsoft 说明：启用后，Windows 质量更新不包含驱动程序。Microsoft 列出的适用版本为 Pro、Enterprise、Education（不含 Home）。适合自己从厂商安装显卡驱动的情况。UNDO 会恢复你原来的值。")
    RecallSnapshotsOff = @("不保存 Recall 快照（策略）", "为整台电脑将 Microsoft 策略 Turn off saving snapshots for use with Recall 设为 1。Microsoft 说明：设为 1 时不保存 Recall 快照。Microsoft 列出的适用范围为 Pro、Enterprise、Education（不含 Home），Windows 11 24H2 且安装 KB5055627 及更高版本。Windows AI / Recall 调整用于隐藏 AI 设置；这一项是文档化的设备策略。UNDO 会恢复你原来的值。")
    WidgetsPolicyOff = @("整台电脑关闭小组件（策略）", "为整台电脑将 Microsoft 策略 Allow widgets 设为 0（不允许）。Microsoft 说明：它适用于整个小组件体验，包括任务栏上的内容。Microsoft 列出的适用范围为 Pro、Enterprise、Education（不含 Home），Windows 11。Widgets 调整只为你的用户隐藏按钮；这一项是文档化的设备策略。UNDO 会恢复你原来的值。")
    SearchBoxHistoryOff = @("文件资源管理器搜索不保留历史（策略）", "为你的用户将 Microsoft 策略 Turn off display of recent search entries in the File Explorer search box 设为已启用 (1)。Microsoft 说明：文件资源管理器在你于搜索框输入时不再显示建议，也不会把搜索框中的内容保存到注册表。Microsoft 列出的适用版本为 Pro、Enterprise、Education（不含 Home）。UNDO 会恢复你原来的值。")
    BackgroundAppsPolicyOff = @("禁止 Windows 应用在后台运行（策略）", "为整台电脑将 Microsoft 策略 Let Windows apps run in the background 设为 Force Deny (2)。Microsoft 将 2 说明为最严格的值，并警告这可能使 Windows 应用的短信、电子邮件和语音邮件通知停止。Microsoft 列出的适用版本为 Pro、Enterprise、Education（不含 Home）。后台应用调整只改变你的用户设置；这一项是文档化的设备策略。UNDO 会恢复你原来的值。")
    CloudSearchOff = @("Windows 搜索不使用云端来源（策略）", "为整台电脑将 Microsoft 策略 Allow Cloud Search 设为 0（不允许）。Microsoft 说明：此策略决定搜索能否搜索 OneDrive 和 SharePoint 等云端来源。Microsoft 列出的适用版本为 Pro、Enterprise、Education（不含 Home）。UNDO 会恢复你原来的值。")
    IndexerBatteryPause = @("使用电池时暂停索引（策略）", "为整台电脑将 Microsoft 组策略 Prevent indexing when running on battery power to conserve energy 设为已启用 (1)。Microsoft 在 Search.admx 中说明：启用后，只要电脑使用电池供电，索引器就会暂停；默认为禁用。适用于笔记本电脑。UNDO 会恢复你原来的值。")
    NoAutoRebootLoggedOn = @("用户登录时更新不自动重启（策略）", "为整台电脑将 Microsoft 组策略 NoAutoRebootWithLoggedOnUsers 设为已启用 (1)。Microsoft 在 WindowsUpdate.admx 中说明：启用后，只要有用户登录，自动更新在计划安装期间不会自动重启电脑，而是通知用户重启。Microsoft 表示它仅在自动更新设为计划安装 (Configure Automatic Updates) 时适用，否则无效。UNDO 会恢复你原来的值。")
    AccountNotifStartOff = @("关闭「开始」中的帐户通知（策略）", "为你的用户将 Microsoft 策略 Turn off account notifications in Start (DisableAccountNotifications) 设为 1。Microsoft 说明：启用后，Windows 不会向「开始」中的用户磁贴发送与帐户相关的通知，适用于 Microsoft 帐户和本地用户。Microsoft 列出的适用版本为 Windows 11 24H2 及更高版本的 Pro、Enterprise、Education（不含 Home）。UNDO 会恢复你原来的值。")
    SettingsOnlineTipsOff = @("设置中不获取联机提示（策略）", "为整台电脑将 Microsoft 组策略 Allow Online Tips (AllowOnlineTips) 设为已禁用 (0)。Microsoft 在 ControlPanel.admx 中说明：禁用后，设置应用不会联系 Microsoft 内容服务来获取提示和帮助内容。UNDO 会恢复你原来的值。")
    NewsFeedsPolicyOff = @("关闭任务栏上的资讯和兴趣（Windows 10 策略）", "为整台电脑将 Microsoft 组策略 EnableFeeds（任务栏上的资讯和兴趣）设为已禁用 (0)。Microsoft 在 Feeds.admx 中说明：此策略决定设备上是否允许资讯和兴趣。这是 Windows 10 任务栏的资讯源；Windows 11 由小组件策略调整负责。UNDO 会恢复你原来的值。")
    LockScreenToastsOff = @("关闭锁屏上的 Toast 通知（策略）", "为你的用户将 Microsoft 组策略 NoToastApplicationNotificationOnLockScreen 设为已启用 (1)。Microsoft 在 WPN.admx 中说明：启用后，应用无法在锁屏上显示 Toast 通知，且无需重启计算机或服务。UNDO 会恢复你原来的值。")
    CloudNotificationsOff = @("通知不使用网络（WNS，策略）", "为整台电脑将 Microsoft 组策略 NoCloudApplicationNotification 设为已启用 (1)。Microsoft 在 WPN.admx 中说明：它会关闭 Windows 与 Windows 推送通知服务 (WNS) 之间的连接；应用和系统功能无法通过 WNS 或通知轮询 API 从网络接收通知，应用也无法轮询其服务来更新磁贴。电脑上运行的应用通过本地 API 调用发出的通知仍然有效。无需重启。注意：Store 应用的推送通知会停止。UNDO 会恢复你原来的值。")
    AppTelemetryOff = @("关闭应用程序遥测（策略）", "为整台电脑设置 Microsoft 组策略「关闭应用程序遥测」(AITEnable = 0)。Microsoft 在 AppCompat.admx 中说明：应用程序遥测是一种跟踪应用对特定 Windows 系统组件匿名使用情况的机制，此策略会停止收集这些使用数据。它对之后启动的应用生效；Microsoft 表示需重启电脑才能对所有应用停止。UNDO 会恢复你原来的值。")
    StepsRecorderOff = @("关闭步骤记录器（策略）", "为整台电脑设置 Microsoft 组策略「关闭步骤记录器」(DisableUAR = 1)。Microsoft 在 AppCompat.admx 中说明：步骤记录器会记录用户执行的步骤，包括键盘和鼠标输入、用户界面数据和屏幕截图，这些数据可供 Windows 错误报告等反馈系统使用；启用此策略后，步骤记录器被禁用。UNDO 会恢复你原来的值。")
    CeipOff = @("关闭客户体验改善计划（策略）", "为整台电脑设置 Microsoft 组策略「关闭 Windows 客户体验改善计划」(CEIPEnable = 0)。Microsoft 在 ICM.admx 中说明：该计划会收集硬件配置以及软件和服务使用方式的信息，以发现趋势和使用模式；启用此策略后，所有用户都退出该计划。AppCompat.admx 也说明，该计划关闭时应用程序遥测也会关闭。UNDO 会恢复你原来的值。")
    AutoPlayOffAllDrives = @("在所有驱动器上关闭自动播放（策略）", "为整台电脑将 Microsoft 组策略「关闭自动播放」设为「所有驱动器」(NoDriveTypeAutoRun = 255)。Microsoft 在 AutoPlay.admx 中说明：插入介质后自动播放会立即开始读取驱动器，因此程序安装文件和音乐或音频介质会马上启动；此策略可在可移动驱动器和 CD-ROM 驱动器或所有驱动器上关闭自动播放，本调整使用「所有驱动器」。它无法在默认关闭自动播放的驱动器上开启它。UNDO 会恢复你原来的值。")
    AutorunCommandsOff = @("从不运行 AutoRun 命令（策略）", "为整台电脑将 Microsoft 组策略「设置 AutoRun 的默认行为」设为「不执行任何 AutoRun 命令」(NoAutorun = 1)。Microsoft 在 AutoPlay.admx 中说明：AutoRun 命令通常保存在 autorun.inf 文件中，会启动安装程序或其他例程；在用户不知情时执行代码是安全问题，从 Windows Vista 起默认会询问用户。此选项会完全关闭 AutoRun 命令。UNDO 会恢复你原来的值。")
    HandwritingSharingOff = @("从不共享手写样本（策略）", "为整台电脑设置 Microsoft 组策略「关闭手写个性化数据共享」(PreventHandwritingDataSharing = 1)。Microsoft 在 ShapeCollector.admx 中说明：手写识别个性化工具让 Tablet PC 用户通过提供手写样本使识别适应自己的书写风格；该工具可选择与 Microsoft 共享这些样本，并通过安全连接向 Microsoft 发送报告；启用此策略后，用户无法选择与 Microsoft 共享样本。UNDO 会恢复你原来的值。")
    HandwritingErrorReportsOff = @("关闭手写识别错误报告（策略）", "为整台电脑设置 Microsoft 组策略「关闭手写识别错误报告」(PreventHandwritingErrorReports = 1)。Microsoft 在 InkWatson.admx 中说明：此工具让用户报告在 Tablet PC 输入面板中发现的错误，会生成错误报告并通过安全连接发送给 Microsoft；启用此策略后，用户无法启动该工具，也无法向 Microsoft 发送错误报告。UNDO 会恢复你原来的值。")
    WebWizardDownloadOff = @("不为 Web 向导下载提供商（策略）", "为整台电脑设置 Microsoft 组策略「关闭 Web 发布和联机订购向导的 Internet 下载」(NoWebServices = 1)。Microsoft 在 ICM.admx 中说明：这些向导让用户选择联机存储和照片打印等服务公司；默认情况下 Windows 会显示从 Windows 网站下载的提供商以及注册表中的提供商；启用此策略后 Windows 不下载提供商，只显示本地注册表中缓存的服务提供商。UNDO 会恢复你原来的值。")
    WebWizardTasksOff = @("关闭「订购照片」和「发布到 Web」任务（策略）", "为整台电脑设置两项 Microsoft 组策略：「关闭图片的订购照片任务」(NoOnlinePrintsWizard = 1) 和「关闭文件和文件夹的发布到 Web 任务」(NoPublishingWizard = 1)。Microsoft 在 ICM.admx 中说明：联机照片订购向导和 Web 发布向导会下载提供商列表，让用户订购照片或将内容发布到 Web；启用这些策略后，这些任务会从 Windows 文件夹中移除。UNDO 会恢复你原来的值。")
    LockScreenCameraOff = @("锁屏上不使用相机（策略）", "为整台电脑设置 Microsoft 组策略「阻止启用锁屏相机」(NoLockScreenCamera = 1)。Microsoft 在 ControlPanelDisplay.admx 中说明：默认情况下用户可以启用在锁屏上调用可用相机；启用此策略后，电脑设置中的锁屏相机开关被禁用，且无法在锁屏上调用相机。UNDO 会恢复你原来的值。")
    LockScreenSlideshowOff = @("锁屏上不放映幻灯片（策略）", "为整台电脑设置 Microsoft 组策略「阻止启用锁屏幻灯片放映」(NoLockScreenSlideshow = 1)。Microsoft 在 ControlPanelDisplay.admx 中说明：默认情况下用户可以启用在锁定电脑后运行的幻灯片放映；启用此策略后，用户无法在电脑设置中修改幻灯片放映设置，且不会启动任何幻灯片放映。UNDO 会恢复你原来的值。")
    StoreOpenWithOff = @("「打开方式」中不在 Store 中查找（策略）", "为整台电脑设置 Microsoft 组策略「关闭对 Store 的访问」(NoUseStoreOpenWith = 1)。Microsoft 在 ICM.admx 中说明：当用户打开未与电脑上任何应用关联的文件类型或协议时，可以选择本地应用或使用 Store 服务查找应用；启用此策略后，「打开方式」对话框中的「在 Store 中查找应用」项会被移除。UNDO 会恢复你原来的值。")
    HttpPrintingOff = @("不通过 HTTP 打印（策略）", "为整台电脑设置 Microsoft 组策略「关闭通过 HTTP 打印」(DisableHTTPPrinting = 1)。Microsoft 在 ICM.admx 中说明：通过 HTTP 打印可让客户端打印到 Intranet 和 Internet 上的打印机；此策略只影响客户端，启用后客户端无法通过 HTTP 打印到 Internet 打印机。UNDO 会恢复你原来的值。")
    WebPnPDownloadOff = @("不通过 HTTP 下载打印驱动程序（策略）", "为整台电脑设置 Microsoft 组策略「关闭通过 HTTP 下载打印驱动程序」(DisableWebPnPDownload = 1)。Microsoft 在 ICM.admx 中说明：此策略指定客户端能否通过 HTTP 下载打印驱动程序包；它只禁止下载本地尚未安装的驱动程序，不会阻止通过 HTTP 打印；启用后无法通过 HTTP 下载打印驱动程序。UNDO 会恢复你原来的值。")
    EventViewerLinksOff = @("事件查看器中不使用 Events.asp 链接（策略）", "为整台电脑设置 Microsoft 组策略「关闭事件查看器 Events.asp 链接」(MicrosoftEventVwrDisableLinks = 1)。Microsoft 在 ICM.admx 中说明：事件查看器通常会把 HTTP(S) URL 变成超链接，并为 Microsoft 组件创建的事件添加「详细信息」链接，该链接会把事件信息发送给 Microsoft；使用此策略后，事件描述中的超链接不会激活，也不会显示「详细信息」文字。UNDO 会恢复你原来的值。")
    StartRecentlyAddedOff = @("「开始」中不显示「最近添加」列表（策略）", "为整台电脑设置 Microsoft 组策略「从「开始」菜单中删除「最近添加」列表」(HideRecentlyAddedApps = 1)。Microsoft 在 StartMenu.admx 中说明：使用此策略后，「开始」菜单不会显示最近安装的应用的「最近添加」列表，「设置」中的相应选项也会被禁用。UNDO 会恢复你原来的值。")
    StartMostUsedOff = @("「开始」中不显示「最常用」列表（策略）", "为整台电脑把 Microsoft 组策略「显示或隐藏「开始」菜单中的「最常用」列表」设为「隐藏」(ShowOrHideMostUsedApps = 2)。Microsoft 在 StartMenu.admx 中说明：「隐藏」会强制隐藏「开始」中的「最常用」列表，与用户设置无关，用户也无法在「设置」应用中重新显示它。UNDO 会恢复你原来的值。")
    NewAppAlertOff = @("不显示「已安装新应用」通知（策略）", "为整台电脑设置 Microsoft 组策略「不显示「已安装新应用程序」通知」(NoNewAppAlert = 1)。Microsoft 在 WindowsExplorer.admx 中说明：此策略会删除针对文件类型（例如 *.txt）或协议（例如 http:）的新应用关联通知；启用后，即使新安装的应用可以处理所打开的文件类型或协议，也不会显示通知。UNDO 会恢复你原来的值。")
    RecentDocsHistoryOff = @("不保留最近文档历史记录（策略）", "为整台电脑设置 Microsoft 组策略「不保留最近打开文档的历史记录」(NoRecentDocsHistory = 1)。Microsoft 在 StartMenu.admx 中说明：Windows 和 Windows 程序不会为打开的文档创建快捷方式，已有的会保留但不显示；「最近使用的项目」菜单会被清空，Windows 程序不在「文件」菜单底部显示快捷方式，「开始」和任务栏的跳转列表也不显示最近或经常使用的文件、文件夹或网站。UNDO 会恢复你原来的值。")
    CrossDeviceOff = @("不使用跨设备体验（策略）", "为整台电脑把 Microsoft 组策略「在此设备上继续体验」设为「已禁用」(EnableCdp = 0)。Microsoft 在 GroupPolicy.admx 中说明：禁用此策略后，此 Windows 设备无法被其他设备发现，也无法参与跨设备体验；此策略的更改在重启后生效。UNDO 会恢复你原来的值。")
    LogonClearBackground = @("清晰显示登录背景（策略）", "为整台电脑设置 Microsoft 组策略「显示清晰的登录背景」(DisableAcrylicBackgroundOnLogon = 1)。Microsoft 在 Logon.admx 中说明：此策略关闭登录背景图像上的毛玻璃（亚克力）模糊效果，图像将不带模糊显示。UNDO 会恢复你原来的值。")
    InventoryCollectorOff = @("不使用清单收集器（策略）", "为整台电脑设置 Microsoft 组策略「关闭清单收集器」(DisableInventory = 1)。Microsoft 在 AppCompat.admx 中说明：清单收集器会记录系统上的应用、文件、设备和驱动程序，并将信息发送给 Microsoft 以帮助诊断兼容性问题；启用此策略后它会被关闭，不再发送数据，通过程序兼容性助手收集安装数据的功能也会被禁用。如果客户体验改善计划已关闭，此策略不起作用。UNDO 会恢复你原来的值。")
    ProgramCompatAssistantOff = @("不使用程序兼容性助手（策略）", "为整台电脑设置 Microsoft 组策略「关闭程序兼容性助手」(DisablePCA = 1)。Microsoft 在 AppCompat.admx 中说明：PCA 会监视你运行的应用，检测到可能的兼容性问题时给出推荐的解决方案；启用此策略后 PCA 会被关闭，你将不再收到已知兼容性问题的解决方案。Microsoft 写道，关闭它对需要更好性能且已了解应用兼容性问题的管理员可能有用。UNDO 会恢复你原来的值。")
    SettingSyncOff = @("不同步设置（策略）", "为整台电脑把 Microsoft 组策略「不同步」设为「已启用」(DisableSettingSync = 2)，并且不勾选「允许用户启用同步」(DisableSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：这会阻止与此电脑之间的同步，「同步你的设置」被关闭并禁用，电脑上不会同步任何设置组。UNDO 会恢复你原来的值。")
    OneSettingsOff = @("不下载 OneSettings（策略）", "为整台电脑设置 Microsoft 组策略「禁用 OneSettings 下载」(DisableOneSettingsDownloads = 1)。Microsoft 在 DataCollection.admx 中说明：启用此策略后，Windows 不会尝试连接 OneSettings 服务；禁用或未配置时，Windows 会定期连接 OneSettings 服务以下载配置设置。UNDO 会恢复你原来的值。")
    WerLoggingOff = @("不在事件日志中记录 Windows 错误报告（策略）", "为整台电脑设置 Microsoft 组策略「禁用日志记录」(LoggingDisabled = 1)。Microsoft 在 ErrorReporting.admx 中说明：启用此策略后，Windows 错误报告事件不会记录到系统事件日志中；禁用或未配置时，Windows 错误报告的事件和错误会像其他 Windows 程序一样记录到系统事件日志中。注意：WER 崩溃记录将不再显示在事件查看器中。UNDO 会恢复你原来的值。")
    PcLocationOff = @("关闭位置（策略）", "为整台电脑设置 Microsoft 组策略「关闭位置」(DisableLocation = 1)。Microsoft 在 Sensors.admx 中说明：启用此策略后，位置功能被关闭，此电脑上的所有程序都无法使用其位置信息；禁用或未配置时，不会阻止任何程序使用位置信息。注意：需要你位置的应用（地图、按位置的天气、查找我的设备）将无法再获取位置。UNDO 会恢复你原来的值。")
    HelpFeedbackOff = @("不使用帮助反馈计划（策略）", "为你的用户设置两项 Microsoft 组策略：「关闭帮助体验改善计划」(NoImplicitFeedback = 1) 和「关闭帮助评分」(NoExplicitFeedback = 1)。Microsoft 在 HelpAndSupport.admx 中说明：帮助体验改善计划会收集客户如何使用 Windows 帮助的信息，以便 Microsoft 改进帮助；启用此策略后用户无法参与。关闭评分后，帮助内容中不会添加评分控件。UNDO 会恢复你原来的值。")
    BalloonAdsOff = @("不显示功能广告气球（策略）", "为你的用户设置 Microsoft 组策略「关闭功能广告气球通知」(NoBalloonFeatureAdvertisements = 1)。Microsoft 在 Taskbar.admx 中说明：启用此策略后，某些标记为功能广告的通知气球不会显示；禁用或未配置时，会显示功能广告气球。UNDO 会恢复你原来的值。")
    NewHardwareBalloonsOff = @("不显示「找到新硬件」气球（策略）", "为整台电脑设置 Microsoft 组策略「在设备安装期间关闭『找到新硬件』气球」(DisableBalloonTips = 1)。Microsoft 在 DeviceSetup.admx 中说明：启用此策略后，安装设备时不会显示「找到新硬件」气球；禁用或未配置时，除非设备驱动程序禁止，安装期间会显示这些气球。设备仍照常安装。UNDO 会恢复你原来的值。")
    TelemetryNoticeOff = @("不显示遥测更改通知（策略）", "为整台电脑将 Microsoft 组策略「配置遥测选择加入更改通知」设为「禁用遥测更改通知」(DisableTelemetryOptInChangeNotification = 1)。Microsoft 在 DataCollection.admx 中说明：此策略控制设备是否在首次登录或设置发生更改时显示遥测级别通知；设为禁用后不再显示这些通知；设为启用或未配置时，会在首次登录和设置更改时显示。只改变通知，不改变遥测级别。UNDO 会恢复你原来的值。")
    AppDiagnosticInfoOff = @("应用不能读取其他应用的诊断信息（策略）", "为整台电脑将 Microsoft 组策略「允许 Windows 应用访问有关其他应用的诊断信息」设为「强制拒绝」(LetAppsGetDiagnosticInfo = 2)。Microsoft 在 AppPrivacy.admx 中说明：此策略指定 Windows 应用能否获取其他 Windows 应用的诊断信息（包括用户名）；设为强制拒绝后应用无法获取，用户也不能在「设置 > 隐私」中更改；禁用或未配置时由用户在「设置 > 隐私」中决定。已打开的应用在重启应用或电脑后生效。UNDO 会恢复你原来的值。")
    AppNotificationAccessOff = @("应用不能访问你的通知（策略）", "为整台电脑将 Microsoft 组策略「允许 Windows 应用访问通知」设为「强制拒绝」(LetAppsAccessNotifications = 2)。Microsoft 在 AppPrivacy.admx 中说明：此策略指定 Windows 应用能否访问通知；设为强制拒绝后应用无法访问，用户也不能在「设置 > 隐私」中更改；禁用或未配置时由用户在「设置 > 隐私」中决定。已打开的应用在重启应用或电脑后生效。读取你通知的应用会失去此访问权限。UNDO 会恢复你原来的值。")
    CopilotPolicyOff = @("不使用 Windows Copilot（策略）", "为你的用户设置 Microsoft 组策略「关闭 Windows Copilot」(TurnOffWindowsCopilot = 1)。Microsoft 在 WindowsCopilot.admx 中说明：启用此策略后，用户无法使用 Copilot，Copilot 图标也不会出现在任务栏上；禁用或未配置时，用户可以在 Copilot 可用时使用它。UNDO 会恢复你原来的值。")
    AppUnpairedDevicesOff = @("应用不能与未配对设备通信（策略）", "为整台电脑将 Microsoft 组策略「允许 Windows 应用与未配对的设备通信」设为「强制拒绝」(LetAppsSyncWithDevices = 2)。Microsoft 在 AppPrivacy.admx 中说明：此策略指定 Windows 应用能否与未配对的无线设备通信；设为强制拒绝后应用无法通信，用户也不能更改；禁用或未配置时由用户在「设置 > 隐私」中决定。已打开的应用在重启应用或电脑后生效。UNDO 会恢复你原来的值。")
    MtpAutoplayOff = @("手机和相机不自动播放（策略）", "为整台电脑设置 Microsoft 组策略「不允许非卷设备的自动播放」(NoAutoplayfornonVolume = 1)。Microsoft 在 AutoPlay.admx 中说明：启用此策略后，相机或手机等 MTP 设备不允许自动播放；禁用或未配置时，非卷设备启用自动播放。UNDO 会恢复你原来的值。")
    StorePinOff = @("不在任务栏固定 Store（策略）", "为你的用户设置 Microsoft 组策略「不允许将 Store 应用固定到任务栏」(NoPinningStoreToTaskbar = 1)。Microsoft 在 Taskbar.admx 中说明：启用此策略后，用户无法将 Store 应用固定到任务栏；如果已经固定，会在下次登录时从任务栏移除；禁用或未配置时，用户可以固定它。UNDO 会恢复你原来的值。")
    AllBalloonsOff = @("不显示气球通知（策略）", "为你的用户设置 Microsoft 组策略「关闭所有气球通知」(TaskbarNoNotification = 1)。Microsoft 在 Taskbar.admx 中说明：启用此策略后，不会向用户显示任何通知气球；禁用或未配置时，会向用户显示通知气球。UNDO 会恢复你原来的值。")
    SpiAnimationsOff = @("无窗口和控件动画（策略）", "为你的用户设置 Microsoft 组策略「关闭常用控件和窗口动画」(TurnOffSPIAnimations = 1)。Microsoft 在 Explorer.admx 中说明：此策略类似于计算机用户可直接使用的设置；禁用动画可以提高某些视觉障碍用户的可用性，并在某些情况下提高性能和电池使用时间。UNDO 会恢复你原来的值。")
    BgMotionAppsOff = @("后台应用无法读取你的动作（策略）", "为整台电脑将 Microsoft 组策略「允许 Windows 应用在后台运行时访问用户动作」设为「强制拒绝」(LetAppsAccessBackgroundSpatialPerception = 2)。Microsoft 在 AppPrivacy.admx 中说明：此策略指定 Windows 应用在后台运行时是否可以访问用户的头部和手部动作、运动控制器以及其他可跟踪对象。UNDO 会恢复你原来的值。")
    MeteredSyncOff = @("按流量计费的连接上不同步设置（策略）", "为整台电脑设置 Microsoft 组策略「不在按流量计费的连接上同步」(DisableSyncOnPaidNetwork = 1)。Microsoft 在 SettingSync.admx 中说明：在按流量计费的 Internet 连接上，阻止与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「在按流量计费的连接上同步你的设置」。UNDO 会恢复你原来的值。")
    PasswordSyncOff = @("不同步密码（策略）", "为整台电脑将 Microsoft 组策略「不同步密码」设为已启用 (DisableCredentialsSettingSync = 2)，并且不勾选「允许用户打开密码同步」(DisableCredentialsSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：阻止「密码」组与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「密码」组。UNDO 会恢复你原来的值。")
    WinSettingsSyncOff = @("不同步其他 Windows 设置（策略）", "为整台电脑将 Microsoft 组策略「不同步其他 Windows 设置」设为已启用 (DisableWindowsSettingSync = 2)，并且不勾选「允许用户打开其他 Windows 设置同步」(DisableWindowsSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：阻止「其他 Windows 设置」组与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「其他 Windows 设置」。UNDO 会恢复你原来的值。")
    AppSettingsSyncOff = @("不同步应用设置（策略）", "为整台电脑将 Microsoft 组策略「不同步应用设置」设为已启用 (DisableApplicationSettingSync = 2)，并且不勾选「允许用户打开应用设置同步」(DisableApplicationSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：阻止「应用设置」组与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「应用设置」。UNDO 会恢复你原来的值。")
    ThemeSyncOff = @("不同步桌面个性化（策略）", "为整台电脑将 Microsoft 组策略「不同步桌面个性化」设为已启用 (DisableDesktopThemeSettingSync = 2)，并且不勾选「允许用户打开桌面个性化同步」(DisableDesktopThemeSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：阻止「桌面个性化」组与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「桌面个性化」。UNDO 会恢复你原来的值。")
    PersonalizeSyncOff = @("不同步个性化（策略）", "为整台电脑将 Microsoft 组策略「不同步个性化」设为已启用 (DisablePersonalizationSettingSync = 2)，并且不勾选「允许用户打开个性化同步」(DisablePersonalizationSettingSyncUserOverride = 1)。Microsoft 在 SettingSync.admx 中说明：阻止「个性化」组与此电脑之间的同步；这会关闭并禁用电脑设置中「同步你的设置」页面上的「个性化」。UNDO 会恢复你原来的值。")
    RestartNotifOff = @("不显示更新自动重启通知（策略）", "为整台电脑设置 Microsoft 组策略「关闭更新安装的自动重启通知」(SetAutoRestartNotificationDisable = 1)。Microsoft 在 WindowsUpdate.admx 中说明：此策略控制用户是否接收更新安装的自动重启通知（包括提醒通知和警告通知），启用后会禁用所有自动重启通知。UNDO 会恢复你原来的值。")
    AppUsageTrackOff = @("不跟踪应用使用情况（策略）", "为你的用户设置 Microsoft 组策略「关闭应用使用情况跟踪」(DisableMFUTracking = 1)。Microsoft 在 EdgeUI.admx 中说明：此策略阻止 Windows 继续跟踪最常使用和搜索的应用；启用后，应用会在搜索结果、搜索和共享窗格以及选取器的应用下拉列表中按字母顺序排列。禁用或未配置时，Windows 会跟踪最常使用的应用，并将它们显示在顶部。UNDO 会恢复你原来的值。")
    NotifCenterOff = @("任务栏中不显示操作中心和通知（策略）", "为你的用户设置 Microsoft 组策略「删除通知和操作中心」(DisableNotificationCenter = 1)。Microsoft 在 Taskbar.admx 中说明：此策略从任务栏的通知区域中删除操作中心和通知；启用后，通知区域中不显示操作中心和通知，用户可以在通知出现时阅读，但无法查看错过的通知。禁用或未配置时，通知以及安全和维护会显示在任务栏上。此策略需要重新启动才能生效。UNDO 会恢复你原来的值。")
    DiagViewerOff = @("不使用诊断数据查看器（策略）", "为整台电脑设置 Microsoft 组策略「禁用诊断数据查看器」(DisableDiagnosticDataViewer = 1)。Microsoft 在 DataCollection.admx 中说明：此策略控制用户能否在「诊断和反馈」设置页面中启用并启动诊断数据查看器；启用后，设置页面中不会启用诊断数据查看器，并阻止查看器显示 Microsoft 从设备收集的诊断数据。禁用或未配置时，设置页面中会启用诊断数据查看器。UNDO 会恢复你原来的值。")
    DwmAnimOff = @("不使用窗口动画（DWM 策略）", "为你的用户设置 Microsoft 组策略「不允许窗口动画」(DisallowAnimations = 1)。Microsoft 在 DWM.admx 中说明：此策略控制窗口动画的外观，例如还原、最小化和最大化窗口时的动画；启用后，窗口动画将被关闭。禁用或未配置时，窗口动画将打开。更改此策略需要注销才能生效。UNDO 会恢复你原来的值。")
    LockAppNotifOff = @("锁屏上不显示应用通知（策略）", "为整台电脑设置 Microsoft 组策略「关闭锁屏上的应用通知」(DisableLockScreenAppNotifications = 1)。Microsoft 在 Logon.admx 中说明：此策略可阻止应用通知出现在锁屏上；启用后，锁屏上不显示任何应用通知。禁用或未配置时，用户可以选择哪些应用在锁屏上显示通知。UNDO 会恢复你原来的值。")
    CloudContentOff = @("不使用云优化内容（策略）", "为整台电脑设置 Microsoft 组策略「关闭云优化内容」(DisableCloudOptimizedContent = 1)。Microsoft 在 CloudContent.admx 中说明：此策略可在所有 Windows 体验中关闭云优化内容；启用后，使用云优化内容客户端组件的 Windows 体验将改为显示默认的回退内容。禁用或未配置时，Windows 体验可以使用云优化内容。UNDO 会恢复你原来的值。")
    AcctStateContentOff = @("不使用云使用者帐户状态内容（策略）", "为整台电脑设置 Microsoft 组策略「关闭云使用者帐户状态内容」(DisableConsumerAccountStateContent = 1)。Microsoft 在 CloudContent.admx 中说明：此策略可在所有 Windows 体验中关闭云使用者帐户状态内容；启用后，使用云使用者帐户状态内容客户端组件的 Windows 体验将显示默认的回退内容。禁用或未配置时，Windows 体验可以使用云使用者帐户状态内容。UNDO 会恢复你原来的值。")
    FirstLogonAnimOff = @("不显示首次登录动画（策略）", "为整台电脑将 Microsoft 组策略「显示首次登录动画」设为已禁用 (EnableFirstLogonAnimation = 0)。Microsoft 在 Logon.admx 中说明：此策略控制完成初始设置的第一个用户以及之后添加到电脑的用户在首次登录电脑时是否看到首次登录动画，以及是否在 Microsoft 帐户用户首次登录时向其提供服务的选择加入提示。禁用后，用户不会看到动画，Microsoft 帐户用户也不会看到服务的选择加入提示。UNDO 会恢复你原来的值。")
    MsgCloudSyncOff = @("不将消息同步到云（策略）", "为整台电脑将 Microsoft 组策略「允许消息服务云同步」设为已禁用 (AllowMessageSync = 0)。Microsoft 在 Messaging.admx 中说明：此策略允许将手机短信备份到 Microsoft 云服务并从中还原。UNDO 会恢复你原来的值。")
    PrivacyOobeOff = @("登录时不显示隐私设置屏幕（策略）", "为整台电脑设置 Microsoft 组策略「不在用户登录时启动隐私设置体验」(DisablePrivacyExperience = 1)。Microsoft 在 OOBE.admx 中说明：首次登录新用户帐户时，或在某些情况下升级后，用户可能会看到要求为帐户选择隐私设置的一个或一系列屏幕；启用此策略后，对于新创建的用户帐户或升级后需要选择隐私设置的帐户，不会启动隐私体验。UNDO 会恢复你原来的值。")
    StandbyNetBattOff = @("使用电池时不保证待机期间的网络（策略）", "为整台电脑将 Microsoft 组策略「允许在连接待机期间进行网络连接(使用电池)」设为已禁用 (DCSettingIndex = 0)。Microsoft 在 Power.admx 中说明：此策略用于控制支持新式待机的系统在待机期间的网络连接状态；禁用后，不保证待机期间的网络连接；此连接限制目前仅适用于 WLAN 网络，并可能会更改。UNDO 会恢复你原来的值。")
    StandbyNetACOff = @("接通电源时不保证待机期间的网络（策略）", "为整台电脑将 Microsoft 组策略「允许在连接待机期间进行网络连接(接通电源)」设为已禁用 (ACSettingIndex = 0)。Microsoft 在 Power.admx 中说明：此策略用于控制支持新式待机的系统在待机期间的网络连接状态；禁用后，不保证待机期间的网络连接；此连接限制目前仅适用于 WLAN 网络，并可能会更改。UNDO 会恢复你原来的值。")
    MapsSettingsTrafficOff = @("离线地图设置页面无未经请求的网络流量（策略）", "为整台电脑设置 Microsoft 组策略「关闭离线地图设置页面上未经请求的网络流量」(AllowUntriggeredNetworkTrafficOnSettingsPage = 0)。Microsoft 在 WinMaps.admx 中说明：此策略设置允许你打开或关闭「设置 > 系统 > 离线地图」中离线地图页面上未经请求的网络流量。UNDO 会恢复你原来的值。")
    SigninAccountDetailsOff = @("登录屏幕不显示帐户详细信息（策略）", "为整台电脑设置 Microsoft 组策略「阻止用户在登录时显示帐户详细信息」(BlockUserFromShowingAccountDetailsOnSignin = 1)。Microsoft 在 Logon.admx 中说明：此策略阻止用户在登录屏幕上显示帐户详细信息（电子邮件地址或用户名）；启用后，用户无法选择在登录屏幕上显示帐户详细信息；禁用或未配置时，用户可以选择显示。UNDO 会恢复你原来的值。")
    ExplorerMenuBarOn = @("文件资源管理器始终显示菜单栏（策略）", "为你的用户设置 Microsoft 组策略「在文件资源管理器中显示菜单栏」(AlwaysShowClassicMenu = 1)。Microsoft 在 Explorer.admx 中说明：此策略将文件资源管理器配置为始终显示菜单栏；默认情况下，文件资源管理器中不显示菜单栏；启用后，文件资源管理器中会显示菜单栏；禁用或未配置时，不显示菜单栏；菜单栏未显示时，用户可以按 ALT 键访问它。UNDO 会恢复你原来的值。")
    FastUserSwitchHide = @("隐藏切换用户入口点（策略）", "为整台电脑设置 Microsoft 组策略「隐藏快速用户切换的入口点」(HideFastUserSwitching = 1)。Microsoft 在 Logon.admx 中说明：此策略设置允许你在登录界面、开始菜单和任务管理器中隐藏「切换用户」界面；启用后，对于尝试登录或已登录到应用此策略的计算机的用户，「切换用户」界面会被隐藏；禁用或未配置时，用户可以在这三个位置使用「切换用户」界面。UNDO 会恢复你原来的值。")
    BalloonNotificationsOn = @("用传统气球通知代替弹出通知（策略）", "为你的用户设置 Microsoft 组策略「禁止将气球通知显示为弹出通知」(EnableLegacyBalloonNotifications = 1)。Microsoft 在 Taskbar.admx 中说明：此策略关闭将气球转换为弹出通知的功能；启用后，系统和应用通知将显示为气球而不是弹出通知；如果使用气球通知的特定应用或系统组件与弹出通知存在兼容性问题，请启用此策略；禁用或未配置时，所有通知都显示为弹出通知。此策略需要重启才能生效。UNDO 会恢复你原来的值。")
    TrayIconPromotionOff = @("不自动提升新的通知图标（策略）", "为你的用户设置 Microsoft 组策略「关闭通知图标自动提升到任务栏」(NoSystraySystemPromotion = 1)。Microsoft 在 Taskbar.admx 中说明：此策略设置允许你关闭通知图标自动提升到任务栏；启用后，新添加的通知图标不会被临时提升到任务栏；用户仍可在通知控制面板中配置显示或隐藏图标；禁用或未配置时，新添加的通知图标会被临时提升到任务栏。UNDO 会恢复你原来的值。")
    AeroShakeOff = @("关闭 Aero Shake 窗口最小化（策略）", "为你的用户设置 Microsoft 组策略「关闭 Aero Shake 窗口最小化鼠标手势」(NoWindowMinimizingShortcuts = 1)。Microsoft 在 Desktop.admx 中说明：此策略防止在用鼠标来回晃动活动窗口时最小化或还原窗口；启用后，用鼠标来回晃动活动窗口时，应用程序窗口不会被最小化或还原；禁用或未配置时，此窗口最小化和还原手势生效。UNDO 会恢复你原来的值。")
    ControlPanelIconView = @("始终打开所有控制面板项（策略）", "为你的用户设置 Microsoft 组策略「打开控制面板时始终打开所有控制面板项」(ForceClassicControlPanel = 1)。Microsoft 在 ControlPanel.admx 中说明：此策略控制控制面板的默认视图（按类别或图标）；启用后，控制面板以图标视图打开；禁用后，以类别视图打开；未配置时，以上次控制面板会话中使用的视图打开。注意：图标大小取决于用户在上一个会话中是否设置过。UNDO 会恢复你原来的值。")
    AutocorrectOff = @("关闭自动更正拼写错误的单词（策略）", "为你的用户设置 Microsoft 组策略「关闭自动更正拼写错误的单词」(TurnOffAutocorrectMisspelledWords = 1)。Microsoft 在 Globalization.admx 中说明：此策略关闭自动更正拼写错误单词的选项，该选项控制是否自动更正键入文本中的错误；启用后，该选项被锁定为不自动更正拼写错误的单词；禁用或未配置时，用户可以自由更改该设置。它不会阻止用户或应用以编程方式更改该设置，其可用性和功能取决于是否启用了受支持的语言。UNDO 会恢复你原来的值。")
    TextPredictionsOff = @("关闭键入时提供文本预测（策略）", "为你的用户设置 Microsoft 组策略「关闭键入时提供文本预测」(TurnOffOfferTextPredictions = 1)。Microsoft 在 Globalization.admx 中说明：此策略关闭键入时提供文本预测的选项，该选项控制是否在屏幕键盘上向用户显示文本预测建议；启用后，该选项被锁定为不提供文本预测；禁用或未配置时，用户可以自由更改该设置。它不会阻止用户或应用以编程方式更改该设置，其可用性和功能取决于是否启用了受支持的语言。UNDO 会恢复你原来的值。")
    HighlightMisspelledOff = @("关闭突出显示拼写错误的单词（策略）", "为你的用户设置 Microsoft 组策略「关闭突出显示拼写错误的单词」(TurnOffHighlightMisspelledWords = 1)。Microsoft 在 Globalization.admx 中说明：此策略关闭突出显示拼写错误单词的选项，该选项控制是否突出显示键入文本中的拼写错误；启用后，该选项被锁定为不突出显示拼写错误的单词；禁用或未配置时，用户可以自由更改该设置。它不会阻止用户或应用以编程方式更改该设置，其可用性和功能取决于是否启用了受支持的语言。UNDO 会恢复你原来的值。")
    InsertSpaceAfterPredictionOff = @("选择文本预测后不插入空格（策略）", "为你的用户设置 Microsoft 组策略「关闭选择文本预测后插入空格」(TurnOffInsertSpace = 1)。Microsoft 在 Globalization.admx 中说明：此策略关闭在用户使用屏幕键盘选择文本预测候选项后是否插入空格的选项；启用后，该选项被锁定为选择后不插入空格；禁用或未配置时，用户可以自由更改该设置。它不会阻止用户或应用以编程方式更改该设置，其可用性和功能取决于是否启用了受支持的语言。UNDO 会恢复你原来的值。")
    ContentViewSnippetsOff = @("内容视图中不显示摘要（策略）", "为你的用户设置 Microsoft 组策略「关闭内容视图模式中的摘要显示」(HideContentViewModeSnippets = 1)。Microsoft 在 WindowsExplorer.admx 中说明：此策略允许你关闭内容视图模式中的摘要显示；启用后，文件资源管理器不会在内容视图模式中显示摘要；禁用或未配置时，文件资源管理器默认在内容视图模式中显示摘要。UNDO 会恢复你原来的值。")
    RemoteJumpListItemsOff = @("跳转列表中不显示远程项目（策略）", "为你的用户设置 Microsoft 组策略「不在跳转列表中显示或跟踪来自远程位置的项目」(NoRemoteDestinations = 1)。Microsoft 在 Taskbar.admx 中说明：启用后，「开始」菜单和任务栏只跟踪用户在此计算机上本地打开的文件；用户通过网络从远程计算机打开的文件不会在跳转列表中被跟踪或显示。Microsoft 说明可使用此设置减少网络流量，尤其是在较慢的网络连接上。它不会阻止 Windows 显示用户已明确固定到跳转列表的远程文件。UNDO 会恢复你原来的值。")
    RemoteIndexQueriesOff = @("禁止远程查询索引（策略）", "为整台电脑设置 Microsoft 组策略「阻止客户端远程查询索引」(PreventRemoteQueries = 1)。Microsoft 在 Search.admx 中说明：启用后，客户端将无法远程查询此计算机的索引；因此，当他们浏览此计算机上存储的网络共享时，将无法使用索引进行搜索。禁用时，客户端搜索请求将使用此计算机的索引；默认为禁用。UNDO 会恢复你原来的值。")
    LocalSecurityQuestionsOff = @("本地帐户不使用安全问题（策略）", "为整台电脑设置 Microsoft 组策略「阻止对本地帐户使用安全问题」(NoLocalPasswordResetQuestions = 1)。Microsoft 在 CredUI.admx 中说明：如果打开此策略设置，本地用户将无法设置和使用安全问题来重置其密码。UNDO 会恢复你原来的值。")
    DefenderScanLowCpu = @("计划扫描使用低 CPU 优先级（策略）", "为整台电脑设置 Microsoft 组策略「为计划扫描配置低 CPU 优先级」(LowCpuPriority = 1)。Microsoft 在 WindowsDefender.admx 中说明：此策略可启用或禁用计划扫描的低 CPU 优先级；启用后，计划扫描期间将使用低 CPU 优先级；禁用或未配置时，计划扫描的 CPU 优先级不会更改。UNDO 会恢复你原来的值。")
    RestartAutoSignOnOff = @("重启后不自动登录并锁定（策略）", "为整台电脑将 Microsoft 组策略「重启后自动登录并锁定最后一个交互式用户」设为已禁用 (DisableAutomaticRestartSignOn = 1)。Microsoft 在 WinLogon.admx 中说明：此策略控制设备在系统重启后或关机并冷启动后，是否自动登录并锁定最后一个交互式用户；未配置时默认启用；禁用后，设备不会配置自动登录，系统重启后不会重新启动用户的锁屏应用。UNDO 会恢复你原来的值。")
    DefenderEnhancedNotifyOff = @("不显示 Microsoft Defender 防病毒增强通知（策略）", "为整台电脑设置 Microsoft 组策略「关闭增强通知」(DisableEnhancedNotifications = 1)。Microsoft 在 WindowsDefender.admx 中说明：此策略指定是否在客户端上显示 Microsoft Defender 防病毒的增强通知；禁用或未配置时会显示；启用后不会显示。UNDO 会恢复你原来的值。")
    DefenderRestorePointOn = @("Defender 在清理前每天创建还原点（策略）", "为整台电脑将 Microsoft 组策略「创建系统还原点」设为已启用 (DisableRestorePoint = 0)。Microsoft 在 WindowsDefender.admx 中说明：此策略允许在清理前每天在计算机上创建系统还原点；启用后会创建系统还原点；禁用或未配置时不会创建。UNDO 会恢复你原来的值。")
    StartRunAsOtherUserOn = @("在「开始」中显示「以其他用户身份运行」（策略）", "为你的用户设置 Microsoft 组策略「在开始中显示以其他用户身份运行命令」(ShowRunAsDifferentUserInStart = 1)。Microsoft 在 StartMenu.admx 中说明：此策略显示或隐藏开始应用栏上的「以其他用户身份运行」命令；启用后，对于支持此功能的应用，用户可以从开始使用「以其他用户身份运行」命令；禁用或未配置时，用户无法从开始对任何应用使用此命令。此策略不会阻止其他方法，例如在任务栏中应用的跳转列表上按住 Shift 并右键单击。UNDO 会恢复你原来的值。")
    MeetNowIconOff = @("通知区域中不显示「立即开会」图标（策略）", "为你的用户设置 Microsoft 组策略「删除立即开会图标」(HideSCAMeetNow = 1)。Microsoft 在 Taskbar.admx 中说明：此策略允许你从系统控制区域删除「立即开会」图标；启用后，「立即开会」图标不会显示在系统通知区域中；禁用或未配置时，「立即开会」图标会显示在系统通知区域中。UNDO 会恢复你原来的值。")
    HibernateMenuOn = @("在电源选项菜单中显示休眠（策略）", "为整台电脑设置 Microsoft 组策略「在电源选项菜单中显示休眠」(ShowHibernateOption = 1)。Microsoft 在 WindowsExplorer.admx 中说明：此策略显示或隐藏电源选项菜单中的休眠；启用后，休眠选项会显示在电源选项菜单中（前提是计算机硬件支持）；禁用后，休眠选项永远不会显示在电源选项菜单中；未配置时，用户可以在控制面板的电源选项中选择是否显示休眠。UNDO 会恢复你原来的值。")
    WmpMusicMetadataOff = @("Windows Media Player 不从 Internet 获取音乐文件媒体信息（策略）", "为你的用户设置 Microsoft 组策略「阻止检索音乐文件媒体信息」(PreventMusicFileMetadataRetrieval = 1)。Microsoft 在 WindowsMediaPlayer.admx 中说明：此策略阻止从 Internet 检索音乐文件的媒体信息；启用后，播放机无法自动从 Internet 获取 Windows Media 音频 (WMA) 和 MP3 等音乐文件的媒体信息，并且首次使用对话框以及播放机的「隐私」和「媒体库」选项卡中「从 Internet 检索缺少的媒体信息来更新我的音乐文件（WMA 和 MP3 文件）」复选框不会被选中且不可用；禁用或未配置时，用户可以更改该复选框。UNDO 会恢复你原来的值。")
    WmpDiscMetadataOff = @("Windows Media Player 不从 Internet 获取 CD 和 DVD 媒体信息（策略）", "为你的用户设置 Microsoft 组策略「阻止检索 CD 和 DVD 媒体信息」(PreventCDDVDMetadataRetrieval = 1)。Microsoft 在 WindowsMediaPlayer.admx 中说明：此策略阻止从 Internet 检索 CD 和 DVD 的媒体信息；启用后，播放机无法自动从 Internet 获取用户播放的 CD 和 DVD 的媒体信息，并且首次使用对话框的「隐私选项」选项卡和播放机「隐私」选项卡中「从 Internet 检索 CD 和 DVD 的媒体信息」复选框不会被选中且不可用；禁用或未配置时，用户可以更改该复选框。UNDO 会恢复你原来的值。")
    DeviceMetadataAppsOff = @("Windows 不下载与设备元数据关联的应用（策略）", "为整台电脑设置 Microsoft 组策略「阻止自动下载与设备元数据关联的应用」(PreventDeviceMetadataFromNetwork = 1)。Microsoft 在 DeviceSetup.admx 中说明：此策略阻止 Windows 下载与设备元数据关联的应用；启用后，Windows 不会为已安装的设备下载与设备元数据关联的应用，并且此策略优先于「设备安装设置」对话框（控制面板、系统和安全、系统、高级系统设置、「硬件」选项卡）中的设置；禁用或未配置时，由该对话框的设置决定是否下载这些应用。UNDO 会恢复你原来的值。")
    PerfTrackOff = @("关闭 Windows PerfTrack 响应能力跟踪（策略）", "为整台电脑将 Microsoft 组策略「启用/禁用 PerfTrack」设为已禁用 (ScenarioExecutionEnabled = 0)。Microsoft 在 PerformancePerftrack.admx 中说明：此策略指定是启用还是禁用响应能力事件跟踪；启用后，响应能力事件会被处理和汇总，汇总数据将通过 SQM 发送给 Microsoft；禁用后，响应能力事件不会被处理；未配置时，DPS 默认启用 Windows Performance PerfTrack。UNDO 会恢复你原来的值。")
    LegacyShutdownPipeOff = @("关闭旧版远程关机接口（命名管道）（策略）", "为整台电脑设置 Microsoft 组策略「关闭旧版远程关机接口」(DisableShutdownNamedPipe = 1)。Microsoft 在 WinInit.admx 中说明：此策略控制旧版远程关机接口（命名管道），从远程 Windows XP 或 Windows Server 2003 系统关闭此系统需要该命名管道远程关机接口；启用后，系统不会创建命名管道远程关机接口；禁用或未配置时，系统会创建该接口。UNDO 会恢复你原来的值。")
    WmpMediaSharingOff = @("阻止 Windows Media Player 媒体共享（策略）", "为整台电脑设置 Microsoft 组策略「阻止媒体共享」(PreventLibrarySharing = 1)。Microsoft 在 WindowsMediaPlayer.admx 中说明：此策略阻止从 Windows Media Player 共享媒体；启用后，此计算机上的所有用户都无法将 Windows Media Player 中的数字媒体内容与同一网络上的其他计算机和设备共享，并且在 Windows Media Player 或依赖播放机媒体共享功能的程序中禁用媒体共享；禁用或未配置时，任何使用 Windows Media Player 的用户都可以打开或关闭媒体共享。UNDO 会恢复你原来的值。")
    ScheduledDiagnosticsOff = @("关闭 Windows 计划诊断（维护疑难解答）（策略）", "为整台电脑将 Microsoft 组策略「配置计划维护行为」设为已禁用 (EnabledExecution = 0)。Microsoft 在 sdiagschd.admx 中说明：此策略决定是否运行计划诊断以主动检测并解决系统问题；启用时必须选择执行级别：仅检测和疑难解答时，Windows 定期检测问题并通知用户进行交互式解决；检测、疑难解答和解决时，Windows 会在无需用户交互的情况下静默解决部分问题；禁用后，Windows 无法按计划检测、疑难解答或解决问题；未配置时，以控制面板中的本地设置为准，若无本地设置，默认启用计划诊断；无需重启，更改立即生效；仅在任务计划程序服务运行时此策略才生效。UNDO 会恢复你原来的值。")
    LocationScriptingOff = @("关闭 Windows 位置脚本（策略，你的用户）", "为你的用户将 Microsoft 组策略「关闭位置脚本」设为已启用 (DisableLocationScripting = 1)。Microsoft 在 Sensors.admx 中说明：此策略关闭位置功能的脚本；启用后，位置功能的脚本不会运行；禁用或未配置时，所有位置脚本都会运行。UNDO 会恢复你原来的值。")
    WmpCodecDownloadOff = @("阻止 Windows Media Player 自动下载编解码器（策略，你的用户）", "为你的用户将 Microsoft 组策略「阻止下载编解码器」设为已启用 (PreventCodecDownload = 1)。Microsoft 在 WindowsMediaPlayer.admx 中说明：此策略可阻止 Windows Media Player 下载编解码器；启用后，播放机无法自动将编解码器下载到计算机，「播放机」选项卡上的「自动下载编解码器」复选框不可用；禁用后，编解码器会自动下载且该复选框不可用；未配置时，用户可以更改「自动下载编解码器」复选框。UNDO 会恢复你原来的值。")
    ActiveHelpLinksOff = @("关闭 Windows 帮助的活动链接（ShellExecute、引导式帮助）（策略）", "为整台电脑将 Microsoft 组策略「关闭活动帮助」设为已启用 (NoActiveHelp = 1)。Microsoft 在 HelpAndSupport.admx 中说明：此策略指定是否呈现受信任帮助内容中的活动内容链接；默认情况下，帮助查看器会呈现带有 ShellExecute 链接和引导式帮助链接等活动元素的受信任内容；启用后不会呈现这些链接，会显示文本，但没有可单击的链接；禁用或未配置时采用默认行为。UNDO 会恢复你原来的值。")
    AppsUserInfoAccessOff = @("应用（桌面应用除外）无法读取你的用户名、帐户图片和域（策略）", "为整台电脑将 Microsoft 组策略「用户管理与应用（桌面应用除外）共享用户名、帐户图片和域信息」设为已启用并选择始终关闭 (AllowUserInfoAccess = 2)。Microsoft 在 UserProfiles.admx 中说明：选择始终关闭时，用户无法更改此设置，用户名和帐户图片不会与应用（桌面应用除外）共享；此外，具有企业身份验证功能的应用无法获取用户的 UPN、SIP/URI 和 DNS；此选项可能对某些依赖此设置所保护的域信息连接网络资源的企业软件和业务线应用产生负面影响；未配置或禁用时，用户可完全控制此设置。UNDO 会恢复你原来的值。")
    RecommendedTroubleshootingAsk = @("Windows 推荐的疑难解答在运行前先询问（策略）", "为整台电脑将 Microsoft 组策略「疑难解答: 允许用户访问已知问题的推荐疑难解答」设为已启用、值 2 (TroubleshootingAllowRecommendations = 2)。Microsoft 在 MSDT.admx 中说明：此策略对设备上的已知问题应用推荐的疑难解答；未配置时由用户决定是否以及如何应用；启用后可选择应用方式：0 = 关闭此功能，1 = 关闭此功能但仍应用关键疑难解答，2 = 有推荐的疑难解答时通知用户，并让用户运行或忽略，3 = 自动运行并在之后通知，4 = 自动运行且不通知，5 = 让用户选择自己的设置。UNDO 会恢复你原来的值。")
    EdgeBackgroundOff = @("Edge 不在后台运行", "将 Microsoft Edge 策略 StartupBoostEnabled 和 BackgroundModeEnabled 设为禁用。Microsoft 说明这些策略会让 Edge 进程在登录 Windows 时启动，并在关闭最后一个窗口后继续运行；禁用会关闭启动增强和后台模式。只要策略已设置，Edge 设置中的这两个开关就会跟随它。UNDO 恢复你原来的值。")
}
$script:SITweakStateText['zh-Hans'] = @{
    GameMode = @("游戏模式 已开启", "游戏模式 已关闭")
    MouseAcceleration = @("加速 已关闭", "加速 已开启")
    BackgroundApps = @("后台应用 已关闭", "后台应用 允许")
    VisualEffects = @("已设为最佳性能", "未设为最佳性能")
    DeliveryOptimization = @("传递优化 已关闭", "传递优化 允许")
    Telemetry = @("遥测 已减少", "遥测 未减少")
    ActivityHistory = @("活动历史记录 已关闭", "活动历史记录 已开启")
    MultiplaneOverlay = @("Multiplane Overlay 已禁用", "Multiplane Overlay 为 Windows 默认模式")
    Widgets = @("小组件 已移除", "小组件 已安装")
    WindowsAI = @("AI 功能 已关闭", "AI 功能 仍在启用")
    UltimatePerformance = @("卓越性能 可用", "卓越性能 未安装")
    GameDVR = @("后台录制 已关闭", "后台录制 已开启")
    HAGS = @("硬件计划 已开启", "硬件计划 已关闭")
    WindowedGameOptimizations = @("窗口优化 已开启", "窗口优化 已关闭")
    TCPAutoTuning = @("TCP 自动调整 normal", "TCP 自动调整 不是 normal")
    DNSServer = @("DNS 服务器 已设置", "Windows 的 DNS 服务器")
    NetworkThrottling = @("网络限制 已关闭 (0xFFFFFFFF)", "网络限制 Windows 默认值 (10)")
    SystemResponsiveness = @("系统响应 10（Windows：20）", "系统响应 Windows 默认值 (20)")
    TransparencyEffects = @("透明效果 已关闭", "透明效果 已开启")
    HibernationOff = @("休眠 已关闭", "休眠 已开启")
    TaskbarEndTask = @("结束任务 在任务栏菜单中", "结束任务 不在任务栏菜单中")
    MmcssGamesTask = @("Games 任务 High，优先级 6", "Games 任务 不是 High，优先级 6")
    LongPaths = @("允许长路径", "路径限制为 260 个字符")
    VerboseStatus = @("详细消息 已开启", "详细消息 已关闭")
    CrashNoAutoReboot = @("电脑停在蓝屏", "崩溃后立即重启")
    AccessHotkeysOff = @("粘滞键、筛选键和切换键快捷方式 已关闭", "粘滞键、筛选键或切换键快捷方式 已开启")
    NtfsLastAccessOff = @("上次访问更新 已关闭", "上次访问更新 已开启")
    PcieAspmOff = @("PCIe 链路节能 已关闭", "PCIe 链路节能 已开启")
    DiskIdleOff = @("硬盘永不关闭", "空闲时硬盘会关闭")
    CoreParkingOff = @("CPU 核心停放已关闭", "CPU 核心停放已开启")
    MinProcessorState100 = @("接通电源时最小处理器状态 100%", "接通电源时最小处理器状态低于 100%")
    BoostAggressive = @("接通电源时提升模式为主动", "接通电源时提升模式不是主动")
    AhciLinkActive = @("接通电源时 SATA 链路节能已关闭", "接通电源时 SATA 链路节能已开启")
    DeviceIdlePerformance = @("接通电源时设备空闲为性能", "接通电源时设备空闲为节能")
    EnergyPreferencePerformance = @("接通电源时 CPU 能耗偏好为性能优先", "接通电源时 CPU 能耗偏好不是性能优先")
    IncreasePolicyRocket = @("接通电源时 CPU 直接升到最高", "接通电源时 CPU 逐步提升")
    LatencyHintMax = @("接通电源时点击和触摸 CPU 全速", "接通电源时点击和触摸 CPU 不全速")
    DutyCyclingOff = @("接通电源时 CPU 占空比调节已关闭", "接通电源时 CPU 占空比调节已允许")
    WakeTimersOff = @("唤醒定时器已关闭", "唤醒定时器保持原样")
    FastStartupOff = @("快速启动已关闭", "快速启动已开启")
    PowerThrottlingOff = @("Power Throttling 已由策略关闭", "由用户控制 Power Throttling")
    FeedbackNotificationsOff = @("Windows 不请求反馈", "Windows 可能请求反馈")
    TailoredExperiencesOff = @("诊断数据不用于定制体验", "诊断数据可能用于定制体验")
    ThirdPartySuggestionsOff = @("第三方建议已关闭", "可能出现第三方建议")
    SearchLocationOff = @("搜索不使用位置", "搜索可能使用位置")
    RemovableDriveIndexingOff = @("可移动驱动器不建立索引", "可移动驱动器可以建立索引")
    ClipboardHistoryOff = @("不保存剪贴板历史记录", "可以保存剪贴板历史记录")
    CrossDeviceClipboardOff = @("剪贴板不在设备间同步", "剪贴板可以在设备间同步")
    CortanaOff = @("Cortana 已关闭", "允许 Cortana")
    FindMyDeviceOff = @("查找我的设备已关闭", "允许查找我的设备")
    BrowserSyncOff = @("浏览器设置不同步", "浏览器设置可以同步")
    OnlineSpeechOff = @("联机语音识别已关闭", "联机语音识别由用户选择")
    AdvertisingIdPolicyOff = @("广告 ID 已由策略关闭", "广告 ID 由用户选择")
    SearchHighlightsOff = @("搜索要点已关闭", "搜索要点已开启")
    WebSearchResultsOff = @("搜索不显示网页结果", "搜索可以显示网页结果")
    MapsAutoUpdateOff = @("地图不会自动更新", "地图自动更新由用户选择")
    WerPolicyOff = @("Windows 错误报告已关闭", "错误报告遵循控制面板设置")
    WerAdditionalDataOff = @("附加错误数据被拒绝", "附加数据遵循同意设置")
    TileNotificationsOff = @("磁贴不更新", "磁贴可以更新")
    LinguisticDataOff = @("不发送墨迹和键入数据", "可以发送墨迹和键入数据")
    GameDvrPolicyOff = @("不允许游戏录制", "允许游戏录制")
    FontProvidersOff = @("仅本地字体，无字体流量", "Windows 可以下载字体")
    PhoneLinkOff = @("此电脑不链接手机", "允许手机与电脑链接")
    SpeechModelUpdateOff = @("语音模型不更新", "语音模型可以更新")
    NotificationMirroringOff = @("通知不镜像", "通知可以镜像")
    WiFiSenseOff = @("不自动连接建议的热点", "允许自动连接建议的热点")
    InkSuggestedAppsOff = @("Ink 工作区无建议的应用", "允许 Ink 工作区建议的应用")
    CortanaAboveLockOff = @("Cortana 需要解锁电脑", "Cortana 可在锁屏时使用")
    PeopleBarOff = @("人脉栏已隐藏", "人脉栏可以显示")
    DriverUpdatesOff = @("Windows 更新不安装驱动程序", "Windows 更新可以安装驱动程序")
    RecallSnapshotsOff = @("Recall 不保存快照", "Recall 可以保存快照")
    WidgetsPolicyOff = @("不允许小组件", "允许小组件")
    SearchBoxHistoryOff = @("资源管理器搜索不保留历史", "资源管理器搜索保留历史")
    BackgroundAppsPolicyOff = @("Windows 应用禁止后台运行", "Windows 应用可以后台运行")
    CloudSearchOff = @("搜索不使用云端来源", "搜索可以使用云端来源")
    IndexerBatteryPause = @("使用电池时暂停索引", "使用电池时继续索引")
    NoAutoRebootLoggedOn = @("用户登录时不自动重启", "用户登录时更新可能重启")
    AccountNotifStartOff = @("「开始」中无帐户通知", "「开始」中有帐户通知")
    SettingsOnlineTipsOff = @("设置中无联机提示", "设置可以获取联机提示")
    NewsFeedsPolicyOff = @("不允许资讯和兴趣", "允许资讯和兴趣")
    LockScreenToastsOff = @("锁屏上无 Toast 通知", "锁屏上允许 Toast 通知")
    CloudNotificationsOff = @("WNS 网络通知已关闭", "WNS 网络通知已开启")
    AppTelemetryOff = @("应用程序遥测已关闭", "应用程序遥测已开启")
    StepsRecorderOff = @("步骤记录器已关闭", "步骤记录器已开启")
    CeipOff = @("所有用户的 CEIP 已关闭", "CEIP 保持原样")
    AutoPlayOffAllDrives = @("所有驱动器自动播放已关闭", "自动播放保持原样")
    AutorunCommandsOff = @("AutoRun 命令从不运行", "AutoRun 命令保持原样")
    HandwritingSharingOff = @("手写样本从不共享", "手写共享保持原样")
    HandwritingErrorReportsOff = @("手写错误报告已关闭", "手写错误报告保持原样")
    WebWizardDownloadOff = @("Web 向导提供商不下载", "Web 向导提供商保持原样")
    WebWizardTasksOff = @("订购照片和发布到 Web 已关闭", "订购照片和发布到 Web 保持原样")
    LockScreenCameraOff = @("锁屏相机已关闭", "锁屏相机保持原样")
    LockScreenSlideshowOff = @("锁屏幻灯片放映已关闭", "锁屏幻灯片放映保持原样")
    StoreOpenWithOff = @("「打开方式」中的 Store 查找已关闭", "「打开方式」中的 Store 查找保持原样")
    HttpPrintingOff = @("HTTP 打印已关闭", "HTTP 打印保持原样")
    WebPnPDownloadOff = @("通过 HTTP 下载打印驱动程序已关闭", "通过 HTTP 下载打印驱动程序保持原样")
    EventViewerLinksOff = @("事件查看器链接已关闭", "事件查看器链接保持原样")
    StartRecentlyAddedOff = @("「最近添加」列表已隐藏", "「最近添加」列表保持原样")
    StartMostUsedOff = @("「最常用」列表已隐藏", "「最常用」列表保持原样")
    NewAppAlertOff = @("新应用通知已关闭", "新应用通知保持原样")
    RecentDocsHistoryOff = @("最近文档历史记录已关闭", "最近文档历史记录保持原样")
    CrossDeviceOff = @("跨设备体验已关闭", "跨设备体验保持原样")
    LogonClearBackground = @("登录背景已清晰", "登录背景保持原样")
    InventoryCollectorOff = @("清单收集器已关闭", "清单收集器保持原样")
    ProgramCompatAssistantOff = @("程序兼容性助手已关闭", "程序兼容性助手保持原样")
    SettingSyncOff = @("设置同步已关闭", "设置同步保持原样")
    OneSettingsOff = @("OneSettings 下载已关闭", "OneSettings 下载保持原样")
    WerLoggingOff = @("WER 事件日志记录已关闭", "WER 事件日志记录保持原样")
    PcLocationOff = @("位置已关闭", "位置保持原样")
    HelpFeedbackOff = @("帮助反馈已关闭", "帮助反馈保持原样")
    BalloonAdsOff = @("广告气球已关闭", "广告气球保持原样")
    NewHardwareBalloonsOff = @("新硬件气球已关闭", "新硬件气球保持原样")
    TelemetryNoticeOff = @("遥测通知已关闭", "遥测通知保持原样")
    AppDiagnosticInfoOff = @("应用间诊断信息已阻止", "应用间诊断信息保持原样")
    AppNotificationAccessOff = @("应用通知访问已阻止", "应用通知访问保持原样")
    CopilotPolicyOff = @("Windows Copilot 已关闭", "Windows Copilot 保持原样")
    AppUnpairedDevicesOff = @("与未配对设备通信已阻止", "与未配对设备通信保持原样")
    MtpAutoplayOff = @("手机和相机自动播放已关闭", "手机和相机自动播放保持原样")
    StorePinOff = @("任务栏上不固定 Store", "任务栏上的 Store 保持原样")
    AllBalloonsOff = @("气球通知已关闭", "气球通知保持原样")
    SpiAnimationsOff = @("窗口和控件动画已关闭", "动画保持原样")
    BgMotionAppsOff = @("后台应用无法访问动作", "后台动作访问保持原样")
    MeteredSyncOff = @("按流量计费的连接上不同步", "按流量计费的同步保持原样")
    PasswordSyncOff = @("密码同步已关闭", "密码同步保持原样")
    WinSettingsSyncOff = @("其他 Windows 设置同步已关闭", "其他设置同步保持原样")
    AppSettingsSyncOff = @("应用设置同步已关闭", "应用设置同步保持原样")
    ThemeSyncOff = @("桌面个性化同步已关闭", "桌面个性化同步保持原样")
    PersonalizeSyncOff = @("个性化同步已关闭", "个性化同步保持原样")
    RestartNotifOff = @("自动重启通知已关闭", "自动重启通知保持原样")
    AppUsageTrackOff = @("应用使用情况跟踪已关闭", "应用使用情况跟踪保持原样")
    NotifCenterOff = @("操作中心已删除", "操作中心保持原样")
    DiagViewerOff = @("诊断数据查看器已关闭", "诊断数据查看器保持原样")
    DwmAnimOff = @("窗口动画已关闭（策略）", "窗口动画保持原样")
    LockAppNotifOff = @("锁屏应用通知已关闭", "锁屏通知保持原样")
    CloudContentOff = @("云优化内容已关闭", "云优化内容保持原样")
    AcctStateContentOff = @("帐户状态内容已关闭", "帐户状态内容保持原样")
    FirstLogonAnimOff = @("首次登录动画已关闭", "首次登录动画保持原样")
    MsgCloudSyncOff = @("消息云同步已关闭", "消息同步保持原样")
    PrivacyOobeOff = @("登录时隐私屏幕已关闭", "隐私屏幕保持原样")
    StandbyNetBattOff = @("电池待机期间网络不保证", "待机期间网络保持原样")
    StandbyNetACOff = @("接通电源时待机期间网络不保证", "待机期间网络保持原样")
    MapsSettingsTrafficOff = @("离线地图页面流量已关闭", "离线地图页面流量保持原样")
    SigninAccountDetailsOff = @("登录时的帐户详细信息已阻止", "登录时的帐户详细信息保持原样")
    ExplorerMenuBarOn = @("文件资源管理器菜单栏始终显示", "文件资源管理器菜单栏保持原样")
    FastUserSwitchHide = @("切换用户已隐藏", "切换用户保持原样")
    BalloonNotificationsOn = @("通知显示为气球（重启后）", "通知保持原样")
    TrayIconPromotionOff = @("新通知图标保持隐藏", "图标提升保持原样")
    AeroShakeOff = @("Aero Shake 已关闭", "Aero Shake 保持原样")
    ControlPanelIconView = @("控制面板以图标视图打开", "控制面板视图保持原样")
    AutocorrectOff = @("自动更正已关闭", "自动更正保持原样")
    TextPredictionsOff = @("文本预测已关闭", "文本预测保持原样")
    HighlightMisspelledOff = @("拼写错误突出显示已关闭", "拼写错误突出显示保持原样")
    InsertSpaceAfterPredictionOff = @("预测后不加空格", "预测后空格保持原样")
    ContentViewSnippetsOff = @("内容视图摘要已关闭", "内容视图摘要保持原样")
    RemoteJumpListItemsOff = @("跳转列表远程项目已关闭", "跳转列表远程项目保持原样")
    RemoteIndexQueriesOff = @("远程索引查询已阻止", "远程索引查询保持原样")
    LocalSecurityQuestionsOff = @("本地安全问题已关闭", "本地安全问题保持原样")
    DefenderScanLowCpu = @("计划扫描使用低 CPU 优先级", "计划扫描优先级保持原样")
    RestartAutoSignOnOff = @("重启后自动登录已关闭", "重启后自动登录保持原样")
    DefenderEnhancedNotifyOff = @("Defender 增强通知已关闭", "Defender 增强通知保持原样")
    DefenderRestorePointOn = @("Defender 每日还原点已开启", "Defender 还原点保持原样")
    StartRunAsOtherUserOn = @("「以其他用户身份运行」已在开始中显示", "「以其他用户身份运行」保持原样")
    MeetNowIconOff = @("「立即开会」图标已隐藏", "「立即开会」图标保持原样")
    HibernateMenuOn = @("休眠已在电源菜单中显示", "电源菜单中的休眠保持原样")
    WmpMusicMetadataOff = @("Media Player 音乐信息检索已关闭", "音乐信息检索保持原样")
    WmpDiscMetadataOff = @("Media Player CD 和 DVD 信息检索已关闭", "CD 和 DVD 信息检索保持原样")
    DeviceMetadataAppsOff = @("设备元数据应用下载已关闭", "设备元数据应用下载保持原样")
    PerfTrackOff = @("PerfTrack 跟踪已关闭", "PerfTrack 跟踪保持原样")
    LegacyShutdownPipeOff = @("旧版远程关机接口已关闭", "旧版远程关机接口保持原样")
    WmpMediaSharingOff = @("Media Player 媒体共享已阻止", "媒体共享保持原样")
    ScheduledDiagnosticsOff = @("计划诊断已关闭", "计划诊断保持原样")
    LocationScriptingOff = @("位置脚本已关闭", "位置脚本保持原样")
    WmpCodecDownloadOff = @("编解码器下载已阻止", "编解码器下载保持原样")
    ActiveHelpLinksOff = @("帮助活动链接已关闭", "帮助活动链接保持原样")
    AppsUserInfoAccessOff = @("用户信息对应用隐藏", "用户信息共享保持原样")
    RecommendedTroubleshootingAsk = @("推荐疑难解答先询问", "推荐疑难解答保持原样")
    EdgeBackgroundOff = @("Edge 不在登录时启动，也不留在后台", "Edge 可能在登录时启动并留在后台")
}

$script:SIText['ru'] = @{
    Advanced = "Дополнительно"
    AutoBoost = "AUTO-BOOST"
    BoostDiscord = "Оверлей Discord не закрывается."
    BoostDone = "GAME BOOST включён."
    BoostHint = "Отметьте программы, которые нужно закрывать во время игры. Сначала ничего не отмечено."
    BoostNoApps = "Ни одна программа не отмечена, поэтому ничего не закрывается."
    BoostNothing = "Обычные фоновые программы сейчас не запущены."
    BoostPickFirst = "Ничего не отмечено. Отметьте в BOOST LIST программы, которые нужно закрыть, и снова нажмите GAME BOOST."
    BoostPickLabel = "Отметьте программы в BOOST LIST."
    BoostPlan = "Схема питания: {0}"
    BoostResult = "+{0} МБ свободной RAM"
    BottleneckDetails = "CPU {0} - GPU {1} - RAM {2} - диск {3}"
    BottleneckLine = "Главное ограничение: {0}"
    BottleneckOk = "Главное ограничение: нет. С этим ПК всё в порядке."
    BtnApplyChecked = "Применить отмеченное"
    BtnBoost = "GAME BOOST"
    BtnGameOver = "GAME OVER"
    BtnGaming = "Игровой пресет"
    BtnMeasure = "Измерить"
    BtnOpenLog = "Открыть папку логов"
    BtnOptimize = "ОПТИМИЗИРОВАТЬ"
    BtnPickGame = "Добавить игру"
    BtnRefresh = "Обновить статус"
    BtnRestorePoint = "Точка восстановления"
    BtnSaveCard = "Сохранить результат"
    BtnUndoAll = "Отменить всё"
    CardAfter = "После"
    CardBefore = "До"
    CardMade = "Сделано в SIGAME - YouTube @SINEWS-q5x"
    CardNoMeasure = "Пока нет измерений"
    CardSaved = "Карточка сохранена: {0}"
    CardTitle = "SIGAME - мой результат"
    FooterBase = "SIGAME by SI NEWS. Лог: {0}"
    GameEpic = "Epic Games"
    GameFullscreen = "Оптимизация во весь экран выкл."
    GameGpu = "GPU высокая производительность"
    GameNothing = "На этом ПК не найдено игр Steam или Epic."
    GameOverDone = "Схема питания и закрытые программы восстановлены."
    GameSteam = "Steam"
    LabelDns = "Ответ DNS"
    LabelFreeRam = "Свободная RAM"
    LabelSpeed = "Скорость загрузки"
    LabelStartupApps = "Включённые программы автозапуска"
    LimitDisk = "Системный диск заполнен более чем на 85%"
    LimitGpu = "Встроенная графика"
    LimitHdd = "Системный диск - жёсткий диск (HDD)"
    LimitNone = "Серьёзных проблем нет: {0}"
    LimitRam = "RAM {0} ГБ"
    OptimizeHint = "Один клик: все безопасные настройки для этого ПК."
    ProveIt = "Доказать"
    SectionBoost = "BOOST LIST"
    SectionGames = "Ваши игры"
    SectionMachine = "Ваш ПК"
    SectionNetwork = "Сеть и загрузки"
    SectionPerGame = "По играм"
    SectionStartup = "Автозапуск"
    SectionTemp = "Временные файлы"
    StatusDone = "Готово"
    StatusMeasuring = "Измерение ..."
    StatusPreparing = "Создаю точку восстановления системы и JSON-копию, читаю реальное состояние каждой настройки ..."
    StatusProgress = "{0} / {1}"
    StatusReady = "Готово. Отметьте настройки и нажмите Применить или используйте игровой пресет."
    StatusStarting = "Запуск SIGAME ..."
    StatusWorking = "SIGAME ещё запускается. Подождите немного."
    Subtitle = "Игровые настройки Windows 10 / Windows 11"
    TrustFooter = "Открытый код. Любое изменение можно отменить. Создана точка восстановления: {0}"
    TrustFooterWaiting = "Открытый код. Любое изменение можно отменить. Точка восстановления: ожидание ..."
}
$script:SICommunityText['ru'] = @{
    AddDone = "Игра добавлена в список: {0}. Нажмите ОПТИМИЗИРОВАТЬ или ИГРАТЬ, чтобы оптимизировать её."
    AddFail = "Не удалось добавить игру: {0}"
    AddLauncher = "{0} похоже на лаунчер, а не на игру. SIGAME нужен exe самой игры (в папке игры, часто в папке Bin или Binaries).`n`nВсё равно добавить {0}?"
    AddTitle = "Выберите исполняемый файл игры (.exe)"
    AskAfterAdd = "Игра добавлена: {0}. Хотите, чтобы SI NEWS сделал для неё максимальный SI PRESET?"
    BtnFeedback = "Запрос игры / отзыв"
    BtnPreset = "SI PRESET"
    BtnPresets = "SI PRESETS"
    BtnRequest = "Запросить"
    GamesScanning = "Ищу игры на этом ПК..."
    PresetApplied = "ПРИМЕНЁН"
    PresetApply = "ПРИМЕНИТЬ"
    PresetConfirm = "{0} - {1}`n`n{2}`n`nПрименить сейчас?"
    PresetDone = "SI PRESET {0} применён. Подробности в SI-GAME.log."
    PresetFail = "SI PRESET {0} не применён: {1}"
    PresetPickGame = "{0} не найден на этом ПК.`n`n{1}`n`nДА = покажите SIGAME, где .exe игры, и примените снова`nНЕТ = закрыть"
    PresetPickTitle = "Где .exe игры {0}?"
    PresetRunning   = "{0} запущена.`n`n{1}`n`nЗакройте игру сейчас, затем:`nДА = применить снова`nНЕТ = отмена"
    PresetFound = "найдено на этом ПК"
    PresetNotFound = "не найдено"
    PresetUndoAsk = "SI PRESET {0} уже применён.`n`nДа = вернуть исходные настройки (отменить)`nНет = применить снова"
    PresetsAuto = "Загружены новые SI PRESETS: {0}"
    PresetsGot = "Загружено SI PRESETS: {0}."
    PresetsIntro = "Максимальные настройки из видео SI NEWS. Найдено = игра есть на этом ПК."
    PresetsNew = "На GitHub новых или обновлённых SI PRESETS: {0}:`n`n{1}`n`nЗагрузить сейчас?"
    PresetsNone = "Нет пресетов по этому запросу."
    PresetsOffline = "Не удалось подключиться к GitHub: {0}"
    PresetsSearch = "Поиск игры..."
    PresetsTitle = "SI PRESETS"
    PresetsUpToDate = "Пресеты актуальны ({0})."
    PresetsUpdate = "Проверить новые пресеты"
    ReqCancel = "Отмена"
    ReqGame = "Игра (можно и ту, которую SIGAME не нашёл):"
    ReqIntro = "Скажите SI NEWS, какую игру настроить и что вы хотите. Самые запрашиваемые игры получат максимальный пресет в SIGAME."
    ReqMessage = "Что-нибудь ещё? (необязательно)"
    ReqNoGame = "Сначала напишите название игры."
    ReqPreview = "Что будет отправлено:"
    ReqSend = "Отправить"
    ReqSent = "Запрос отправлен SI NEWS: {0}. Спасибо!"
    ReqTitle = "Запросить SI PRESET"
    ReqWants = "Что вы хотите?"
    TelemetryOff = "Анонимная статистика ВЫКЛ."
    TelemetryOn = "Анонимная статистика ВКЛ: раз в неделю SI NEWS получает названия ваших игр и модели CPU/GPU и RAM (без ID, без файлов), чтобы выбрать следующие SI PRESETS."
    TelemetryTurnOff = "Выключить"
    TelemetryTurnOn = "Включить"
    TrayText = "Auto-Boost следит за вашими играми в фоне."
    TrayTitle = "SIGAME работает в трее"
    UpdateAsk = "На GitHub есть SIGAME {0} (эта копия: {1}).`n`n{2}`n`nОбновить сейчас? Настройки, резервные копии и пресеты сохранятся."
    UpdateBusy = "Загружаю SIGAME {0}..."
    UpdateDone = "SIGAME {0} установлен. SIGAME перезапускается."
    UpdateFail = "Обновление не установлено, ничего не изменено: {0}"
    UpdatedTo = "SIGAME автоматически обновлён до {0}."
    WantFps = "Больше FPS"
    WantLoad = "Быстрее загрузка"
    WantLowEnd = "Запуск на слабом ПК"
    WantStutter = "Убрать фризы / вылеты"
    WantUltra = "Графика выше пределов меню"
    WantWide = "Ultrawide / 144 Гц+"
    WhatsNew = "SIGAME автоматически обновлён до {0}.`n`nЧто нового:`n{1}"
}
$script:SIFpsText['ru'] = @{
    BtnFps = "FPS"
    FpsAutoAsk = "Измерять FPS автоматически при каждом запуске игры через ИГРАТЬ?`n`nSIGAME ждёт 90 с, пока игра загрузится, измеряет 60 с без всплывающих окон, затем показывает короткое уведомление и сохраняет карточку результата. Да = вкл, Нет = выкл (кнопка FPS продолжает работать)."
    FpsAutoDone = "{0}: в среднем {1} FPS, 1% low {2} FPS."
    FpsAutoVBetter = "Быстрее, чем в прошлый раз."
    FpsAutoVMixed = "Смешанный результат по сравнению с прошлым разом."
    FpsAutoVNoise = "Реальных изменений по сравнению с прошлым разом нет."
    FpsAutoVWorse = "Медленнее, чем в прошлый раз: когда вы закроете игру, SIGAME спросит, отменить ли пресет, добавленный после."
    FpsBest = "`n`nЛучшее из последних измерений ({0}): в среднем {1} FPS, 1% low {2} FPS ({3}){4}"
    FpsBestSet = ", SI PRESETS: {0}"
    FpsBoundBal = "`n`nУзкое место: баланс (видеокарта занята {0}% каждого кадра)."
    FpsBoundCPU = "`n`nУзкое место: CPU или лимит FPS (видеокарта занята лишь {0}% каждого кадра). Сначала проверьте лимит FPS / V-Sync; повышение графики здесь почти не снижает FPS."
    FpsBoundGPU = "`n`nУзкое место: GPU (видеокарта занята {0}% каждого кадра). Для большего FPS снизьте разрешение, тени или качество апскейлинга; настройки CPU не помогут."
    FpsBusy = "Измерение FPS уже идёт."
    FpsCard = "`n`nКарточка результата сохранена в {0} и скопирована: вставьте её в Discord или Reddit через Ctrl+V."
    FpsCompare = "`n`nПрошлое измерение ({0}): в среднем {1} FPS, 1% low {2} FPS`nИзменение: среднее {3}, 1% low {4}"
    FpsGetTool = "Чтобы измерять FPS, SIGAME загружает PresentMon (Intel, открытый код MIT, 1 МБ) с его официальной страницы GitHub и проверяет отпечаток SHA-256.`n`nЗагрузить сейчас?"
    FpsInput = "`nОт ввода до экрана: {0} мс (медиана, по нажатиям клавиш и мыши во время измерения)."
    FpsKeyNoGame = "Ни одна игра из списка SIGAME не запущена."
    FpsKeyNoTool = "Сначала один раз нажмите FPS в SIGAME, чтобы получить PresentMon."
    FpsKeyStart = "{0}: измеряю {1} с, продолжайте играть."
    FpsNoFrames = "От {0} не приходят кадры: держите игру на экране во время измерения и попробуйте снова."
    FpsNotRun = "{0} не запущена.`n`nЗапустите игру, затем нажмите FPS: SIGAME подождёт {1} с, чтобы вы вернулись в игру, и измерит {2} с, пока вы играете."
    FpsPresets = "`n`nАктивные SI PRESETS: {0}"
    FpsPro = "`n0.1% low: {0} FPS`nСамый медленный кадр: {1} мс`nФризы: {2} (кадры медленнее медианы более чем в 2 раза)"
    FpsProShort = "`nСамый медленный кадр: {0} мс`nФризы: {1} (кадры медленнее медианы более чем в 2 раза)"
    FpsResult = "{0}`n`nВ среднем: {1} FPS`n1% low: {2} FPS`n({3} кадров за {4} с)"
    FpsShared = "`n`nАнонимная статистика ВКЛ: эти числа отправлены SI NEWS вместе с моделями CPU/GPU (без файлов, без ID)."
    FpsStart = "Измерение FPS для {0}`n`nВернитесь в игру и играйте как обычно. Через {1} с начнётся замер на {2} с; затем SIGAME покажет результат."
    FpsStatus = "Измеряю FPS {0}... вернитесь в игру и играйте."
    FpsStutCmp = "`nФризы раньше: {0}, сейчас: {1}"
    FpsTip = "Измеряет FPS этой игры, пока вы играете (60 с). Измерьте до и после SI PRESET."
    FpsTitle = "SIGAME FPS"
    FpsToolBad = "Загрузка PresentMon не удалась или отпечаток не совпал: ничего не запущено."
    FpsUndoAsk = "После SI PRESET {0} FPS упал.`n`nВернуть исходные настройки сейчас (отменить)? Затем перезапустите игру и измерьте снова."
    FpsUndoDone = "SI PRESET {0} отменён: исходные настройки восстановлены. Перезапустите игру и измерьте снова."
    FpsVBetter = "`n`nИтог: быстрее, чем прошлое измерение."
    FpsVMixed = "`n`nИтог: смешанный. Среднее и 1% low изменились в разные стороны: измерьте снова в том же месте игры."
    FpsVNoise = "`n`nИтог: реальных изменений нет. SIGAME учитывает только изменения больше {0}% в среднем или в 1% low."
    FpsVUnsteady = "`n`nИтог: явного изменения нет. Даже внутри одного измерения без изменений среднее колебалось на {0}%, а 1% low на {1}%: меньшие разницы не учитываются. Измерьте снова в той же сцене, ничего больше не открывая."
    FpsVWorse = "`n`nИтог: медленнее, чем прошлое измерение. Отмените последний пресет или настройку и измерьте снова."
}
$script:SIGuardText['ru'] = @{
    Line = "GUARD: выключено оптимизаций: {0} ({1}). Нажмите {2}, чтобы применить их снова."
    Title = "SIGAME GUARD"
}
$script:SIProText['ru'] = @{
    BtnDriver = "Страница драйвера {0}"
    BtnExport = "Экспорт профиля"
    BtnImport = "Импорт профиля"
    BtnWhatsNew = "Что нового"
    BtnZip = "Zip для поддержки"
    DriverTip = "Открывает официальную страницу загрузки драйверов производителя GPU."
    ExportDone = "Профиль сохранён:`n{0}"
    Gpu = "GPU: {0}  -  драйвер {1} ({2})"
    HintBattery = "{0} запущена от батареи. Для полной скорости подключите зарядку."
    HintPreset = "SI PRESET `"{1}`" для {0} готов, но ещё не применён. Откройте SIGAME > SI PRESETS."
    ImportBad = "Этот файл не является профилем SIGAME."
    ImportDone = "Профиль импортирован: игр в списке ускорения: {0}."
    ImportPreset = "В этом профиле SI PRESETS: {0} для игр, найденных здесь и ещё не применённых. Применить сейчас? Для каждого будет запрос."
    LaunchOpt = "Для {0} нужен ещё один шаг: параметр запуска {1} скопирован.`n`nВ Steam: правый клик по игре > Свойства > Параметры запуска, вставьте (Ctrl+V)."
    NoNotes = "Заметок пока нет: они появятся после следующего обновления."
    PowerAc = "Питание: от сети."
    PowerBat = "Питание: от батареи ({0}%). Подключите зарядку перед игрой: многие ноутбуки ограничивают CPU и GPU от батареи."
    PowerNone = "Питание: батареи нет (настольный ПК)."
    ProfileTip = "Ваш список ускорения, применённые SI PRESETS и выбор анонимной статистики в одном файле: сохраните его или импортируйте после новой установки."
    Title = "ПРОВЕРКА ПК И PRO-ИНСТРУМЕНТЫ"
    VoteDown = "Этот пресет мне не подошёл"
    VoteLocal = "Голос за {0} сохранён здесь; анонимная статистика выключена, поэтому он не отправлен."
    VoteThanks = "Спасибо, голос за {0} отправлен."
    VoteUp = "Этот пресет помог"
    ZipDone = "Сохранено на рабочем столе:`n{0}`n`nВнутри отчёт и логи SIGAME. Паролей нет; в логах могут быть пути к папкам: проверьте перед отправкой."
    ZipFail = "Не удалось создать zip для поддержки: {0}"
    ZipTip = "Собирает отчёт и логи SIGAME в один zip на рабочем столе, чтобы приложить его к issue на GitHub."
}
$script:SIHudTextMore['ru'] = @{
    AuditInitSub = "Проверяю настройки системы, сетевую задержку и установленные игры..."
    AuditInitTitle = "Сканирую ПК..."
    AuditNeedFmt = "Статус ПК: НУЖНА ОПТИМИЗАЦИЯ ({0}% - настройки {1}/{2}, игры {3}/{4})"
    AuditOptFmt = "Статус ПК: ОПТИМИЗИРОВАН НА {0}% (настройки {1}/{2}, игры {3}/{4})"
    AuditPartFmt = "Статус ПК: ЧАСТИЧНО ОПТИМИЗИРОВАН ({0}% - настройки {1}/{2}, игры {3}/{4})"
    AuditSubNeedFmt = "Найден профиль: {0}. Готово оптимизаций: {1}. Нажмите {2}, чтобы оптимизировать всё автоматически."
    AuditSubOptFmt = "Активный профиль: {0}. ПК и игры настроены на максимальную производительность."
    AutoStartWindows = "Запускать вместе с Windows (свёрнуто в трей, с Auto-Boost)"
    BadgeActive = "[АКТИВНО]"
    BadgePending = "[ОЖИДАЕТ]"
    BarGames = "Игры и GPU на максимум"
    BarKernel = "Ядро и система"
    BtnAddGame = "+ ДОБАВИТЬ ИГРУ (.EXE)"
    BtnInspect = "ПРОВЕРИТЬ"
    BtnOptimize = "ОПТИМИЗИРОВАТЬ"
    BtnPlay = "ИГРАТЬ"
    BtnRebootNow = "ПЕРЕЗАГРУЗИТЬ"
    BtnTest = "ТЕСТ"
    BtnUndo = "ОТМЕНИТЬ ВСЁ"
    Card1Title = "1. ИЗМЕРЕНИЕ FRAME TIME И АКТИВНЫЕ НАСТРОЙКИ ЯДРА"
    Card2Sub = "Оптимизация даёт всем играм GPU высокой производительности, высокий приоритет CPU/IO, отсутствие задержки во весь экран и RAM Auto-Boost."
    Card2Title = "2. НАЙДЕННЫЕ ИГРЫ"
    Card2TitleFmt = "2. НАЙДЕННЫЕ ИГРЫ ({0} ВСЕГО, {1} ОПТИМИЗИРОВАНО)"
    DiskFreeFmt = "{0} (свободно {1} ГБ)"
    GameNeedBadge = "[НУЖНА ОПТИМИЗАЦИЯ]"
    GameOptBadge = "[ОПТИМИЗИРОВАНО]"
    GamesEmpty = "Игры из магазинов не найдены автоматически. Добавьте любую игру кнопкой `"+ ДОБАВИТЬ ИГРУ (.EXE)`"."
    GaugePing = "PING МС"
    GaugeReactivity = "ОТЗЫВЧИВОСТЬ %"
    GaugeTimer = "ТАЙМЕР МС"
    HeaderBackupInit = "Резервная копия: проверка..."
    HeaderRestoreInit = "Точка восстановления: проверка..."
    HealthChecking = "Проверяю игровое здоровье (драйвер GPU, VBS, файл подкачки)..."
    HwDetecting = "Определяю оборудование..."
    HwSummaryFmt = "CPU: {0}`nGPU: {1}`nRAM: {2}  |  Диск: {3}  |  Профиль: {4}"
    LeftHudHeader = "ИЗМЕРЕНИЯ СИСТЕМЫ // СТАТУС ПК"
    LogHeader = "Показать подробный журнал (лог)"
    MetricStartup = "  |  Автозапуск: "
    ModeMaxFps = "МАКС. FPS"
    ModeSession = "Только эта сессия (без реестра)"
    ModeStreaming = "Стриминг"
    RamDoneFmt = "RAM Panic Boost готов: освобождено +{0} МБ (Standby List + Working Set), таймер 0.5 мс."
    ReadyStatusFmt = "Готово. Нажмите {0}, чтобы автоматически оптимизировать ПК, сеть и игры."
    RebootBannerText = "Рекомендуется перезагрузка, чтобы включить HAGS, BCD и приоритет CPU 26hex."
    RebootConfirmMsg = "Перезагрузить Windows сейчас, чтобы применить все оптимизации оборудования и сети?"
    RebootConfirmTitle = "Перезагрузка Windows"
    RightHudHeader = "ДИАГНОСТИКА ОБОРУДОВАНИЯ И ИГРОВОЙ РЕЖИМ"
    StatusStarting = "Запуск..."
    SubHeader = "CYBER-HUD ОПТИМИЗАТОР ЯДРА И КИБЕРСПОРТА"
    TabDashboard = "ПАНЕЛЬ HUD"
    TabInspect = "ПРОЗРАЧНОСТЬ И АНТИЧИТ"
    TabKernel = "ЯДРО И НАСТРОЙКИ"
    TabRam = "ОЧИСТКА RAM"
    TrustInit = "ЗАЩИТА SIGAME: автоматическая JSON-копия + точка восстановления + античит 100% безопасно"
    UndoConfirmMsg = "Восстановить все исходные настройки ПК и игр из резервной копии?"
    UndoConfirmTitle = "Отменить всё"
    UndoDoneMsg = "Все изменения (включая настройки Hard/BCD) отменены."
}
$script:SITweakText['ru'] = @{
    GameMode = @("Игровой режим", "Windows отдаёт приоритет и ресурсы запущенной игре.")
    MouseAcceleration = @("Ускорение мыши", "Выключает ускорение мыши, чтобы указатель не проскакивал мимо цели.")
    BackgroundApps = @("Фоновые приложения", "Запрещает приложениям Microsoft Store работать в фоне.")
    VisualEffects = @("Визуальные эффекты", "Ставит визуальные эффекты на наилучшее быстродействие.")
    DeliveryOptimization = @("Оптимизация доставки", "Запрещает Windows раздавать обновления другим ПК через ваш интернет.")
    Telemetry = @("Телеметрия", "Выключает телеметрию Microsoft, службы отчётов об ошибках и рекламный ID.")
    ActivityHistory = @("Журнал действий", "Запрещает Windows публиковать и отправлять ваши действия.")
    MultiplaneOverlay = @("Multiplane Overlay", "Некоторые видеокарты плохо работают с оверлеями Windows. Выберите, как работает MPO.")
    Widgets = @("Мини-приложения", "Убирает панель мини-приложений с панели задач. Отмена возвращает её.")
    WindowsAI = @("Windows AI / Recall", "Скрывает настройки ИИ и выключает функцию Recall и службы ИИ.")
    UltimatePerformance = @("Максимальная производительность", "Добавляет и включает схему питания `"Максимальная производительность`". На ноутбуках пропускается.")
    GameDVR = @("Запись Game Bar", "Выключает фоновую запись Game Bar, чтобы игры не записывались скрытно.")
    HAGS = @("Аппаратное планирование GPU", "Планирование графического процессора с аппаратным ускорением (HAGS). Нужна перезагрузка.")
    WindowedGameOptimizations = @("Оптимизация игр в окне", "Windows применяет оптимизации полноэкранного режима и к играм в окне.")
    MemoryIntegrity = @("Целостность памяти", "Изоляция ядра (HVCI). Только показ: SIGAME её не меняет.")
    TCPAutoTuning = @("Автонастройка окна приёма TCP", "Позволяет окну приёма TCP расти почти в любой ситуации. По умолчанию в Windows `"normal`".")
    DNSServer = @("DNS-сервер", "Задаёт DNS для используемого сетевого адаптера. Сначала сделайте тест DNS в разделе Дополнительно.")
    NetworkThrottling = @("Индекс ограничения сети", "Windows резервирует 10% сети для фона. Эта настройка убирает резерв. Нужна перезагрузка.")
    SystemResponsiveness = @("Отзывчивость системы", "Windows резервирует 20% процессора для фона. Эта настройка снижает его до 10%, игре достаётся больше. Нужна перезагрузка.")
    TransparencyEffects = @("Эффекты прозрачности", "Выключает прозрачность окон, тот же пункт, что в Параметры > Персонализация > Цвета.")
    HibernationOff = @("Гибернация", "Выключает гибернацию и освобождает место hiberfil.sys. Не рекомендуется для ноутбуков.")
    TaskbarEndTask = @("Снять задачу на панели задач", "Добавляет `"Завершить задачу`" в меню правого клика панели задач, чтобы закрыть зависшую игру одним кликом. Только Windows 11.")
    MmcssGamesTask = @("Приоритет задачи Games (MMCSS)", "Задаёт задаче Games в Windows категорию High, приоритет 6 и высокий приоритет I/O. Отмена возвращает ваши значения. Нужна перезагрузка.")
    LongPaths = @("Длинные пути к файлам (больше 260 символов)", "Разрешает Windows и поддерживающим приложениям пути длиннее 260 символов, и глубокие папки модов и игр больше не падают с ошибкой слишком длинного пути. Отмена возвращает ваше значение.")
    VerboseStatus = @("Подробные сообщения при запуске и выключении", "Windows показывает, что делает при запуске, выключении, входе и выходе, и видно, какой шаг медленный или завис. Отмена возвращает ваше значение.")
    CrashNoAutoReboot = @("Оставаться на синем экране после сбоя", "После системного сбоя ПК остаётся на синем экране вместо мгновенной перезагрузки, и можно прочитать код остановки с драйвером, из-за которого упала игра. Отмена возвращает ваше значение.")
    AccessHotkeysOff = @("Ярлык залипания клавиш выключен в играх", "Выключает сочетания, которые открывают залипание клавиш (SHIFT пять раз), фильтрацию ввода (правый SHIFT восемь секунд) и озвучивание переключения (удержание NUM LOCK), и игра больше не выбрасывает на рабочий стол. Сами функции остаются как есть. Отмена возвращает сочетания.")
    NtfsLastAccessOff = @("Время последнего доступа NTFS выключено", "Windows перестаёт обновлять отметку времени последнего доступа каждой папки при просмотре папок на диске NTFS, и просмотр больших папок игр и модов меньше пишет на диск. Отмена возвращает ваше значение. Нужна перезагрузка.")
    PcieAspmOff = @("Энергосбережение линий PCIe выключено", "Устанавливает управление питанием состояния связи PCI Express в активной схеме электропитания на Откл. от сети и от батареи, чтобы простаивающие линии PCIe (видеокарта, NVMe-диск) не переходили в состояния низкого энергопотребления. Расход энергии выше, особенно на ноутбуках. UNDO возвращает прежние значения.")
    DiskIdleOff = @("Жесткий диск никогда не отключается", "Ставит «Отключать жесткий диск через» в активной схеме электропитания на 0 = никогда, от сети и от батареи, чтобы жесткий диск не останавливался и не раскручивался снова, пока с него загружается игра. Больше расход энергии, особенно на ноутбуках. UNDO возвращает ваши прежние значения.")
    CoreParkingOff = @("Парковка ядер CPU выключена", "Ставит минимум непаркованных ядер (CPMinCores) в активной схеме электропитания на 100%, от сети и от батареи: Microsoft указывает, что при 100% алгоритм парковки ядер отключен, поэтому все логические процессоры остаются активными. На CPU с двумя классами ядер то же делается и для второго класса. Больше расход энергии. UNDO возвращает ваши прежние значения.")
    MinProcessorState100 = @("Минимальное состояние процессора 100% от сети", "Ставит «Минимальное состояние процессора» в активной схеме электропитания на 100% при работе от сети, чтобы во время игры CPU не опускался ниже состояния полной производительности. На CPU с двумя классами ядер то же делается и для второго класса. Значения от батареи не меняются. Больше расход энергии и нагрев. UNDO возвращает ваши прежние значения.")
    BoostAggressive = @("Режим ускорения процессора Агрессивный от сети", "Ставит «Режим повышения производительности процессора» в активной схеме электропитания на Агрессивный при работе от сети. Microsoft указывает, что в режиме Агрессивный система выбирает максимальное ускорение на процессорах CPPC (в режиме Включено выбирает целевое ускорение). Значения от батареи не меняются. Больше расход энергии и нагрев. UNDO возвращает ваше прежнее значение.")
    AhciLinkActive = @("Энергосбережение канала SATA выключено от сети", "Ставит «Управление питанием канала AHCI - HIPM/DIPM» в активной схеме электропитания на Активно при работе от сети: Microsoft указывает, что в режиме Активно управление питанием канала не используется для дисков и SSD, подключенных через AHCI (SATA). Значение от батареи не меняется. UNDO возвращает ваше прежнее значение.")
    DeviceIdlePerformance = @("Политика простоя устройств Производительность от сети", "Ставит «Политику простоя устройств» в активной схеме электропитания на Производительность при работе от сети: Microsoft указывает, что в этом режиме для устройств, за которыми следит диспетчер питания ядра Windows, используются тайм-ауты простоя для производительности, а не для экономии. Значение от батареи не меняется. UNDO возвращает ваше прежнее значение.")
    EnergyPreferencePerformance = @("Энергопредпочтение CPU на производительность от сети", "Ставит PerfEnergyPreference активной схемы электропитания на 0 при работе от сети, для каждого класса процессоров: Microsoft указывает, что 0 программирует регистр энергопредпочтения в пользу производительности. Действует на системах с CPPC версии 2 и включенным автономным режимом. Значение от батареи не меняется. UNDO возвращает ваши прежние значения.")
    IncreasePolicyRocket = @("Рост частоты CPU сразу до максимума от сети", "Ставит PerfIncreasePolicy активной схемы электропитания на Rocket при работе от сети, для каждого класса процессоров: Microsoft указывает, что это значение выбирает самое быстрое состояние производительности, когда CPU нужно больше мощности, а не повышает его ступенями. Microsoft отмечает, что это не относится к системам с включенными автономными состояниями производительности. Значение от батареи не меняется. UNDO возвращает ваши прежние значения.")
    LatencyHintMax = @("Полная скорость CPU при клике и касании от сети", "Ставит PerfLatencyHint активной схемы электропитания на 100% при работе от сети, для каждого класса процессоров: Microsoft указывает, что подсказки чувствительности к задержке возникают при таких событиях, как отпускание кнопки мыши и сенсорные жесты, и тогда производительность всей системы поднимается до заданного уровня. Значение от батареи не меняется. UNDO возвращает ваши прежние значения.")
    DutyCyclingOff = @("Duty cycling CPU выключен от сети", "Ставит DutyCycling активной схемы электропитания на Отключено при работе от сети: Microsoft указывает, что в этом режиме duty cycling процессора не разрешен (на системах, которые его поддерживают). Значение от батареи не меняется. UNDO возвращает ваше прежнее значение.")
    WakeTimersOff = @("Таймеры пробуждения выключены (схема питания)", "Задает в активной схеме питания «Разрешить таймеры пробуждения» (RTCWAKE) значение «Отключить» от сети и от батареи, чтобы запланированные задачи больше не выводили ПК из сна. Значения Windows: 0 = Отключить, 1 = Включить, 2 = Только важные таймеры пробуждения. Microsoft описывает в msched.admx, что если политика пробуждения ОС явно отключена, политика пробуждения автоматического обслуживания не действует. UNDO возвращает прежние значения.")
    FastStartupOff = @("Быстрый запуск выключен", "Ставит HiberbootEnabled на 0 — значение, которое Microsoft указывает для отключения быстрого запуска, поэтому Завершение работы больше не использует быстрый запуск. UNDO возвращает ваше прежнее значение.")
    PowerThrottlingOff = @("Power Throttling выключен", "Включает политику Microsoft Turn off Power Throttling. Microsoft указывает: если включить эту политику, Power Throttling выключается; если отключить или не настраивать ее, этим параметром управляют пользователи. Microsoft указывает эту политику для выпусков Pro, Enterprise и Education. UNDO возвращает прежнее значение.")
    FeedbackNotificationsOff = @("Без уведомлений об отзывах", "Включает политику Microsoft Do not show feedback notifications. Microsoft указывает: если включить эту политику, пользователи больше не видят уведомления с запросом отзыва через приложение Центр отзывов. UNDO возвращает прежнее значение.")
    TailoredExperiencesOff = @("Без персонализации по диагностическим данным", "Включает для вашего пользователя политику Microsoft Do not use diagnostic data for tailored experiences. Microsoft указывает: если включить эту политику, Windows не использует диагностические данные этого устройства для настройки содержимого экрана блокировки, советов Windows, потребительских функций Microsoft и похожих функций; советы и предложения остаются, но могут быть менее релевантными. UNDO возвращает прежнее значение.")
    ThirdPartySuggestionsOff = @("Без сторонних предложений в Windows: интересное", "Включает для вашего пользователя политику Microsoft Do not suggest third-party content in Windows spotlight. Microsoft указывает, что эта политика управляет предложениями приложений и контента от сторонних издателей в функциях Windows: интересное, таких как экран блокировки, предлагаемые приложения в меню Пуск и советы Windows; предложения функций, приложений и служб Microsoft могут оставаться. UNDO возвращает прежнее значение.")
    SearchLocationOff = @("Поиск не использует местоположение", "Ставит политику Microsoft Allow search and Cortana to use location в значение не разрешено (0). Microsoft указывает, что эта политика определяет, может ли поиск и Cortana выдавать результаты с учетом местоположения, и что 0 самое строгое значение: поиск не использует местоположение. UNDO возвращает прежнее значение.")
    RemovableDriveIndexingOff = @("Без индексации съемных дисков", "Включает политику Microsoft Do not allow locations on removable drives to be added to libraries. Microsoft указывает: если включить эту политику, расположения на съемных дисках нельзя добавить в библиотеки и нельзя индексировать. UNDO возвращает прежнее значение.")
    ClipboardHistoryOff = @("Журнал буфера обмена выключен", "Ставит политику Microsoft Allow Clipboard History в значение не разрешено (0). Microsoft указывает, что эта политика определяет, можно ли хранить журнал содержимого буфера обмена в памяти, и что при отключении журнал не хранится; изменение действует сразу. Win+V больше не показывает журнал. UNDO возвращает прежнее значение.")
    CrossDeviceClipboardOff = @("Без синхронизации буфера обмена между устройствами", "Ставит политику Microsoft Allow Clipboard synchronization across devices в значение не разрешено (0). Microsoft указывает: если отключить эту политику, устройства не смогут обмениваться содержимым буфера обмена; 0 самое строгое значение, изменение действует сразу. UNDO возвращает прежнее значение.")
    CortanaOff = @("Cortana выключена", "Ставит политику Microsoft Allow Cortana в значение не разрешено (0). Microsoft указывает: если отключить этот параметр, Cortana будет выключена, а поиск по устройству останется доступным. UNDO возвращает прежнее значение.")
    FindMyDeviceOff = @("Поиск устройства выключен", "Ставит политику Microsoft Turn On/Off Find My Device в значение не разрешено (0). Microsoft указывает: когда Поиск устройства включен, устройство и его местоположение регистрируются в облаке; когда выключен, они не регистрируются и функция не работает. UNDO возвращает прежнее значение.")
    BrowserSyncOff = @("Без синхронизации параметров браузера", "Ставит политику Microsoft Do not sync browser settings в значение Disable Syncing (2). Microsoft указывает, что группа браузер больше не синхронизируется с этим ПК: группа браузер, включая журнал и избранное, не синхронизируется и выключена на странице синхронизации параметров. UNDO возвращает прежнее значение.")
    OnlineSpeechOff = @("Онлайн-распознавание речи выключено", "Ставит политику Microsoft Allow users to enable online speech recognition services в значение не разрешено (0). Microsoft указывает: если отключить эту политику, речевые службы отключаются и пользователи не могут включить их в параметрах; 0 самое строгое значение. UNDO возвращает прежнее значение.")
    AdvertisingIdPolicyOff = @("Рекламный ID выключен для всех (политика)", "Включает (1) для всего ПК политику Microsoft Turn off the advertising ID. Microsoft указывает: если включить эту политику, рекламный идентификатор выключается и приложения не могут использовать его для взаимодействия между приложениями. Обычный tweak рекламного ID меняет только вашего пользователя; это политика устройства. UNDO возвращает прежнее значение.")
    SearchHighlightsOff = @("Основные моменты поиска выключены", "Ставит политику Microsoft Allow search highlights в значение выкл (0). Microsoft указывает: отключение этого параметра выключает основные моменты поиска на домашней странице поиска и в поле поиска на панели задач (Windows 10) или в меню Пуск (Windows 11). UNDO возвращает прежнее значение.")
    WebSearchResultsOff = @("Без веб-результатов в поиске Windows", "Ставит политику Microsoft Do not search the web or display web results in Search в значение не разрешено (0). Microsoft указывает: запросы не выполняются в интернете и веб-результаты не показываются, когда пользователь ищет в Search. UNDO возвращает прежнее значение.")
    MapsAutoUpdateOff = @("Без автозагрузки карт", "Ставит политику Microsoft Turn off Automatic Download and Update of Map Data в значение принудительно выкл (0). Microsoft указывает: отключает автоматическую загрузку и обновление картографических данных; проверить можно в Система > Автономные карты. UNDO возвращает прежнее значение.")
    WerPolicyOff = @("Отчеты об ошибках Windows выключены (политика)", "Включает (1) политику Microsoft Disable Windows Error Reporting. Microsoft указывает: отчеты не собираются и не отправляются в Microsoft, когда программа перестает работать или дает сбой, а сведения о решениях недоступны в разделе Безопасность и обслуживание панели управления. UNDO возвращает прежнее значение.")
    WerAdditionalDataOff = @("Без дополнительных данных в отчетах об ошибках", "Включает (1) политику Microsoft Do not send additional data. Microsoft указывает: любые запросы Microsoft на дополнительные данные в ответ на отчет об ошибках Windows автоматически отклоняются без уведомления пользователя. UNDO возвращает прежнее значение.")
    TileNotificationsOff = @("Уведомления живых плиток выключены", "Включает (1) для вашего пользователя политику Microsoft Turn off tile notifications. Microsoft указывает: приложения и функции системы не могут обновлять свои плитки и значки плиток на начальном экране; перезагрузка не нужна. UNDO возвращает прежнее значение.")
    LinguisticDataOff = @("Без отправки данных рукописного ввода и набора в Microsoft", "Ставит политику Microsoft Improve inking and typing recognition в значение не разрешено (0). Microsoft указывает: эта политика управляет отправкой данных рукописного ввода и набора текста в Microsoft для улучшения распознавания языка и подсказок приложений и служб Windows. UNDO возвращает прежнее значение.")
    GameDvrPolicyOff = @("Запись игр выключена для всех (политика)", "Ставит для всего ПК политику Microsoft Enables or disables Windows Game Recording and Broadcasting в значение не разрешено (0). Microsoft указывает: если отключить этот параметр, запись игр Windows не разрешена. Обычный tweak Game DVR меняет только вашего пользователя; это политика устройства. UNDO возвращает прежнее значение.")
    FontProvidersOff = @("Без загрузки шрифтов из интернета", "Ставит политику Microsoft Enable Font Providers в значение не разрешено (0). Microsoft указывает: нет трафика к fs.microsoft.com, доступны только локально установленные шрифты. Действует после перезагрузки (или перезапуска службы FontCache). UNDO возвращает прежнее значение.")
    PhoneLinkOff = @("Связь телефона с ПК выключена", "Ставит политику Microsoft Phone-PC linking on this device в значение не связывать (0). Microsoft указывает: устройство нельзя связать с телефонами, оно удаляет себя из списка устройств связанных телефонов и не участвует в функции Продолжить на ПК. Действует после перезагрузки. UNDO возвращает прежнее значение.")
    SpeechModelUpdateOff = @("Без фоновой загрузки речевых моделей", "Ставит политику Microsoft Allow automatic update of Speech Data в значение не разрешено (0). Microsoft указывает: если включено (по умолчанию), устройство периодически проверяет обновленные модели распознавания и синтеза речи и загружает их со службы Microsoft через BITS; 0 останавливает эти обновления. UNDO возвращает прежнее значение.")
    NotificationMirroringOff = @("Зеркалирование уведомлений выключено", "Включает (1) для вашего пользователя политику Microsoft Turn off notification mirroring. Microsoft указывает: уведомления приложений и системы не зеркалируются на другие ваши устройства; перезагрузка не нужна. UNDO возвращает прежнее значение.")
    WiFiSenseOff = @("Без автоподключения к предлагаемым открытым хот-спотам", "Ставит политику Microsoft Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services в значение не разрешено (0). Microsoft указывает: подключение к предлагаемым открытым хот-спотам, к сетям, которыми поделились контакты, и платные службы выключаются, и пользователи не могут их включить. UNDO возвращает прежнее значение.")
    InkSuggestedAppsOff = @("Без предлагаемых приложений в Windows Ink Workspace", "Ставит политику Microsoft Allow suggested apps in Windows Ink Workspace в значение не разрешено (0). Microsoft документирует значения 0 Не разрешено и 1 (по умолчанию) Разрешено. UNDO возвращает прежнее значение.")
    CortanaAboveLockOff = @("Без голосовой Cortana на экране блокировки", "Ставит политику Microsoft Allow Cortana above lock screen в значение не разрешено (0). Microsoft указывает: если отключить, система должна быть разблокирована, чтобы пользователь мог говорить с Cortana. UNDO возвращает прежнее значение.")
    PeopleBarOff = @("Панель «Люди» выключена", "Включает (1) для вашего пользователя политику Microsoft Remove the People Bar from the taskbar. Microsoft указывает: значок «Люди» убирается с панели задач, соответствующий переключатель в параметрах панели задач исчезает, и закреплять контакты на панели нельзя. UNDO возвращает прежнее значение.")
    DriverUpdatesOff = @("Без драйверов из Центра обновления (политика)", "Включает (1) для всего ПК политику Microsoft Do not include drivers with Windows Updates. Microsoft документирует: при включении драйверы не входят в исправления качества Windows. Microsoft указывает её для Pro, Enterprise и Education (не Home). Полезно, если вы сами ставите видеодрайвер с сайта производителя. UNDO возвращает ваше прежнее значение.")
    RecallSnapshotsOff = @("Без снимков Recall (политика)", "Ставит 1 для всего ПК в политике Microsoft Turn off saving snapshots for use with Recall. Microsoft документирует: при 1 снимки для Recall не сохраняются. Microsoft указывает её для Pro, Enterprise и Education (не Home) в Windows 11 24H2 с KB5055627 и новее. Твик Windows AI / Recall скрывает настройки ИИ; этот — документированная политика устройства. UNDO возвращает ваше прежнее значение.")
    WidgetsPolicyOff = @("Виджеты выключены для всего ПК (политика)", "Ставит 0 (не разрешено) для всего ПК в политике Microsoft Allow widgets. Microsoft документирует: она действует на все виджеты, включая содержимое на панели задач. Microsoft указывает её для Pro, Enterprise и Education (не Home) в Windows 11. Твик Widgets только скрывает кнопку для вашего пользователя; этот — документированная политика устройства. UNDO возвращает ваше прежнее значение.")
    SearchBoxHistoryOff = @("Без истории поиска в Проводнике (политика)", "Включает (1) для вашего пользователя политику Microsoft Turn off display of recent search entries in the File Explorer search box. Microsoft документирует: Проводник не показывает подсказки при вводе в поле поиска и не сохраняет запросы в реестре. Microsoft указывает её для Pro, Enterprise и Education (не Home). UNDO возвращает ваше прежнее значение.")
    BackgroundAppsPolicyOff = @("Приложения Windows не работают в фоне (политика)", "Ставит Force Deny (2) для всего ПК в политике Microsoft Let Windows apps run in the background. Microsoft называет 2 самым строгим значением и предупреждает, что могут перестать приходить уведомления о сообщениях, почте и голосовой почте в приложениях Windows. Microsoft указывает её для Pro, Enterprise и Education (не Home). Твик Фоновые приложения меняет только настройку вашего пользователя; этот — документированная политика устройства. UNDO возвращает ваше прежнее значение.")
    CloudSearchOff = @("Поиск Windows без облачных источников (политика)", "Ставит 0 (не разрешено) для всего ПК в политике Microsoft Allow Cloud Search. Microsoft документирует: эта политика определяет, может ли поиск искать в облачных источниках, таких как OneDrive и SharePoint. Microsoft указывает её для Pro, Enterprise и Education (не Home). UNDO возвращает ваше прежнее значение.")
    IndexerBatteryPause = @("Индексация на паузе от батареи (политика)", "Включает (1) для всего ПК групповую политику Microsoft Prevent indexing when running on battery power to conserve energy. Microsoft документирует в Search.admx: при включении индексатор приостанавливается, когда компьютер работает от батареи; по умолчанию выключено. Для ноутбуков. UNDO возвращает ваше прежнее значение.")
    NoAutoRebootLoggedOn = @("Без автоперезагрузки обновлений при входе пользователя (политика)", "Включает (1) для всего ПК групповую политику Microsoft NoAutoRebootWithLoggedOnUsers. Microsoft документирует в WindowsUpdate.admx: при включении автоматическое обновление не перезагружает компьютер само во время запланированной установки, если пользователь вошёл в систему, а предлагает пользователю перезагрузиться. По словам Microsoft, политика действует, только если автоматическое обновление настроено на установку по расписанию (Configure Automatic Updates); иначе она ни на что не влияет. UNDO возвращает ваше прежнее значение.")
    AccountNotifStartOff = @("Без уведомлений учётной записи в Пуске (политика)", "Ставит 1 для вашего пользователя в политике Microsoft Turn off account notifications in Start (DisableAccountNotifications). Microsoft документирует: при включении Windows не отправляет уведомления, связанные с учётной записью, на плитку пользователя в меню Пуск — для учётных записей Microsoft и локальных пользователей. Microsoft указывает её для Windows 11 24H2 и новее, Pro, Enterprise и Education (не Home). UNDO возвращает ваше прежнее значение.")
    SettingsOnlineTipsOff = @("Без онлайн-советов в Параметрах (политика)", "Ставит выключено (0) для всего ПК в групповой политике Microsoft Allow Online Tips (AllowOnlineTips). Microsoft документирует в ControlPanel.admx: при выключении приложение Параметры не обращается к службам контента Microsoft за советами и справкой. UNDO возвращает ваше прежнее значение.")
    NewsFeedsPolicyOff = @("Новости и интересы на панели выключены (политика Windows 10)", "Ставит выключено (0) для всего ПК в групповой политике Microsoft EnableFeeds (новости и интересы на панели задач). Microsoft документирует в Feeds.admx: эта политика определяет, разрешены ли новости и интересы на устройстве. Это лента панели задач Windows 10; для Windows 11 есть твик политики виджетов. UNDO возвращает ваше прежнее значение.")
    LockScreenToastsOff = @("Без всплывающих уведомлений на экране блокировки (политика)", "Включает (1) для вашего пользователя групповую политику Microsoft NoToastApplicationNotificationOnLockScreen. Microsoft документирует в WPN.admx: при включении приложения не могут показывать всплывающие уведомления на экране блокировки, перезагрузка компьютера или служб не нужна. UNDO возвращает ваше прежнее значение.")
    CloudNotificationsOff = @("Без сети для уведомлений (WNS, политика)", "Включает (1) для всего ПК групповую политику Microsoft NoCloudApplicationNotification. Microsoft документирует в WPN.admx: она отключает связь между Windows и службами push-уведомлений Windows (WNS); приложения и системные функции не получают уведомления из сети через WNS или API опроса, а приложения не могут опрашивать свои службы для обновления плиток. Уведомления, которые приложения на ПК создают через локальные вызовы API, продолжают работать. Перезагрузка не нужна. Внимание: push-уведомления приложений Store прекратятся. UNDO возвращает ваше прежнее значение.")
    AppTelemetryOff = @("Телеметрия приложений выключена (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить телеметрию приложений» (AITEnable = 0). Microsoft документирует в AppCompat.admx: телеметрия приложений — механизм, который отслеживает анонимное использование определенных компонентов Windows приложениями, а эта политика останавливает сбор этих данных. Действует для приложений, запущенных после; чтобы остановить ее для всех приложений, Microsoft советует перезагрузить ПК. UNDO возвращает ваше прежнее значение.")
    StepsRecorderOff = @("Средство записи действий выключено (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить средство записи действий» (DisableUAR = 1). Microsoft документирует в AppCompat.admx: средство записи действий ведет запись шагов пользователя, включая ввод с клавиатуры и мыши, данные интерфейса и снимки экрана; эти данные могут использовать системы обратной связи, например отчеты об ошибках Windows. При включенной политике средство записи действий отключено. UNDO возвращает ваше прежнее значение.")
    CeipOff = @("Программа улучшения качества выключена (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить программу улучшения качества программного обеспечения Windows» (CEIPEnable = 0). Microsoft документирует в ICM.admx: программа собирает сведения о конфигурации оборудования и использовании ПО и служб, чтобы выявлять тенденции и шаблоны использования; при включенной политике все пользователи исключены из программы. В AppCompat.admx также сказано, что при выключенной программе телеметрия приложений тоже выключена. UNDO возвращает ваше прежнее значение.")
    AutoPlayOffAllDrives = @("Автозапуск выключен на всех дисках (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить автозапуск» со значением «Все диски» (NoDriveTypeAutoRun = 255). Microsoft документирует в AutoPlay.admx: автозапуск начинает читать диск сразу после вставки носителя, поэтому файлы установки программ и музыкальные или аудионосители запускаются сразу; эта политика отключает автозапуск на съемных дисках и CD-ROM или на всех дисках, этот твик использует «Все диски». Она не может включить автозапуск там, где он отключен по умолчанию. UNDO возвращает ваше прежнее значение.")
    AutorunCommandsOff = @("Никогда не выполнять команды AutoRun (политика)", "Задает для всего ПК групповую политику Microsoft «Задать поведение по умолчанию для AutoRun» со значением «Не выполнять команды автозапуска» (NoAutorun = 1). Microsoft документирует в AutoPlay.admx: команды AutoRun обычно хранятся в файлах autorun.inf и запускают программы установки или другие процедуры; выполнение кода без ведома пользователя — проблема безопасности, и начиная с Windows Vista по умолчанию система спрашивает пользователя. С этим выбором команды автозапуска полностью отключены. UNDO возвращает ваше прежнее значение.")
    HandwritingSharingOff = @("Образцы рукописного ввода не передаются (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить общий доступ к данным персонализации рукописного ввода» (PreventHandwritingDataSharing = 1). Microsoft документирует в ShapeCollector.admx: средство персонализации распознавания рукописного ввода позволяет пользователям планшетных ПК подстроить распознавание под свой почерк с помощью образцов; средство может по желанию передавать эти образцы в Microsoft и отправляет отчеты в Microsoft по защищенному соединению; при включенной политике пользователи не могут выбрать передачу образцов в Microsoft. UNDO возвращает ваше прежнее значение.")
    HandwritingErrorReportsOff = @("Отчеты об ошибках рукописного ввода выключены (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить отчеты об ошибках распознавания рукописного ввода» (PreventHandwritingErrorReports = 1). Microsoft документирует в InkWatson.admx: это средство позволяет сообщать об ошибках, найденных в панели ввода планшетного ПК, создает отчеты об ошибках и отправляет их в Microsoft по защищенному соединению; при включенной политике пользователи не могут запустить средство или отправить отчеты об ошибках в Microsoft. UNDO возвращает ваше прежнее значение.")
    WebWizardDownloadOff = @("Без загрузки поставщиков для веб-мастеров (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить загрузку из Интернета для мастеров веб-публикаций и интернет-заказов» (NoWebServices = 1). Microsoft документирует в ICM.admx: эти мастера позволяют выбрать компании-поставщики услуг, например онлайн-хранилище и печать фотографий; по умолчанию Windows показывает поставщиков, загруженных с сайта Windows, и поставщиков из реестра; при включенной политике Windows не загружает поставщиков и показывает только кэшированных в локальном реестре. UNDO возвращает ваше прежнее значение.")
    WebWizardTasksOff = @("Задачи «Заказ отпечатков» и «Опубликовать в Интернете» выключены (политика)", "Задает для всего ПК две групповые политики Microsoft: «Отключить задачу заказа отпечатков фотографий» (NoOnlinePrintsWizard = 1) и «Отключить задачу публикации файлов и папок в Интернете» (NoPublishingWizard = 1). Microsoft документирует в ICM.admx: мастер заказа отпечатков через Интернет и мастер веб-публикаций загружают список поставщиков, чтобы пользователи могли заказать отпечатки или опубликовать содержимое в Интернете; при включенных политиках эти задачи удаляются из папок Windows. UNDO возвращает ваши прежние значения.")
    LockScreenCameraOff = @("Без камеры на экране блокировки (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить включение камеры на экране блокировки» (NoLockScreenCamera = 1). Microsoft документирует в ControlPanelDisplay.admx: по умолчанию пользователи могут включить вызов доступной камеры на экране блокировки; при включенной политике переключатель камеры экрана блокировки в параметрах ПК отключен и камеру нельзя вызвать на экране блокировки. UNDO возвращает ваше прежнее значение.")
    LockScreenSlideshowOff = @("Без слайд-шоу на экране блокировки (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить включение слайд-шоу на экране блокировки» (NoLockScreenSlideshow = 1). Microsoft документирует в ControlPanelDisplay.admx: по умолчанию пользователи могут включить слайд-шоу, которое запускается после блокировки компьютера; при включенной политике пользователи не могут изменить параметры слайд-шоу в параметрах ПК и слайд-шоу никогда не запускается. UNDO возвращает ваше прежнее значение.")
    StoreOpenWithOff = @("Без поиска в Store в окне «Открыть с помощью» (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить доступ к Store» (NoUseStoreOpenWith = 1). Microsoft документирует в ICM.admx: когда пользователь открывает тип файла или протокол, не сопоставленный ни одному приложению на компьютере, он может выбрать локальное приложение или найти его через службу Store; при включенной политике пункт «Найти приложение в Store» в окне «Открыть с помощью» удаляется. UNDO возвращает ваше прежнее значение.")
    HttpPrintingOff = @("Без печати по HTTP (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить печать через HTTP» (DisableHTTPPrinting = 1). Microsoft документирует в ICM.admx: печать через HTTP позволяет клиенту печатать на принтеры в интрасети и Интернете; политика влияет только на клиентскую сторону, и при ее включении клиент не может печатать на интернет-принтеры через HTTP. UNDO возвращает ваше прежнее значение.")
    WebPnPDownloadOff = @("Без загрузки драйверов печати по HTTP (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить загрузку драйверов печати по HTTP» (DisableWebPnPDownload = 1). Microsoft документирует в ICM.admx: политика определяет, может ли клиент загружать пакеты драйверов печати по HTTP; она запрещает только загрузку драйверов, еще не установленных локально, и не мешает печати по HTTP; при ее включении драйверы печати нельзя загрузить по HTTP. UNDO возвращает ваше прежнее значение.")
    EventViewerLinksOff = @("Без ссылок Events.asp в просмотре событий (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить ссылки Events.asp в средстве просмотра событий» (MicrosoftEventVwrDisableLinks = 1). Microsoft документирует в ICM.admx: средство просмотра событий обычно превращает URL HTTP(S) в гиперссылки и добавляет к событиям компонентов Microsoft ссылку «Дополнительные сведения», которая отправляет сведения о событии в Microsoft; с этой политикой гиперссылки в описании событий не активируются и текст «Дополнительные сведения» не отображается. UNDO возвращает ваше прежнее значение.")
    StartRecentlyAddedOff = @("Без списка «Недавно добавленные» в «Пуске» (политика)", "Задает для всего ПК групповую политику Microsoft «Удалить список недавно добавленных приложений из меню Пуск» (HideRecentlyAddedApps = 1). Microsoft документирует в StartMenu.admx: с этой политикой меню «Пуск» не показывает список «Недавно добавленные» с недавно установленными приложениями, а соответствующий параметр в «Параметрах» тоже отключается. UNDO возвращает ваше прежнее значение.")
    StartMostUsedOff = @("Без списка «Часто используемые» в «Пуске» (политика)", "Задает для всего ПК групповую политику Microsoft «Показать или скрыть список часто используемых приложений в меню Пуск» в значение «Скрыть» (ShowOrHideMostUsedApps = 2). Microsoft документирует в StartMenu.admx: «Скрыть» принудительно скрывает список «Часто используемые» в «Пуске» независимо от настроек пользователя, и пользователь не может снова включить его в приложении «Параметры». UNDO возвращает ваше прежнее значение.")
    NewAppAlertOff = @("Без уведомления о новом установленном приложении (политика)", "Задает для всего ПК групповую политику Microsoft «Не показывать уведомление об установке нового приложения» (NoNewAppAlert = 1). Microsoft документирует в WindowsExplorer.admx: политика убирает уведомление о сопоставлениях новых приложений для типов файлов (например, *.txt) или протоколов (например, http:); при ее включении уведомление не показывается, даже если новое установленное приложение может обработать открытый тип файла или протокол. UNDO возвращает ваше прежнее значение.")
    RecentDocsHistoryOff = @("Без журнала недавних документов (политика)", "Задает для всего ПК групповую политику Microsoft «Не хранить журнал недавно открывавшихся документов» (NoRecentDocsHistory = 1). Microsoft документирует в StartMenu.admx: Windows и программы Windows не создают ярлыки открытых документов, существующие сохраняют, но не показывают, меню «Недавние элементы» очищается, программы Windows не показывают ярлыки внизу меню «Файл», а списки переходов «Пуска» и панели задач не показывают недавно или часто используемые файлы, папки и сайты. UNDO возвращает ваше прежнее значение.")
    CrossDeviceOff = @("Без взаимодействия между устройствами (политика)", "Задает для всего ПК групповую политику Microsoft «Продолжить работу на этом устройстве» в значение «Отключено» (EnableCdp = 0). Microsoft документирует в GroupPolicy.admx: при отключенной политике устройство Windows не может быть обнаружено другими устройствами и не может участвовать во взаимодействии между устройствами; изменения политики вступают в силу после перезагрузки. UNDO возвращает ваше прежнее значение.")
    LogonClearBackground = @("Четкий фон входа (политика)", "Задает для всего ПК групповую политику Microsoft «Показывать четкий фон входа» (DisableAcrylicBackgroundOnLogon = 1). Microsoft документирует в Logon.admx: политика отключает эффект матового стекла (акрил) на фоновом изображении входа, и изображение показывается без размытия. UNDO возвращает ваше прежнее значение.")
    InventoryCollectorOff = @("Без сборщика инвентаризации (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить сборщик инвентаризации» (DisableInventory = 1). Microsoft документирует в AppCompat.admx: сборщик инвентаризации учитывает приложения, файлы, устройства и драйверы системы и отправляет сведения в Microsoft для диагностики проблем совместимости; при включенной политике он отключается, данные не отправляются, и сбор данных об установке через помощника по совместимости программ тоже отключается. Политика не действует, если программа улучшения качества программного обеспечения уже отключена. UNDO возвращает ваше прежнее значение.")
    ProgramCompatAssistantOff = @("Без помощника по совместимости программ (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить помощника по совместимости программ» (DisablePCA = 1). Microsoft документирует в AppCompat.admx: PCA отслеживает запускаемые приложения и предлагает решения при обнаружении возможной проблемы совместимости; при включенной политике PCA отключается, и решения для известных проблем совместимости больше не предлагаются. По словам Microsoft, отключение может быть полезно администраторам, которым нужна более высокая производительность и которые уже знают о проблемах совместимости своих приложений. UNDO возвращает ваше прежнее значение.")
    SettingSyncOff = @("Без синхронизации параметров (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать» в значение «Включено» (DisableSettingSync = 2), параметр «Разрешить пользователям включать синхронизацию» не отмечен (DisableSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: синхронизация с этим ПК и на него запрещается, «Синхронизация параметров» выключается и отключается, и ни одна группа параметров на ПК не синхронизируется. UNDO возвращает ваши прежние значения.")
    OneSettingsOff = @("Без загрузок OneSettings (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить загрузки OneSettings» (DisableOneSettingsDownloads = 1). Microsoft документирует в DataCollection.admx: при включенной политике Windows не пытается подключиться к службе OneSettings; если она отключена или не настроена, Windows периодически подключается к службе OneSettings для загрузки параметров конфигурации. UNDO возвращает ваше прежнее значение.")
    WerLoggingOff = @("Без записей отчетов об ошибках в журнале событий (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить ведение журнала» (LoggingDisabled = 1). Microsoft документирует в ErrorReporting.admx: при включенной политике события отчетов об ошибках Windows не записываются в системный журнал событий; если она отключена или не настроена, события и ошибки отчетов об ошибках Windows записываются в системный журнал событий, как у других программ Windows. Примечание: записи о сбоях WER больше не видны в просмотре событий. UNDO возвращает ваше прежнее значение.")
    PcLocationOff = @("Расположение выключено (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить расположение» (DisableLocation = 1). Microsoft документирует в Sensors.admx: при включенной политике функция расположения выключается, и всем программам на этом компьютере запрещено использовать ее данные о расположении; если политика отключена или не настроена, ни одной программе это не запрещено. Примечание: приложения, которым нужно ваше расположение (карты, погода по месту, поиск устройства), больше его не получают. UNDO возвращает ваше прежнее значение.")
    HelpFeedbackOff = @("Без программ отзывов справки (политика)", "Задает для вашего пользователя две групповые политики Microsoft: «Отключить программу улучшения справки» (NoImplicitFeedback = 1) и «Отключить оценки справки» (NoExplicitFeedback = 1). Microsoft документирует в HelpAndSupport.admx: программа улучшения справки собирает сведения о том, как клиенты используют справку Windows, чтобы Microsoft могла ее улучшить, и при включенной политике пользователи не могут в ней участвовать; при отключенных оценках элементы оценки не добавляются в содержимое справки. UNDO возвращает ваши прежние значения.")
    BalloonAdsOff = @("Без рекламных всплывающих подсказок функций (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить всплывающие уведомления с рекламой функций» (NoBalloonFeatureAdvertisements = 1). Microsoft документирует в Taskbar.admx: при включенной политике некоторые всплывающие уведомления, помеченные как реклама функций, не показываются; если политика отключена или не настроена, такие уведомления показываются. UNDO возвращает ваше прежнее значение.")
    NewHardwareBalloonsOff = @("Без подсказок «Найдено новое оборудование» (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить всплывающие подсказки 'Найдено новое оборудование' при установке устройств» (DisableBalloonTips = 1). Microsoft документирует в DeviceSetup.admx: при включенной политике эти подсказки не появляются во время установки устройства; если политика отключена или не настроена, они появляются во время установки, если их не подавляет драйвер устройства. Устройства устанавливаются как раньше. UNDO возвращает ваше прежнее значение.")
    TelemetryNoticeOff = @("Без уведомлений об изменении телеметрии (политика)", "Задает для всего ПК групповую политику Microsoft «Настроить уведомления об изменении согласия на телеметрию» в значение «Отключить уведомления об изменении телеметрии» (DisableTelemetryOptInChangeNotification = 1). Microsoft документирует в DataCollection.admx: политика определяет, показывает ли устройство уведомления об уровнях телеметрии при первом входе или при изменениях в Параметрах; при значении Отключить эти уведомления больше не появляются; при значении Включить или если политика не настроена, они показываются при первом входе и при изменениях в Параметрах. Меняются только уведомления, а не уровень телеметрии. UNDO возвращает ваше прежнее значение.")
    AppDiagnosticInfoOff = @("Приложения не читают диагностику других приложений (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить приложениям Windows доступ к диагностическим сведениям о других приложениях» в значение «Принудительно запретить» (LetAppsGetDiagnosticInfo = 2). Microsoft документирует в AppPrivacy.admx: политика определяет, могут ли приложения Windows получать диагностические сведения о других приложениях Windows, включая имя пользователя; при значении Принудительно запретить они не могут их получать, и пользователь не может изменить это в Параметры > Конфиденциальность; если политика отключена или не настроена, решает пользователь в Параметры > Конфиденциальность. Уже открытые приложения применяют изменение после перезапуска приложения или ПК. UNDO возвращает ваше прежнее значение.")
    AppNotificationAccessOff = @("Приложения не получают доступ к уведомлениям (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить приложениям Windows доступ к уведомлениям» в значение «Принудительно запретить» (LetAppsAccessNotifications = 2). Microsoft документирует в AppPrivacy.admx: политика определяет, могут ли приложения Windows получать доступ к уведомлениям; при значении Принудительно запретить они не могут, и пользователь не может изменить это в Параметры > Конфиденциальность; если политика отключена или не настроена, решает пользователь в Параметры > Конфиденциальность. Уже открытые приложения применяют изменение после перезапуска приложения или ПК. Приложения, которые читают ваши уведомления, теряют этот доступ. UNDO возвращает ваше прежнее значение.")
    CopilotPolicyOff = @("Без Windows Copilot (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить Windows Copilot» (TurnOffWindowsCopilot = 1). Microsoft документирует в WindowsCopilot.admx: при включенной политике пользователи не могут использовать Copilot, и значок Copilot не появляется на панели задач; если политика отключена или не настроена, пользователи могут использовать Copilot, когда он им доступен. UNDO возвращает ваше прежнее значение.")
    AppUnpairedDevicesOff = @("Приложения не связываются с несопряженными устройствами (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить приложениям Windows связываться с несопряженными устройствами» в значение «Принудительно запретить» (LetAppsSyncWithDevices = 2). Microsoft документирует в AppPrivacy.admx: политика определяет, могут ли приложения Windows связываться с несопряженными беспроводными устройствами; при значении Принудительно запретить они не могут, и пользователь не может это изменить; если политика отключена или не настроена, решает пользователь в Параметры > Конфиденциальность. Уже открытые приложения применяют изменение после перезапуска приложения или ПК. UNDO возвращает ваше прежнее значение.")
    MtpAutoplayOff = @("Без автозапуска для телефонов и камер (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить автозапуск для устройств, не являющихся томами» (NoAutoplayfornonVolume = 1). Microsoft документирует в AutoPlay.admx: при включенной политике автозапуск не разрешен для устройств MTP, таких как камеры или телефоны; если политика отключена или не настроена, автозапуск включен для устройств, не являющихся томами. UNDO возвращает ваше прежнее значение.")
    StorePinOff = @("Store не закреплен на панели задач (политика)", "Задает для вашего пользователя групповую политику Microsoft «Не разрешать закрепление приложения Store на панели задач» (NoPinningStoreToTaskbar = 1). Microsoft документирует в Taskbar.admx: при включенной политике пользователи не могут закрепить приложение Store на панели задач, а если оно уже закреплено, оно удаляется с панели задач при следующем входе; если политика отключена или не настроена, пользователи могут его закрепить. UNDO возвращает ваше прежнее значение.")
    AllBalloonsOff = @("Без всплывающих уведомлений-выносок (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить все всплывающие уведомления» (TaskbarNoNotification = 1). Microsoft документирует в Taskbar.admx: при включенной политике пользователю не показывается ни одно всплывающее уведомление-выноска; если политика отключена или не настроена, всплывающие уведомления показываются пользователю. UNDO возвращает ваше прежнее значение.")
    SpiAnimationsOff = @("Без анимации окон и элементов управления (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить анимацию общих элементов управления и окон» (TurnOffSPIAnimations = 1). Microsoft документирует в Explorer.admx: эта политика аналогична параметрам, напрямую доступным пользователям компьютера, а отключение анимации может повысить удобство для пользователей с некоторыми нарушениями зрения, а также в некоторых сценариях улучшить производительность и время работы от батареи. UNDO возвращает ваше прежнее значение.")
    BgMotionAppsOff = @("Фоновые приложения не считывают ваши движения (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить приложениям Windows доступ к движениям пользователя при работе в фоновом режиме» в значение «Принудительно запретить» (LetAppsAccessBackgroundSpatialPerception = 2). Microsoft документирует в AppPrivacy.admx: эта политика определяет, могут ли приложения Windows получать доступ к движениям головы и рук пользователя, контроллерам движения и другим отслеживаемым объектам, пока приложения работают в фоновом режиме. UNDO возвращает ваше прежнее значение.")
    MeteredSyncOff = @("Без синхронизации параметров в лимитных подключениях (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать в лимитных подключениях» (DisableSyncOnPaidNetwork = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию с этим ПК и на него при лимитных подключениях к Интернету, а также выключает и блокирует параметр «Синхронизировать параметры в лимитных подключениях» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваше прежнее значение.")
    PasswordSyncOff = @("Без синхронизации паролей (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать пароли» в значение «Включено» (DisableCredentialsSettingSync = 2), не отмечая параметр, позволяющий пользователям включить синхронизацию паролей (DisableCredentialsSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию группы «Пароли» с этим ПК и на него, а также выключает и блокирует группу «Пароли» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваши прежние значения.")
    WinSettingsSyncOff = @("Без синхронизации других параметров Windows (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать другие параметры Windows» в значение «Включено» (DisableWindowsSettingSync = 2), не отмечая параметр, позволяющий пользователям включить синхронизацию других параметров Windows (DisableWindowsSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию группы «Другие параметры Windows» с этим ПК и на него, а также выключает и блокирует «Другие параметры Windows» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваши прежние значения.")
    AppSettingsSyncOff = @("Без синхронизации параметров приложений (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать параметры приложений» в значение «Включено» (DisableApplicationSettingSync = 2), не отмечая параметр, позволяющий пользователям включить синхронизацию параметров приложений (DisableApplicationSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию группы «Параметры приложений» с этим ПК и на него, а также выключает и блокирует «Параметры приложений» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваши прежние значения.")
    ThemeSyncOff = @("Без синхронизации персонализации рабочего стола (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать персонализация рабочего стола» в значение «Включено» (DisableDesktopThemeSettingSync = 2), не отмечая параметр, позволяющий пользователям включить синхронизацию персонализации рабочего стола (DisableDesktopThemeSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию группы «Персонализация рабочего стола» с этим ПК и на него, а также выключает и блокирует «Персонализация рабочего стола» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваши прежние значения.")
    PersonalizeSyncOff = @("Без синхронизации персонализации (политика)", "Задает для всего ПК групповую политику Microsoft «Не синхронизировать персонализация» в значение «Включено» (DisablePersonalizationSettingSync = 2), не отмечая параметр, позволяющий пользователям включить синхронизацию персонализации (DisablePersonalizationSettingSyncUserOverride = 1). Microsoft документирует в SettingSync.admx: она запрещает синхронизацию группы «Персонализация» с этим ПК и на него, а также выключает и блокирует «Персонализация» на странице синхронизации параметров в параметрах ПК. UNDO возвращает ваши прежние значения.")
    RestartNotifOff = @("Без уведомлений об автоматическом перезапуске для обновлений (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить уведомления об автоматическом перезапуске для установки обновлений» (SetAutoRestartNotificationDisable = 1). Microsoft документирует в WindowsUpdate.admx: эта политика определяет, получают ли пользователи уведомления об автоматическом перезапуске для установки обновлений, включая напоминания и предупреждения, а ее включение отключает все уведомления об автоматическом перезапуске. UNDO возвращает ваше прежнее значение.")
    AppUsageTrackOff = @("Без отслеживания использования приложений (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить отслеживание использования приложений» (DisableMFUTracking = 1). Microsoft документирует в EdgeUI.admx: эта политика не дает Windows отслеживать наиболее часто используемые и искомые приложения; при ее включении приложения сортируются по алфавиту в результатах поиска, на панелях «Поиск» и «Поделиться» и в раскрывающемся списке приложений в средстве выбора. Если политика отключена или не настроена, Windows отслеживает наиболее часто используемые приложения, и они отображаются вверху. UNDO возвращает ваше прежнее значение.")
    NotifCenterOff = @("Без центра уведомлений на панели задач (политика)", "Задает для вашего пользователя групповую политику Microsoft «Удалить уведомления и центр уведомлений» (DisableNotificationCenter = 1). Microsoft документирует в Taskbar.admx: эта политика удаляет центр уведомлений и уведомления из области уведомлений на панели задач; при ее включении центр уведомлений и уведомления не отображаются в области уведомлений, пользователь может читать уведомления при их появлении, но не может просмотреть пропущенные. Если политика отключена или не настроена, уведомления и «Безопасность и обслуживание» отображаются на панели задач. Для вступления политики в силу нужна перезагрузка. UNDO возвращает ваше прежнее значение.")
    DiagViewerOff = @("Без средства просмотра диагностических данных (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить средство просмотра диагностических данных» (DisableDiagnosticDataViewer = 1). Microsoft документирует в DataCollection.admx: эта политика определяет, могут ли пользователи включать и запускать средство просмотра диагностических данных на странице параметров «Диагностика и отзывы»; при ее включении средство просмотра диагностических данных не включается на странице параметров, и средству запрещается показывать диагностические данные, собранные Microsoft с устройства. Если политика отключена или не настроена, средство просмотра диагностических данных включается на странице параметров. UNDO возвращает ваше прежнее значение.")
    DwmAnimOff = @("Без анимации окон (политика DWM)", "Задает для вашего пользователя групповую политику Microsoft «Не разрешать анимацию окон» (DisallowAnimations = 1). Microsoft документирует в DWM.admx: эта политика управляет отображением анимации окон, например при восстановлении, сворачивании и разворачивании окон; при ее включении анимация окон отключается. Если политика отключена или не настроена, анимация окон включена. Для применения изменения этой политики нужен выход из системы. UNDO возвращает ваше прежнее значение.")
    LockAppNotifOff = @("Без уведомлений приложений на экране блокировки (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить уведомления приложений на экране блокировки» (DisableLockScreenAppNotifications = 1). Microsoft документирует в Logon.admx: эта политика позволяет запретить появление уведомлений приложений на экране блокировки; при ее включении уведомления приложений на экране блокировки не отображаются. Если политика отключена или не настроена, пользователи могут выбирать, какие приложения показывают уведомления на экране блокировки. UNDO возвращает ваше прежнее значение.")
    CloudContentOff = @("Без оптимизированного для облака содержимого (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить оптимизированное для облака содержимое» (DisableCloudOptimizedContent = 1). Microsoft документирует в CloudContent.admx: эта политика позволяет отключить оптимизированное для облака содержимое во всех функциях Windows; при ее включении функции Windows, использующие клиентский компонент оптимизированного для облака содержимого, будут вместо него показывать резервное содержимое по умолчанию. Если политика отключена или не настроена, функции Windows могут использовать оптимизированное для облака содержимое. UNDO возвращает ваше прежнее значение.")
    AcctStateContentOff = @("Без облачного содержимого о состоянии потребительской учетной записи (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить облачное содержимое о состоянии потребительской учетной записи» (DisableConsumerAccountStateContent = 1). Microsoft документирует в CloudContent.admx: эта политика позволяет отключить облачное содержимое о состоянии потребительской учетной записи во всех функциях Windows; при ее включении функции Windows, использующие клиентский компонент этого содержимого, будут показывать резервное содержимое по умолчанию. Если политика отключена или не настроена, функции Windows могут использовать облачное содержимое о состоянии потребительской учетной записи. UNDO возвращает ваше прежнее значение.")
    FirstLogonAnimOff = @("Без анимации при первом входе (политика)", "Задает для всего ПК групповую политику Microsoft «Показывать анимацию при первом входе» в значение «Отключено» (EnableFirstLogonAnimation = 0). Microsoft документирует в Logon.admx: эта политика определяет, видят ли пользователи анимацию при первом входе в компьютер (первый пользователь, завершивший начальную настройку, и пользователи, добавленные позже), а также предлагается ли пользователям учетных записей Microsoft запрос на согласие для служб при первом входе. Если политика отключена, пользователи не увидят анимацию, а пользователи учетных записей Microsoft не увидят запрос на согласие для служб. UNDO возвращает ваше прежнее значение.")
    MsgCloudSyncOff = @("Без облачной синхронизации сообщений (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить облачную синхронизацию службы сообщений» в значение «Отключено» (AllowMessageSync = 0). Microsoft документирует в Messaging.admx: эта политика позволяет создавать резервные копии текстовых сообщений мобильного телефона в облачных службах Microsoft и восстанавливать их. UNDO возвращает ваше прежнее значение.")
    PrivacyOobeOff = @("Без экранов параметров конфиденциальности при входе (политика)", "Задает для всего ПК групповую политику Microsoft «Не запускать интерфейс параметров конфиденциальности при входе пользователя» (DisablePrivacyExperience = 1). Microsoft документирует в OOBE.admx: при первом входе в новую учетную запись или в некоторых случаях после обновления пользователь может увидеть экран или серию экранов с предложением выбрать параметры конфиденциальности для учетной записи; при включении политики этот интерфейс не запускается для новых учетных записей и для учетных записей, которым после обновления предлагается выбрать параметры конфиденциальности. UNDO возвращает ваше прежнее значение.")
    StandbyNetBattOff = @("Сеть в режиме ожидания от батареи не гарантируется (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить сетевое подключение в режиме ожидания с подключением (от батареи)» в значение «Отключено» (DCSettingIndex = 0). Microsoft документирует в Power.admx: эта политика управляет состоянием сетевого подключения в режиме ожидания на системах с поддержкой современного режима ожидания; если ее отключить, сетевое подключение в режиме ожидания не гарантируется; это ограничение сейчас применяется только к сетям WLAN и может измениться. UNDO возвращает ваше прежнее значение.")
    StandbyNetACOff = @("Сеть в режиме ожидания от сети не гарантируется (политика)", "Задает для всего ПК групповую политику Microsoft «Разрешить сетевое подключение в режиме ожидания с подключением (от сети)» в значение «Отключено» (ACSettingIndex = 0). Microsoft документирует в Power.admx: эта политика управляет состоянием сетевого подключения в режиме ожидания на системах с поддержкой современного режима ожидания; если ее отключить, сетевое подключение в режиме ожидания не гарантируется; это ограничение сейчас применяется только к сетям WLAN и может измениться. UNDO возвращает ваше прежнее значение.")
    MapsSettingsTrafficOff = @("Без незапрошенного сетевого трафика на странице «Автономные карты» (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить незапрошенный сетевой трафик на странице параметров автономных карт» (AllowUntriggeredNetworkTrafficOnSettingsPage = 0). Microsoft документирует в WinMaps.admx: этот параметр политики позволяет включить или отключить незапрошенный сетевой трафик на странице «Автономные карты» в разделе «Параметры > Система > Автономные карты». UNDO возвращает ваше прежнее значение.")
    SigninAccountDetailsOff = @("Без сведений об учетной записи на экране входа (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить пользователю показывать сведения об учетной записи при входе» (BlockUserFromShowingAccountDetailsOnSignin = 1). Microsoft документирует в Logon.admx: эта политика не позволяет пользователю показывать сведения об учетной записи (адрес электронной почты или имя пользователя) на экране входа; если ее включить, пользователь не сможет выбрать их показ; если ее отключить или не настроить, пользователь сможет выбрать их показ. UNDO возвращает ваше прежнее значение.")
    ExplorerMenuBarOn = @("Всегда показывать строку меню в проводнике (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отображать строку меню в проводнике» (AlwaysShowClassicMenu = 1). Microsoft документирует в Explorer.admx: этот параметр политики настраивает проводник так, чтобы строка меню отображалась всегда; по умолчанию строка меню в проводнике не отображается; если его включить, строка меню отображается в проводнике; если его отключить или не настроить, строка меню не отображается; когда строка меню не отображается, пользователи могут открыть ее клавишей ALT. UNDO возвращает ваше прежнее значение.")
    FastUserSwitchHide = @("Скрыть точки входа «Сменить пользователя» (политика)", "Задает для всего ПК групповую политику Microsoft «Скрыть точки входа для быстрого переключения пользователей» (HideFastUserSwitching = 1). Microsoft документирует в Logon.admx: этот параметр политики позволяет скрыть интерфейс «Сменить пользователя» на экране входа, в меню «Пуск» и в диспетчере задач; если его включить, интерфейс «Сменить пользователя» скрыт от пользователя, который входит или вошел в систему на компьютере с этой политикой; если его отключить или не настроить, интерфейс доступен во всех трех местах. UNDO возвращает ваше прежнее значение.")
    BalloonNotificationsOn = @("Классические всплывающие подсказки вместо уведомлений (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить отображение всплывающих подсказок как уведомлений» (EnableLegacyBalloonNotifications = 1). Microsoft документирует в Taskbar.admx: эта политика отключает функцию, преобразующую всплывающие подсказки в уведомления; если ее включить, уведомления системы и приложений отображаются как всплывающие подсказки, а не как уведомления; включайте ее, если у определенного приложения или компонента системы, использующего всплывающие подсказки, есть проблемы совместимости с уведомлениями; если ее отключить или не настроить, все уведомления отображаются как уведомления. Для вступления политики в силу требуется перезагрузка. UNDO возвращает ваше прежнее значение.")
    TrayIconPromotionOff = @("Без автоматического продвижения новых значков уведомлений (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить автоматическое продвижение значков уведомлений на панель задач» (NoSystraySystemPromotion = 1). Microsoft документирует в Taskbar.admx: этот параметр политики позволяет отключить автоматическое продвижение значков уведомлений на панель задач; если его включить, недавно добавленные значки уведомлений не продвигаются временно на панель задач; пользователи по-прежнему могут настроить показ или скрытие значков в панели управления уведомлениями; если его отключить или не настроить, недавно добавленные значки уведомлений временно продвигаются на панель задач. UNDO возвращает ваше прежнее значение.")
    AeroShakeOff = @("Отключить сворачивание окон жестом Aero Shake (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить жест мыши Aero Shake для сворачивания окон» (NoWindowMinimizingShortcuts = 1). Microsoft документирует в Desktop.admx: эта политика не дает сворачивать или восстанавливать окна, когда активное окно встряхивают мышью вперед и назад; если ее включить, окна приложений не сворачиваются и не восстанавливаются при встряхивании активного окна мышью; если ее отключить или не настроить, этот жест сворачивания и восстановления окон действует. UNDO возвращает ваше прежнее значение.")
    ControlPanelIconView = @("Всегда открывать все элементы панели управления (политика)", "Задает для вашего пользователя групповую политику Microsoft «Всегда открывать все элементы панели управления при открытии панели управления» (ForceClassicControlPanel = 1). Microsoft документирует в ControlPanel.admx: эта политика управляет представлением панели управления по умолчанию — по категориям или значкам; при ее включении панель управления открывается в представлении значков; при отключении — в представлении категорий; если политика не настроена, панель управления открывается в представлении, использованном в последнем сеансе. Примечание: размер значков зависит от того, задал ли его пользователь в предыдущем сеансе. UNDO возвращает ваше прежнее значение.")
    AutocorrectOff = @("Отключить автоисправление слов с ошибками (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить автоисправление слов с ошибками» (TurnOffAutocorrectMisspelledWords = 1). Microsoft документирует в Globalization.admx: эта политика отключает параметр автоисправления слов с ошибками, который определяет, исправляются ли ошибки во вводимом тексте автоматически; при ее включении параметр блокируется в состоянии «не исправлять автоматически»; если политика отключена или не настроена, пользователь может свободно менять параметр. Она не мешает пользователю или приложению изменить параметр программно, а доступность и работа зависят от включенных поддерживаемых языков. UNDO возвращает ваше прежнее значение.")
    TextPredictionsOff = @("Отключить предложения текста при вводе (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить предложения текста при вводе» (TurnOffOfferTextPredictions = 1). Microsoft документирует в Globalization.admx: эта политика отключает параметр предложения текста при вводе, который определяет, показываются ли пользователю варианты прогнозирования текста на экранной клавиатуре; при ее включении параметр блокируется в состоянии «не предлагать варианты текста»; если политика отключена или не настроена, пользователь может свободно менять параметр. Она не мешает пользователю или приложению изменить параметр программно, а доступность и работа зависят от включенных поддерживаемых языков. UNDO возвращает ваше прежнее значение.")
    HighlightMisspelledOff = @("Отключить выделение слов с ошибками (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить выделение слов с ошибками» (TurnOffHighlightMisspelledWords = 1). Microsoft документирует в Globalization.admx: эта политика отключает параметр выделения слов с ошибками, который определяет, выделяются ли орфографические ошибки во вводимом тексте; при ее включении параметр блокируется в состоянии «не выделять слова с ошибками»; если политика отключена или не настроена, пользователь может свободно менять параметр. Она не мешает пользователю или приложению изменить параметр программно, а доступность и работа зависят от включенных поддерживаемых языков. UNDO возвращает ваше прежнее значение.")
    InsertSpaceAfterPredictionOff = @("Не вставлять пробел после выбора варианта текста (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить вставку пробела после выбора варианта текста» (TurnOffInsertSpace = 1). Microsoft документирует в Globalization.admx: эта политика отключает параметр, определяющий, вставляется ли пробел после того, как пользователь выбрал вариант прогнозирования текста на экранной клавиатуре; при ее включении параметр блокируется в состоянии «не вставлять пробел после выбора»; если политика отключена или не настроена, пользователь может свободно менять параметр. Она не мешает пользователю или приложению изменить параметр программно, а доступность и работа зависят от включенных поддерживаемых языков. UNDO возвращает ваше прежнее значение.")
    ContentViewSnippetsOff = @("Без фрагментов в режиме просмотра «Содержимое» (политика)", "Задает для вашего пользователя групповую политику Microsoft «Отключить отображение фрагментов в режиме просмотра Содержимое» (HideContentViewModeSnippets = 1). Microsoft документирует в WindowsExplorer.admx: эта политика позволяет отключить отображение фрагментов в режиме просмотра «Содержимое»; если ее включить, проводник не отображает фрагменты в этом режиме; если она отключена или не настроена, проводник по умолчанию показывает фрагменты в режиме «Содержимое». UNDO возвращает ваше прежнее значение.")
    RemoteJumpListItemsOff = @("Без удаленных элементов в списках переходов (политика)", "Задает для вашего пользователя групповую политику Microsoft «Не отображать и не отслеживать в списках переходов элементы из удаленных расположений» (NoRemoteDestinations = 1). Microsoft документирует в Taskbar.admx: при ее включении меню «Пуск» и панель задач отслеживают только файлы, которые пользователь открывает локально на этом компьютере; файлы, открытые пользователем по сети с удаленных компьютеров, не отслеживаются и не отображаются в списках переходов. Microsoft рекомендует использовать этот параметр для уменьшения сетевого трафика, особенно при медленных сетевых подключениях. Он не мешает Windows отображать удаленные файлы, которые пользователь явно закрепил в списках переходов. UNDO возвращает ваше прежнее значение.")
    RemoteIndexQueriesOff = @("Без удаленных запросов к индексу (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить клиентам удаленные запросы к индексу» (PreventRemoteQueries = 1). Microsoft документирует в Search.admx: если она включена, клиенты не могут удаленно выполнять запросы к индексу этого компьютера, поэтому при просмотре сетевых общих ресурсов на этом компьютере они не могут выполнять в них поиск с помощью индекса. Если она отключена, поисковые запросы клиентов используют индекс этого компьютера; по умолчанию она отключена. UNDO возвращает ваше прежнее значение.")
    LocalSecurityQuestionsOff = @("Без контрольных вопросов для локальных учетных записей (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить использование контрольных вопросов для локальных учетных записей» (NoLocalPasswordResetQuestions = 1). Microsoft документирует в CredUI.admx: если включить этот параметр политики, локальные пользователи не смогут настраивать и использовать контрольные вопросы для сброса своих паролей. UNDO возвращает ваше прежнее значение.")
    DefenderScanLowCpu = @("Плановые проверки с низким приоритетом ЦП (политика)", "Задает для всего ПК групповую политику Microsoft «Настроить низкий приоритет ЦП для запланированных проверок» (LowCpuPriority = 1). Microsoft документирует в WindowsDefender.admx: эта политика позволяет включить или отключить низкий приоритет ЦП для запланированных проверок; при ее включении во время запланированных проверок используется низкий приоритет ЦП, а если она отключена или не настроена, приоритет ЦП для запланированных проверок не меняется. UNDO возвращает ваше прежнее значение.")
    RestartAutoSignOnOff = @("Без автоматического входа и блокировки после перезапуска (политика)", "Задает для всего ПК групповую политику Microsoft «Автоматически входить и блокировать последнего интерактивного пользователя после перезапуска» в значение «Отключено» (DisableAutomaticRestartSignOn = 1). Microsoft документирует в WinLogon.admx: эта политика определяет, будет ли устройство автоматически выполнять вход и блокировать последнего интерактивного пользователя после перезапуска системы или после завершения работы и холодной загрузки; если она не настроена, по умолчанию она включена; если ее отключить, устройство не настраивает автоматический вход, а приложения экрана блокировки пользователя не перезапускаются после перезапуска системы. UNDO возвращает ваше прежнее значение.")
    DefenderEnhancedNotifyOff = @("Без расширенных уведомлений антивирусной программы Microsoft Defender (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить расширенные уведомления» (DisableEnhancedNotifications = 1). Microsoft документирует в WindowsDefender.admx: эта политика определяет, отображаются ли на клиентах расширенные уведомления антивирусной программы Microsoft Defender; если она отключена или не настроена, они отображаются; если включена, не отображаются. UNDO возвращает ваше прежнее значение.")
    DefenderRestorePointOn = @("Ежедневная точка восстановления Defender перед очисткой (политика)", "Задает для всего ПК групповую политику Microsoft «Создать точку восстановления системы» в значение «Включено» (DisableRestorePoint = 0). Microsoft документирует в WindowsDefender.admx: эта политика позволяет ежедневно создавать точку восстановления системы на компьютере перед очисткой; если ее включить, точка восстановления системы создается; если она отключена или не настроена, не создается. UNDO возвращает ваше прежнее значение.")
    StartRunAsOtherUserOn = @("Команда «Запуск от имени другого пользователя» в меню «Пуск» (политика)", "Задает для вашего пользователя групповую политику Microsoft «Показывать команду Запуск от имени другого пользователя в меню Пуск» (ShowRunAsDifferentUserInStart = 1). Microsoft документирует в StartMenu.admx: эта политика показывает или скрывает команду «Запуск от имени другого пользователя» на панели приложений меню «Пуск»; при ее включении пользователи могут использовать эту команду из меню «Пуск» для приложений, которые поддерживают эту функцию; если политика отключена или не настроена, пользователи не могут использовать команду из меню «Пуск» ни для одного приложения. Политика не мешает другим способам, например щелчку правой кнопкой мыши с нажатой клавишей Shift в списках переходов приложений на панели задач. UNDO возвращает ваше прежнее значение.")
    MeetNowIconOff = @("Без значка «Провести собрание» в области уведомлений (политика)", "Задает для вашего пользователя групповую политику Microsoft «Удалить значок Провести собрание» (HideSCAMeetNow = 1). Microsoft документирует в Taskbar.admx: эта политика позволяет удалить значок «Провести собрание» из системной области управления; при ее включении значок «Провести собрание» не отображается в системной области уведомлений; если политика отключена или не настроена, значок «Провести собрание» отображается в системной области уведомлений. UNDO возвращает ваше прежнее значение.")
    HibernateMenuOn = @("Гибернация в меню параметров питания (политика)", "Задает для всего ПК групповую политику Microsoft «Показывать режим гибернации в меню параметров питания» (ShowHibernateOption = 1). Microsoft документирует в WindowsExplorer.admx: эта политика показывает или скрывает гибернацию в меню параметров питания; при ее включении параметр гибернации отображается в меню «Электропитание» (если его поддерживает оборудование компьютера); при ее отключении параметр гибернации никогда не отображается в меню «Электропитание»; если политика не настроена, пользователи могут сами выбрать в разделе «Электропитание» панели управления, показывать ли гибернацию. UNDO возвращает ваше прежнее значение.")
    WmpMusicMetadataOff = @("Windows Media Player не получает из Интернета сведения о музыкальных файлах (политика)", "Задает для вашего пользователя групповую политику Microsoft «Запретить получение сведений о мультимедиа для музыкальных файлов» (PreventMusicFileMetadataRetrieval = 1). Microsoft документирует в WindowsMediaPlayer.admx: эта политика запрещает получать из Интернета сведения о мультимедиа для музыкальных файлов; при ее включении проигрыватель не может автоматически получать из Интернета сведения о мультимедиа для музыкальных файлов, таких как файлы WMA и MP3, а флажок обновления музыкальных файлов (WMA и MP3) путем получения недостающих сведений из Интернета в диалоговом окне первого запуска и на вкладках «Конфиденциальность» и «Библиотека мультимедиа» проигрывателя снят и недоступен; если политика отключена или не настроена, пользователи могут изменять этот флажок. UNDO возвращает ваше прежнее значение.")
    WmpDiscMetadataOff = @("Windows Media Player не получает из Интернета сведения о CD и DVD (политика)", "Задает для вашего пользователя групповую политику Microsoft «Запретить получение сведений о мультимедиа для CD и DVD» (PreventCDDVDMetadataRetrieval = 1). Microsoft документирует в WindowsMediaPlayer.admx: эта политика запрещает получать из Интернета сведения о мультимедиа для CD и DVD; при ее включении проигрыватель не может автоматически получать из Интернета сведения о мультимедиа для CD и DVD, воспроизводимых пользователями, а флажок получения сведений о мультимедиа для CD и DVD из Интернета на вкладке «Параметры конфиденциальности» диалогового окна первого запуска и на вкладке «Конфиденциальность» проигрывателя снят и недоступен; если политика отключена или не настроена, пользователи могут изменять этот флажок. UNDO возвращает ваше прежнее значение.")
    DeviceMetadataAppsOff = @("Windows не загружает приложения, связанные с метаданными устройств (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить автоматическую загрузку приложений, связанных с метаданными устройства» (PreventDeviceMetadataFromNetwork = 1). Microsoft документирует в DeviceSetup.admx: эта политика запрещает Windows загружать приложения, связанные с метаданными устройства; при ее включении Windows не загружает такие приложения для установленных устройств, а политика имеет приоритет над параметром диалогового окна «Параметры установки устройств» (Панель управления, Система и безопасность, Система, Дополнительные параметры системы, вкладка «Оборудование»); если политика отключена или не настроена, загрузку этих приложений определяет это диалоговое окно. UNDO возвращает ваше прежнее значение.")
    PerfTrackOff = @("Отслеживание отзывчивости Windows PerfTrack выключено (политика)", "Задает для всего ПК групповую политику Microsoft «Включить или отключить PerfTrack» в значение «Отключено» (ScenarioExecutionEnabled = 0). Microsoft документирует в PerformancePerftrack.admx: эта политика определяет, включено ли отслеживание событий отзывчивости; при ее включении события отзывчивости обрабатываются и агрегируются, а агрегированные данные передаются в Microsoft через SQM; при ее отключении события отзывчивости не обрабатываются; если политика не настроена, DPS по умолчанию включает Windows Performance PerfTrack. UNDO возвращает ваше прежнее значение.")
    LegacyShutdownPipeOff = @("Устаревший интерфейс удаленного завершения работы (именованный канал) выключен (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить устаревший интерфейс удаленного завершения работы» (DisableShutdownNamedPipe = 1). Microsoft документирует в WinInit.admx: эта политика управляет устаревшим интерфейсом удаленного завершения работы (именованный канал), который нужен, чтобы завершать работу этой системы с удаленной системы Windows XP или Windows Server 2003; при ее включении система не создает этот интерфейс именованного канала; если политика отключена или не настроена, система создает этот интерфейс. UNDO возвращает ваше прежнее значение.")
    WmpMediaSharingOff = @("Общий доступ к мультимедиа Windows Media Player заблокирован (политика)", "Задает для всего ПК групповую политику Microsoft «Запретить общий доступ к мультимедиа» (PreventLibrarySharing = 1). Microsoft документирует в WindowsMediaPlayer.admx: эта политика запрещает общий доступ к мультимедиа из Windows Media Player; при ее включении всем пользователям этого компьютера запрещено предоставлять общий доступ к цифровому мультимедиа-содержимому Windows Media Player другим компьютерам и устройствам в той же сети, а общий доступ к мультимедиа отключается в Windows Media Player и в программах, зависящих от этой функции проигрывателя; если политика отключена или не настроена, любой пользователь Windows Media Player может включать и выключать общий доступ к мультимедиа. UNDO возвращает ваше прежнее значение.")
    ScheduledDiagnosticsOff = @("Плановая диагностика Windows (устранение неполадок при обслуживании) выключена (политика)", "Задает для всего ПК групповую политику Microsoft «Настроить поведение планового обслуживания» в значение «Отключено» (EnabledExecution = 0). Microsoft документирует в sdiagschd.admx: эта политика определяет, выполняется ли плановая диагностика для упреждающего обнаружения и устранения проблем системы; при включении нужно выбрать уровень: только обнаружение и устранение неполадок, тогда Windows периодически находит проблемы и уведомляет пользователя для интерактивного решения, либо обнаружение, устранение и решение, тогда Windows решает часть проблем без участия пользователя; при отключении Windows не может обнаруживать, устранять или решать проблемы по расписанию; если политика не настроена, действуют локальные настройки панели управления, а без них плановая диагностика включена по умолчанию; перезагрузка не нужна, изменения применяются сразу; политика действует только при работающей службе планировщика заданий. UNDO возвращает ваше прежнее значение.")
    LocationScriptingOff = @("Сценарии расположения Windows выключены (политика, ваш пользователь)", "Задает для вашего пользователя групповую политику Microsoft «Отключить сценарии расположения» в значение «Включено» (DisableLocationScripting = 1). Microsoft документирует в Sensors.admx: эта политика отключает сценарии для функции расположения; при включении сценарии функции расположения не выполняются; при отключении или если политика не настроена, выполняются все сценарии расположения. UNDO возвращает ваше прежнее значение.")
    WmpCodecDownloadOff = @("Автоматическая загрузка кодеков проигрывателя Windows Media заблокирована (политика, ваш пользователь)", "Задает для вашего пользователя групповую политику Microsoft «Запретить загрузку кодеков» в значение «Включено» (PreventCodecDownload = 1). Microsoft документирует в WindowsMediaPlayer.admx: эта политика позволяет запретить проигрывателю Windows Media загружать кодеки; при включении проигрыватель не может автоматически загружать кодеки на компьютер, а флажок «Автоматически загружать кодеки» на вкладке «Проигрыватель» недоступен; при отключении кодеки загружаются автоматически, а флажок недоступен; если политика не настроена, пользователи могут менять этот флажок. UNDO возвращает ваше прежнее значение.")
    ActiveHelpLinksOff = @("Активные ссылки справки Windows (ShellExecute, интерактивная справка) выключены (политика)", "Задает для всего ПК групповую политику Microsoft «Отключить активную справку» в значение «Включено» (NoActiveHelp = 1). Microsoft документирует в HelpAndSupport.admx: эта политика определяет, отображаются ли ссылки на активное содержимое в доверенном справочном содержимом; по умолчанию средство просмотра справки показывает доверенное содержимое с активными элементами, такими как ссылки ShellExecute и ссылки интерактивной справки; при включении эти ссылки не отображаются: текст виден, но щелкать нечего; при отключении или если политика не настроена, действует поведение по умолчанию. UNDO возвращает ваше прежнее значение.")
    AppsUserInfoAccessOff = @("Приложения (не классические) не читают имя пользователя, изображение учетной записи и домен (политика)", "Задает для всего ПК групповую политику Microsoft «Управление пользователем общим доступом приложений (кроме классических) к имени пользователя, изображению учетной записи и сведениям о домене» в значение «Включено» с вариантом «Всегда выключено» (AllowUserInfoAccess = 2). Microsoft документирует в UserProfiles.admx: при варианте «Всегда выключено» пользователи не могут изменить этот параметр, а имя пользователя и изображение учетной записи не передаются приложениям (кроме классических); кроме того, приложения с возможностью корпоративной проверки подлинности не могут получить UPN, SIP/URI и DNS пользователя; этот вариант может отрицательно сказаться на некоторых корпоративных и бизнес-приложениях, которые используют защищенные этим параметром сведения о домене для подключения к сетевым ресурсам; если политика не настроена или отключена, пользователь полностью управляет этим параметром. UNDO возвращает ваше прежнее значение.")
    RecommendedTroubleshootingAsk = @("Рекомендуемое устранение неполадок Windows спрашивает перед запуском (политика)", "Задает для всего ПК групповую политику Microsoft «Устранение неполадок: разрешить пользователям доступ к рекомендуемому устранению известных неполадок» в значение «Включено» со значением 2 (TroubleshootingAllowRecommendations = 2). Microsoft документирует в MSDT.admx: эта политика применяет рекомендуемое устранение известных неполадок на устройстве; если она не настроена, пользователь сам решает, применять ли его и как; при включении можно выбрать способ: 0 = отключить функцию, 1 = отключить, но применять устранение критических неполадок, 2 = уведомлять пользователя о доступном рекомендуемом устранении и позволять запустить или пропустить его, 3 = запускать автоматически и уведомлять после, 4 = запускать автоматически без уведомления, 5 = позволить пользователю выбрать свои параметры. UNDO возвращает ваше прежнее значение.")
    EdgeBackgroundOff = @("Edge не работает в фоне", "Ставит политики Microsoft Edge StartupBoostEnabled и BackgroundModeEnabled в значение Отключено. Microsoft указывает, что эти политики запускают процессы Edge при входе в Windows и оставляют их работать после закрытия последнего окна; Отключено выключает ускорение запуска и фоновый режим. Пока политика задана, два переключателя в настройках Edge следуют ей. UNDO возвращает ваши прежние значения.")
}
$script:SITweakStateText['ru'] = @{
    GameMode = @("Игровой режим ВКЛ", "Игровой режим ВЫКЛ")
    MouseAcceleration = @("Ускорение ВЫКЛ", "Ускорение ВКЛ")
    BackgroundApps = @("Фоновые приложения ВЫКЛ", "Фоновые приложения разрешены")
    VisualEffects = @("Наилучшее быстродействие задано", "Не на наилучшем быстродействии")
    DeliveryOptimization = @("Оптимизация доставки ВЫКЛ", "Оптимизация доставки разрешена")
    Telemetry = @("Телеметрия снижена", "Телеметрия не снижена")
    ActivityHistory = @("Журнал действий ВЫКЛ", "Журнал действий ВКЛ")
    MultiplaneOverlay = @("Multiplane Overlay отключён", "Multiplane Overlay в режиме Windows по умолчанию")
    Widgets = @("Мини-приложения удалены", "Мини-приложения установлены")
    WindowsAI = @("Функции ИИ выключены", "Функции ИИ ещё активны")
    UltimatePerformance = @("Максимальная производительность доступна", "Максимальная производительность не установлена")
    GameDVR = @("Фоновая запись ВЫКЛ", "Фоновая запись ВКЛ")
    HAGS = @("Аппаратное планирование ВКЛ", "Аппаратное планирование ВЫКЛ")
    WindowedGameOptimizations = @("Оптимизация в окне ВКЛ", "Оптимизация в окне ВЫКЛ")
    TCPAutoTuning = @("Автонастройка TCP normal", "Автонастройка TCP не normal")
    DNSServer = @("DNS-сервер задан", "DNS-сервер Windows")
    NetworkThrottling = @("Ограничение сети выкл (0xFFFFFFFF)", "Ограничение сети по умолчанию Windows (10)")
    SystemResponsiveness = @("Отзывчивость системы 10 (Windows: 20)", "Отзывчивость системы по умолчанию Windows (20)")
    TransparencyEffects = @("Эффекты прозрачности ВЫКЛ", "Эффекты прозрачности ВКЛ")
    HibernationOff = @("Гибернация выкл", "Гибернация вкл")
    TaskbarEndTask = @("Завершить задачу есть в меню панели задач", "Завершить задачу нет в меню панели задач")
    MmcssGamesTask = @("Задача Games High, приоритет 6", "Задача Games не High, приоритет 6")
    LongPaths = @("Длинные пути разрешены", "Пути ограничены 260 символами")
    VerboseStatus = @("Подробные сообщения ВКЛ", "Подробные сообщения ВЫКЛ")
    CrashNoAutoReboot = @("ПК остаётся на синем экране", "ПК сразу перезагружается после сбоя")
    AccessHotkeysOff = @("Сочетания залипания, фильтрации и переключения ВЫКЛ", "Сочетание залипания, фильтрации или переключения ВКЛ")
    NtfsLastAccessOff = @("Обновление последнего доступа ВЫКЛ", "Обновление последнего доступа ВКЛ")
    PcieAspmOff = @("Энергосбережение PCIe ВЫКЛ", "Энергосбережение PCIe ВКЛ")
    DiskIdleOff = @("Жесткий диск никогда не отключается", "Жесткий диск отключается при простое")
    CoreParkingOff = @("Парковка ядер CPU выключена", "Парковка ядер CPU включена")
    MinProcessorState100 = @("Минимальное состояние процессора 100% от сети", "Минимальное состояние процессора ниже 100% от сети")
    BoostAggressive = @("Ускорение процессора Агрессивное от сети", "Ускорение процессора не Агрессивное от сети")
    AhciLinkActive = @("Энергосбережение SATA выключено от сети", "Энергосбережение SATA включено от сети")
    DeviceIdlePerformance = @("Простой устройств Производительность от сети", "Простой устройств Экономия от сети")
    EnergyPreferencePerformance = @("Энергопредпочтение CPU на производительность от сети", "Энергопредпочтение CPU не на производительность от сети")
    IncreasePolicyRocket = @("CPU сразу до максимума от сети", "CPU растет ступенями от сети")
    LatencyHintMax = @("CPU на полной скорости при клике и касании от сети", "CPU не на полной скорости при клике и касании от сети")
    DutyCyclingOff = @("Duty cycling CPU выключен от сети", "Duty cycling CPU разрешен от сети")
    WakeTimersOff = @("Таймеры пробуждения выключены", "Таймеры пробуждения как раньше")
    FastStartupOff = @("Быстрый запуск выключен", "Быстрый запуск включен")
    PowerThrottlingOff = @("Power Throttling выключен политикой", "Power Throttling управляют пользователи")
    FeedbackNotificationsOff = @("Windows не просит отзыв", "Windows может просить отзыв")
    TailoredExperiencesOff = @("Диагностические данные не используются для персонализации", "Диагностические данные могут использоваться для персонализации")
    ThirdPartySuggestionsOff = @("Сторонние предложения выключены", "Могут появляться сторонние предложения")
    SearchLocationOff = @("Поиск не использует местоположение", "Поиск может использовать местоположение")
    RemovableDriveIndexingOff = @("Съемные диски не индексируются", "Съемные диски могут индексироваться")
    ClipboardHistoryOff = @("Журнал буфера обмена не хранится", "Журнал буфера обмена может храниться")
    CrossDeviceClipboardOff = @("Буфер обмена не синхронизируется между устройствами", "Буфер обмена может синхронизироваться между устройствами")
    CortanaOff = @("Cortana выключена", "Cortana разрешена")
    FindMyDeviceOff = @("Поиск устройства выключен", "Поиск устройства разрешен")
    BrowserSyncOff = @("Параметры браузера не синхронизируются", "Параметры браузера могут синхронизироваться")
    OnlineSpeechOff = @("Онлайн-распознавание речи выключено", "Онлайн-распознавание речи на выбор пользователя")
    AdvertisingIdPolicyOff = @("Рекламный ID выключен политикой", "Рекламный ID на выбор пользователя")
    SearchHighlightsOff = @("Основные моменты поиска выключены", "Основные моменты поиска включены")
    WebSearchResultsOff = @("Поиск не показывает веб-результаты", "Поиск может показывать веб-результаты")
    MapsAutoUpdateOff = @("Карты не обновляются автоматически", "Обновление карт на выбор пользователя")
    WerPolicyOff = @("Отчеты об ошибках Windows выключены", "Отчеты об ошибках по панели управления")
    WerAdditionalDataOff = @("Дополнительные данные об ошибках отклоняются", "Дополнительные данные по настройкам согласия")
    TileNotificationsOff = @("Плитки не обновляются", "Плитки могут обновляться")
    LinguisticDataOff = @("Данные рукописного ввода и набора не отправляются", "Данные рукописного ввода и набора могут отправляться")
    GameDvrPolicyOff = @("Запись игр не разрешена", "Запись игр разрешена")
    FontProvidersOff = @("Только локальные шрифты, без трафика шрифтов", "Windows может загружать шрифты")
    PhoneLinkOff = @("Этот ПК не связывается с телефоном", "Связь телефона с ПК разрешена")
    SpeechModelUpdateOff = @("Речевые модели не обновляются", "Речевые модели могут обновляться")
    NotificationMirroringOff = @("Уведомления не зеркалируются", "Уведомления могут зеркалироваться")
    WiFiSenseOff = @("Без автоподключения к предлагаемым хот-спотам", "Автоподключение к предлагаемым хот-спотам разрешено")
    InkSuggestedAppsOff = @("Без предлагаемых приложений в Ink Workspace", "Предлагаемые приложения в Ink Workspace разрешены")
    CortanaAboveLockOff = @("Cortana требует разблокированный ПК", "Cortana работает на экране блокировки")
    PeopleBarOff = @("Панель «Люди» скрыта", "Панель «Люди» может показываться")
    DriverUpdatesOff = @("Центр обновления не ставит драйверы", "Центр обновления может ставить драйверы")
    RecallSnapshotsOff = @("Recall не сохраняет снимки", "Recall может сохранять снимки")
    WidgetsPolicyOff = @("Виджеты не разрешены", "Виджеты разрешены")
    SearchBoxHistoryOff = @("Поиск в Проводнике не хранит историю", "Поиск в Проводнике хранит историю")
    BackgroundAppsPolicyOff = @("Приложения Windows заблокированы в фоне", "Приложения Windows могут работать в фоне")
    CloudSearchOff = @("Поиск не использует облако", "Поиск может использовать облако")
    IndexerBatteryPause = @("Индексация на паузе от батареи", "Индексация идёт от батареи")
    NoAutoRebootLoggedOn = @("Без автоперезагрузки при входе", "Обновления могут перезагрузить при входе")
    AccountNotifStartOff = @("Нет уведомлений учётной записи в Пуске", "Уведомления учётной записи в Пуске")
    SettingsOnlineTipsOff = @("Параметры без онлайн-советов", "Параметры могут получать онлайн-советы")
    NewsFeedsPolicyOff = @("Новости и интересы запрещены", "Новости и интересы разрешены")
    LockScreenToastsOff = @("Нет всплывающих на экране блокировки", "Всплывающие на экране блокировки разрешены")
    CloudNotificationsOff = @("Сетевые уведомления WNS выключены", "Сетевые уведомления WNS включены")
    AppTelemetryOff = @("Телеметрия приложений выключена", "Телеметрия приложений включена")
    StepsRecorderOff = @("Средство записи действий выключено", "Средство записи действий включено")
    CeipOff = @("CEIP выключена для всех пользователей", "CEIP как раньше")
    AutoPlayOffAllDrives = @("Автозапуск выключен везде", "Автозапуск как раньше")
    AutorunCommandsOff = @("Команды AutoRun не выполняются", "Команды AutoRun как раньше")
    HandwritingSharingOff = @("Образцы почерка не передаются", "Передача почерка как раньше")
    HandwritingErrorReportsOff = @("Отчеты об ошибках почерка выключены", "Отчеты об ошибках почерка как раньше")
    WebWizardDownloadOff = @("Поставщики веб-мастеров не загружаются", "Поставщики веб-мастеров как раньше")
    WebWizardTasksOff = @("Заказ отпечатков и веб-публикация выключены", "Заказ отпечатков и веб-публикация как раньше")
    LockScreenCameraOff = @("Камера экрана блокировки выключена", "Камера экрана блокировки как раньше")
    LockScreenSlideshowOff = @("Слайд-шоу экрана блокировки выключено", "Слайд-шоу экрана блокировки как раньше")
    StoreOpenWithOff = @("Поиск в Store в «Открыть с помощью» выключен", "Поиск в Store в «Открыть с помощью» как раньше")
    HttpPrintingOff = @("Печать через HTTP выключена", "Печать через HTTP как раньше")
    WebPnPDownloadOff = @("Загрузка драйверов печати по HTTP выключена", "Загрузка драйверов печати по HTTP как раньше")
    EventViewerLinksOff = @("Ссылки в просмотре событий выключены", "Ссылки в просмотре событий как раньше")
    StartRecentlyAddedOff = @("Список «Недавно добавленные» скрыт", "Список «Недавно добавленные» как раньше")
    StartMostUsedOff = @("Список «Часто используемые» скрыт", "Список «Часто используемые» как раньше")
    NewAppAlertOff = @("Уведомление о новом приложении выключено", "Уведомление о новом приложении как раньше")
    RecentDocsHistoryOff = @("Журнал недавних документов выключен", "Журнал недавних документов как раньше")
    CrossDeviceOff = @("Взаимодействие между устройствами выключено", "Взаимодействие между устройствами как раньше")
    LogonClearBackground = @("Фон входа четкий", "Фон входа как раньше")
    InventoryCollectorOff = @("Сборщик инвентаризации выключен", "Сборщик инвентаризации как раньше")
    ProgramCompatAssistantOff = @("Помощник по совместимости программ выключен", "Помощник по совместимости программ как раньше")
    SettingSyncOff = @("Синхронизация параметров выключена", "Синхронизация параметров как раньше")
    OneSettingsOff = @("Загрузки OneSettings выключены", "Загрузки OneSettings как раньше")
    WerLoggingOff = @("Записи WER в журнале событий выключены", "Записи WER в журнале событий как раньше")
    PcLocationOff = @("Расположение выключено", "Расположение как раньше")
    HelpFeedbackOff = @("Отзывы справки выключены", "Отзывы справки как раньше")
    BalloonAdsOff = @("Рекламные подсказки выключены", "Рекламные подсказки как раньше")
    NewHardwareBalloonsOff = @("Подсказки о новом оборудовании выключены", "Подсказки о новом оборудовании как раньше")
    TelemetryNoticeOff = @("Уведомления о телеметрии выключены", "Уведомления о телеметрии как раньше")
    AppDiagnosticInfoOff = @("Диагностика между приложениями запрещена", "Диагностика между приложениями как раньше")
    AppNotificationAccessOff = @("Доступ приложений к уведомлениям запрещен", "Доступ приложений к уведомлениям как раньше")
    CopilotPolicyOff = @("Windows Copilot выключен", "Windows Copilot как раньше")
    AppUnpairedDevicesOff = @("Связь с несопряженными устройствами запрещена", "Связь с несопряженными устройствами как раньше")
    MtpAutoplayOff = @("Автозапуск для телефонов и камер выключен", "Автозапуск для телефонов и камер как раньше")
    StorePinOff = @("Store не закреплен на панели", "Store на панели как раньше")
    AllBalloonsOff = @("Всплывающие уведомления выключены", "Всплывающие уведомления как раньше")
    SpiAnimationsOff = @("Анимация окон и элементов управления выключена", "Анимация как раньше")
    BgMotionAppsOff = @("Фоновым приложениям запрещен доступ к движениям", "Доступ к движениям в фоне как раньше")
    MeteredSyncOff = @("Нет синхронизации в лимитных подключениях", "Синхронизация в лимитных подключениях как раньше")
    PasswordSyncOff = @("Синхронизация паролей выключена", "Синхронизация паролей как раньше")
    WinSettingsSyncOff = @("Синхронизация других параметров Windows выключена", "Синхронизация других параметров как раньше")
    AppSettingsSyncOff = @("Синхронизация параметров приложений выключена", "Синхронизация параметров приложений как раньше")
    ThemeSyncOff = @("Синхронизация персонализации рабочего стола выключена", "Синхронизация персонализации рабочего стола как раньше")
    PersonalizeSyncOff = @("Синхронизация персонализации выключена", "Синхронизация персонализации как раньше")
    RestartNotifOff = @("Уведомления об автоматическом перезапуске выключены", "Уведомления о перезапуске как раньше")
    AppUsageTrackOff = @("Отслеживание использования приложений выключено", "Отслеживание использования приложений как раньше")
    NotifCenterOff = @("Центр уведомлений удален", "Центр уведомлений как раньше")
    DiagViewerOff = @("Средство просмотра диагностических данных выключено", "Средство просмотра диагностических данных как раньше")
    DwmAnimOff = @("Анимация окон выключена (политика)", "Анимация окон как раньше")
    LockAppNotifOff = @("Уведомления на экране блокировки выключены", "Уведомления на экране блокировки как раньше")
    CloudContentOff = @("Оптимизированное для облака содержимое выключено", "Облачное содержимое как раньше")
    AcctStateContentOff = @("Содержимое о состоянии учетной записи выключено", "Содержимое о состоянии учетной записи как раньше")
    FirstLogonAnimOff = @("Анимация при первом входе выключена", "Анимация при первом входе как раньше")
    MsgCloudSyncOff = @("Облачная синхронизация сообщений выключена", "Синхронизация сообщений как раньше")
    PrivacyOobeOff = @("Экраны конфиденциальности при входе выключены", "Экраны конфиденциальности как раньше")
    StandbyNetBattOff = @("Сеть в ожидании от батареи не гарантируется", "Сеть в режиме ожидания как раньше")
    StandbyNetACOff = @("Сеть в ожидании от сети не гарантируется", "Сеть в режиме ожидания как раньше")
    MapsSettingsTrafficOff = @("Трафик страницы «Автономные карты» выключен", "Трафик страницы «Автономные карты» как раньше")
    SigninAccountDetailsOff = @("Сведения об учетной записи при входе заблокированы", "Сведения об учетной записи при входе как раньше")
    ExplorerMenuBarOn = @("Строка меню проводника всегда видна", "Строка меню проводника как раньше")
    FastUserSwitchHide = @("«Сменить пользователя» скрыто", "«Сменить пользователя» как раньше")
    BalloonNotificationsOn = @("Уведомления как всплывающие подсказки (после перезагрузки)", "Уведомления как раньше")
    TrayIconPromotionOff = @("Новые значки уведомлений остаются скрытыми", "Продвижение значков как раньше")
    AeroShakeOff = @("Aero Shake выключен", "Aero Shake как раньше")
    ControlPanelIconView = @("Панель управления открывается значками", "Вид панели управления как раньше")
    AutocorrectOff = @("Автоисправление выключено", "Автоисправление как раньше")
    TextPredictionsOff = @("Предложения текста выключены", "Предложения текста как раньше")
    HighlightMisspelledOff = @("Выделение ошибок выключено", "Выделение ошибок как раньше")
    InsertSpaceAfterPredictionOff = @("Без пробела после варианта", "Пробел после варианта как раньше")
    ContentViewSnippetsOff = @("Фрагменты в режиме «Содержимое» выключены", "Фрагменты в режиме «Содержимое» как раньше")
    RemoteJumpListItemsOff = @("Удаленные элементы в списках переходов выключены", "Удаленные элементы в списках переходов как раньше")
    RemoteIndexQueriesOff = @("Удаленные запросы к индексу заблокированы", "Удаленные запросы к индексу как раньше")
    LocalSecurityQuestionsOff = @("Локальные контрольные вопросы выключены", "Локальные контрольные вопросы как раньше")
    DefenderScanLowCpu = @("Плановые проверки с низким приоритетом ЦП", "Приоритет плановых проверок как раньше")
    RestartAutoSignOnOff = @("Автоматический вход после перезапуска выключен", "Автоматический вход после перезапуска как раньше")
    DefenderEnhancedNotifyOff = @("Расширенные уведомления Defender выключены", "Расширенные уведомления Defender как раньше")
    DefenderRestorePointOn = @("Ежедневная точка восстановления Defender включена", "Точка восстановления Defender как раньше")
    StartRunAsOtherUserOn = @("Запуск от имени другого пользователя виден в «Пуск»", "Запуск от имени другого пользователя как раньше")
    MeetNowIconOff = @("Значок «Провести собрание» скрыт", "Значок «Провести собрание» как раньше")
    HibernateMenuOn = @("Гибернация видна в меню питания", "Гибернация в меню как раньше")
    WmpMusicMetadataOff = @("Получение сведений о музыке в Media Player выключено", "Получение сведений о музыке как раньше")
    WmpDiscMetadataOff = @("Получение сведений о CD и DVD в Media Player выключено", "Получение сведений о CD и DVD как раньше")
    DeviceMetadataAppsOff = @("Загрузка приложений метаданных устройств выключена", "Загрузка приложений метаданных устройств как раньше")
    PerfTrackOff = @("Отслеживание PerfTrack выключено", "Отслеживание PerfTrack как раньше")
    LegacyShutdownPipeOff = @("Устаревший интерфейс удаленного завершения выключен", "Устаревший интерфейс удаленного завершения как раньше")
    WmpMediaSharingOff = @("Общий доступ к мультимедиа Media Player заблокирован", "Общий доступ к мультимедиа как раньше")
    ScheduledDiagnosticsOff = @("Плановая диагностика выключена", "Плановая диагностика как раньше")
    LocationScriptingOff = @("Сценарии расположения выключены", "Сценарии расположения как раньше")
    WmpCodecDownloadOff = @("Загрузка кодеков заблокирована", "Загрузка кодеков как раньше")
    ActiveHelpLinksOff = @("Активные ссылки справки выключены", "Активные ссылки справки как раньше")
    AppsUserInfoAccessOff = @("Сведения о пользователе скрыты от приложений", "Общий доступ к сведениям как раньше")
    RecommendedTroubleshootingAsk = @("Рекомендуемое устранение спрашивает сначала", "Рекомендуемое устранение как раньше")
    EdgeBackgroundOff = @("Edge не запускается при входе и не остается в фоне", "Edge может запускаться при входе и оставаться в фоне")
}

$script:SIText['hi'] = @{
    Advanced = "एडवांस्ड"
    AutoBoost = "AUTO-BOOST"
    BoostDiscord = "Discord ओवरले बंद नहीं होता।"
    BoostDone = "GAME BOOST चालू है।"
    BoostHint = "खेलते समय बंद करने वाले प्रोग्राम चुनें। शुरू में कुछ भी चुना नहीं है।"
    BoostNoApps = "कोई प्रोग्राम चुना नहीं है, इसलिए कुछ भी बंद नहीं होता।"
    BoostNothing = "आम बैकग्राउंड प्रोग्राम अभी नहीं चल रहे।"
    BoostPickFirst = "कुछ भी चुना नहीं है। BOOST LIST में बंद करने वाले प्रोग्राम चुनें, फिर GAME BOOST दोबारा दबाएँ।"
    BoostPickLabel = "BOOST LIST में प्रोग्राम चुनें।"
    BoostPlan = "पावर प्लान: {0}"
    BoostResult = "+{0} MB खाली RAM"
    BottleneckDetails = "CPU {0} - GPU {1} - RAM {2} - डिस्क {3}"
    BottleneckLine = "सबसे बड़ी सीमा: {0}"
    BottleneckOk = "सबसे बड़ी सीमा: कोई नहीं। यह PC ठीक दिखता है।"
    BtnApplyChecked = "चुने हुए लागू करें"
    BtnBoost = "GAME BOOST"
    BtnGameOver = "GAME OVER"
    BtnGaming = "गेमिंग प्रीसेट"
    BtnMeasure = "मापें"
    BtnOpenLog = "लॉग फ़ोल्डर खोलें"
    BtnOptimize = "ऑप्टिमाइज़"
    BtnPickGame = "गेम जोड़ें"
    BtnRefresh = "स्थिति रिफ्रेश करें"
    BtnRestorePoint = "रिस्टोर पॉइंट"
    BtnSaveCard = "नतीजा सेव करें"
    BtnUndoAll = "सब पहले जैसा करें"
    CardAfter = "बाद में"
    CardBefore = "पहले"
    CardMade = "SIGAME से बनाया - YouTube @SINEWS-q5x"
    CardNoMeasure = "अभी कोई माप नहीं"
    CardSaved = "शेयर कार्ड सेव हुआ: {0}"
    CardTitle = "SIGAME - मेरा नतीजा"
    FooterBase = "SIGAME by SI NEWS. लॉग: {0}"
    GameEpic = "Epic Games"
    GameFullscreen = "फ़ुलस्क्रीन ऑप्टिमाइज़ेशन बंद"
    GameGpu = "GPU हाई परफ़ॉर्मेंस"
    GameNothing = "इस PC पर कोई Steam या Epic गेम नहीं मिला।"
    GameOverDone = "पावर प्लान और बंद किए गए प्रोग्राम वापस आ गए।"
    GameSteam = "Steam"
    LabelDns = "DNS जवाब"
    LabelFreeRam = "खाली RAM"
    LabelSpeed = "डाउनलोड स्पीड"
    LabelStartupApps = "चालू स्टार्टअप ऐप"
    LimitDisk = "सिस्टम डिस्क में 15% से कम खाली जगह"
    LimitGpu = "इंटीग्रेटेड ग्राफ़िक्स"
    LimitHdd = "सिस्टम डिस्क हार्ड डिस्क (HDD) है"
    LimitNone = "कोई बड़ी समस्या नहीं: {0}"
    LimitRam = "RAM {0} GB"
    OptimizeHint = "एक क्लिक: इस PC के लिए सभी सुरक्षित ट्वीक।"
    ProveIt = "साबित करें"
    SectionBoost = "BOOST LIST"
    SectionGames = "आपके गेम"
    SectionMachine = "आपका PC"
    SectionNetwork = "नेटवर्क और डाउनलोड"
    SectionPerGame = "हर गेम के लिए"
    SectionStartup = "स्टार्टअप ऐप"
    SectionTemp = "अस्थायी फ़ाइलें"
    StatusDone = "हो गया"
    StatusMeasuring = "माप रहे हैं ..."
    StatusPreparing = "सिस्टम रिस्टोर पॉइंट और JSON बैकअप बना रहे हैं, हर ट्वीक की असली स्थिति पढ़ रहे हैं ..."
    StatusProgress = "{0} / {1}"
    StatusReady = "तैयार। ट्वीक चुनकर लागू करें दबाएँ, या गेमिंग प्रीसेट इस्तेमाल करें।"
    StatusStarting = "SIGAME शुरू हो रहा है ..."
    StatusWorking = "SIGAME अभी शुरू हो रहा है। थोड़ा इंतज़ार करें।"
    Subtitle = "Windows 10 / Windows 11 के गेमिंग ट्वीक"
    TrustFooter = "ओपन सोर्स। हर बदलाव वापस किया जा सकता है। रिस्टोर पॉइंट बना: {0}"
    TrustFooterWaiting = "ओपन सोर्स। हर बदलाव वापस किया जा सकता है। रिस्टोर पॉइंट: इंतज़ार ..."
}
$script:SICommunityText['hi'] = @{
    AddDone = "गेम सूची में जोड़ा गया: {0}। इसे ऑप्टिमाइज़ करने के लिए ऑप्टिमाइज़ या खेलें दबाएँ।"
    AddFail = "गेम नहीं जोड़ा जा सका: {0}"
    AddLauncher = "{0} गेम नहीं, लॉन्चर लगता है। SIGAME को गेम का अपना exe चाहिए (गेम फ़ोल्डर में, अक्सर Bin या Binaries फ़ोल्डर में)।`n`nफिर भी {0} जोड़ें?"
    AddTitle = "जोड़ने के लिए गेम की exe फ़ाइल (.exe) चुनें"
    AskAfterAdd = "गेम जोड़ा गया: {0}। क्या आप चाहते हैं कि SI NEWS इस गेम के लिए अल्टीमेट SI PRESET बनाए?"
    BtnFeedback = "गेम रिक्वेस्ट / फ़ीडबैक"
    BtnPreset = "SI PRESET"
    BtnPresets = "SI PRESETS"
    BtnRequest = "रिक्वेस्ट"
    GamesScanning = "इस PC पर गेम ढूँढ रहे हैं..."
    PresetApplied = "लागू"
    PresetApply = "लागू करें"
    PresetConfirm = "{0} - {1}`n`n{2}`n`nअभी लागू करें?"
    PresetDone = "SI PRESET {0} लागू हुआ। जानकारी SI-GAME.log में है।"
    PresetFail = "SI PRESET {0} लागू नहीं हुआ: {1}"
    PresetPickGame = "{0} इस PC पर नहीं मिला।`n`n{1}`n`nहाँ = SIGAME को गेम की .exe की जगह दिखाएँ, फिर दोबारा लागू करें`nनहीं = बंद करें"
    PresetPickTitle = "{0} की .exe कहाँ है?"
    PresetRunning   = "{0} खुला है।`n`n{1}`n`nअभी गेम बंद करें, फिर:`nहाँ = दोबारा लागू करें`nनहीं = रद्द करें"
    PresetFound = "इस PC पर मिला"
    PresetNotFound = "नहीं मिला"
    PresetUndoAsk = "SI PRESET {0} पहले से लागू है।`n`nहाँ = मूल सेटिंग वापस (पहले जैसा)`nनहीं = दोबारा लागू करें"
    PresetsAuto = "नए SI PRESETS डाउनलोड हुए: {0}"
    PresetsGot = "{0} SI PRESETS डाउनलोड हुए।"
    PresetsIntro = "SI NEWS वीडियो में बनी अल्टीमेट सेटिंग। मिला = वह गेम इस PC पर है।"
    PresetsNew = "GitHub पर {0} नए या अपडेट हुए SI PRESETS:`n`n{1}`n`nअभी डाउनलोड करें?"
    PresetsNone = "इस खोज से कोई प्रीसेट मेल नहीं खाता।"
    PresetsOffline = "GitHub से कनेक्ट नहीं हो सका: {0}"
    PresetsSearch = "गेम खोजें..."
    PresetsTitle = "SI PRESETS"
    PresetsUpToDate = "प्रीसेट अप टू डेट हैं ({0})।"
    PresetsUpdate = "नए प्रीसेट देखें"
    ReqCancel = "रद्द करें"
    ReqGame = "गेम (वह भी जो SIGAME को नहीं मिला):"
    ReqIntro = "SI NEWS को बताएँ कि कौन सा गेम ट्यून करना है और आप क्या चाहते हैं। सबसे ज़्यादा माँगे गए गेम को SIGAME में अल्टीमेट प्रीसेट मिलता है।"
    ReqMessage = "कुछ और? (वैकल्पिक)"
    ReqNoGame = "पहले गेम का नाम लिखें।"
    ReqPreview = "क्या भेजा जाएगा:"
    ReqSend = "भेजें"
    ReqSent = "रिक्वेस्ट SI NEWS को भेजी गई: {0}। धन्यवाद!"
    ReqTitle = "SI PRESET माँगें"
    ReqWants = "आप क्या चाहते हैं?"
    TelemetryOff = "गुमनाम आँकड़े बंद।"
    TelemetryOn = "गुमनाम आँकड़े चालू: हफ़्ते में एक बार SI NEWS को आपके गेम के नाम और CPU/GPU मॉडल व RAM मिलते हैं (कोई ID नहीं, कोई फ़ाइल नहीं), ताकि अगले SI PRESETS चुने जा सकें।"
    TelemetryTurnOff = "बंद करें"
    TelemetryTurnOn = "चालू करें"
    TrayText = "Auto-Boost बैकग्राउंड में आपके गेम पर नज़र रखता है।"
    TrayTitle = "SIGAME ट्रे में चल रहा है"
    UpdateAsk = "GitHub पर SIGAME {0} है (यह कॉपी {1} है)।`n`n{2}`n`nअभी अपडेट करें? आपकी सेटिंग, बैकअप और प्रीसेट वैसे ही रहेंगे।"
    UpdateBusy = "SIGAME {0} डाउनलोड हो रहा है..."
    UpdateDone = "SIGAME {0} इंस्टॉल हुआ। SIGAME फिर से शुरू हो रहा है।"
    UpdateFail = "अपडेट इंस्टॉल नहीं हुआ, कुछ नहीं बदला: {0}"
    UpdatedTo = "SIGAME अपने-आप {0} पर अपडेट हुआ।"
    WantFps = "ज़्यादा FPS"
    WantLoad = "तेज़ लोडिंग"
    WantLowEnd = "कमज़ोर PC पर चलाना"
    WantStutter = "अटकना / क्रैश ठीक करना"
    WantUltra = "मेनू की सीमा से ऊपर ग्राफ़िक्स"
    WantWide = "अल्ट्रावाइड / 144 Hz+"
    WhatsNew = "SIGAME अपने-आप {0} पर अपडेट हुआ।`n`nनया क्या है:`n{1}"
}
$script:SIFpsText['hi'] = @{
    BtnFps = "FPS"
    FpsAutoAsk = "हर बार खेलें से गेम शुरू करने पर FPS अपने-आप मापें?`n`nSIGAME गेम लोड होने के लिए 90 सेकंड रुकता है, बिना पॉपअप 60 सेकंड मापता है, फिर छोटा नोटिफ़िकेशन दिखाकर नतीजा कार्ड सेव करता है। हाँ = चालू, नहीं = बंद (FPS बटन काम करता रहता है)।"
    FpsAutoDone = "{0}: औसत {1} FPS, 1% low {2} FPS।"
    FpsAutoVBetter = "पिछली बार से तेज़।"
    FpsAutoVMixed = "पिछली बार की तुलना में मिला-जुला।"
    FpsAutoVNoise = "पिछली बार की तुलना में कोई असली बदलाव नहीं।"
    FpsAutoVWorse = "पिछली बार से धीमा: गेम बंद करने पर SIGAME पूछेगा कि बाद में जोड़ा गया प्रीसेट हटाना है या नहीं।"
    FpsBest = "`n`nपिछले {0} मापों में सबसे अच्छा: औसत {1} FPS, 1% low {2} FPS ({3}){4}"
    FpsBestSet = ", SI PRESETS: {0}"
    FpsBoundBal = "`n`nबॉटलनेक: संतुलित (ग्राफ़िक्स कार्ड हर फ़्रेम के {0}% समय काम करता है)।"
    FpsBoundCPU = "`n`nबॉटलनेक: CPU या FPS लिमिट (ग्राफ़िक्स कार्ड हर फ़्रेम के सिर्फ़ {0}% समय काम करता है)। पहले FPS लिमिट / V-Sync देखें; यहाँ ग्राफ़िक्स बढ़ाने से FPS लगभग नहीं गिरता।"
    FpsBoundGPU = "`n`nबॉटलनेक: GPU (ग्राफ़िक्स कार्ड हर फ़्रेम के {0}% समय काम करता है)। ज़्यादा FPS के लिए रेज़ोल्यूशन, शैडो या अपस्केलिंग क्वालिटी कम करें; CPU ट्वीक मदद नहीं करेंगे।"
    FpsBusy = "FPS माप पहले से चल रहा है।"
    FpsCard = "`n`nनतीजा कार्ड {0} में सेव और कॉपी हुआ: Discord या Reddit में Ctrl+V से पेस्ट करें।"
    FpsCompare = "`n`nपिछला माप ({0}): औसत {1} FPS, 1% low {2} FPS`nबदलाव: औसत {3}, 1% low {4}"
    FpsGetTool = "FPS मापने के लिए SIGAME, PresentMon (Intel, ओपन सोर्स MIT, 1 MB) को उसके आधिकारिक GitHub पेज से डाउनलोड करता है और उसका SHA-256 फ़िंगरप्रिंट जाँचता है।`n`nअभी डाउनलोड करें?"
    FpsInput = "`nइनपुट से स्क्रीन तक: {0} ms (मीडियन, माप के दौरान की-बोर्ड और माउस से)।"
    FpsKeyNoGame = "SIGAME सूची का कोई गेम नहीं चल रहा।"
    FpsKeyNoTool = "PresentMon पाने के लिए पहले SIGAME में एक बार FPS दबाएँ।"
    FpsKeyStart = "{0}: {1} सेकंड माप रहे हैं, खेलते रहें।"
    FpsNoFrames = "{0} से कोई फ़्रेम नहीं आए: माप के दौरान गेम स्क्रीन पर रखें और फिर से कोशिश करें।"
    FpsNotRun = "{0} नहीं चल रहा।`n`nगेम शुरू करें, फिर FPS क्लिक करें: SIGAME {1} सेकंड रुकता है ताकि आप गेम में लौट सकें, फिर खेलते समय {2} सेकंड मापता है।"
    FpsPresets = "`n`nसक्रिय SI PRESETS: {0}"
    FpsPro = "`n0.1% low: {0} FPS`nसबसे धीमा फ़्रेम: {1} ms`nअटकन: {2} (मीडियन से 2 गुना से ज़्यादा धीमे फ़्रेम)"
    FpsProShort = "`nसबसे धीमा फ़्रेम: {0} ms`nअटकन: {1} (मीडियन से 2 गुना से ज़्यादा धीमे फ़्रेम)"
    FpsResult = "{0}`n`nऔसत: {1} FPS`n1% low: {2} FPS`n({4} सेकंड में {3} फ़्रेम)"
    FpsShared = "`n`nगुमनाम आँकड़े चालू: ये संख्याएँ CPU/GPU मॉडल के साथ SI NEWS को भेजी गईं (कोई फ़ाइल नहीं, कोई ID नहीं)।"
    FpsStart = "{0} का FPS माप`n`nअभी गेम में लौटें और सामान्य रूप से खेलें। {1} सेकंड में शुरू होकर {2} सेकंड चलेगा; फिर SIGAME नतीजा दिखाएगा।"
    FpsStatus = "{0} का FPS माप रहे हैं... गेम में लौटें और खेलें।"
    FpsStutCmp = "`nपहले अटकन: {0}, अब: {1}"
    FpsTip = "खेलते समय इस गेम का FPS मापता है (60 सेकंड)। SI PRESET से पहले और बाद में मापें।"
    FpsTitle = "SIGAME FPS"
    FpsToolBad = "PresentMon डाउनलोड नहीं हुआ या फ़िंगरप्रिंट मेल नहीं खाया: कुछ भी नहीं चलाया गया।"
    FpsUndoAsk = "SI PRESET {0} के बाद FPS गिर गया।`n`nअभी मूल सेटिंग वापस लाएँ (पहले जैसा)? फिर गेम रीस्टार्ट करके दोबारा मापें।"
    FpsUndoDone = "SI PRESET {0} हटाया गया: मूल सेटिंग वापस आ गईं। गेम रीस्टार्ट करके दोबारा मापें।"
    FpsVBetter = "`n`nनतीजा: पिछले माप से तेज़।"
    FpsVMixed = "`n`nनतीजा: मिला-जुला। औसत और 1% low उल्टी दिशा में गए: गेम में उसी जगह फिर से मापें।"
    FpsVNoise = "`n`nनतीजा: कोई असली बदलाव नहीं। SIGAME सिर्फ़ औसत या 1% low में {0}% से ज़्यादा बदलाव गिनता है।"
    FpsVUnsteady = "`n`nनतीजा: कोई साफ़ बदलाव नहीं। बिना कुछ बदले एक ही माप में भी औसत {0}% और 1% low {1}% हिला: इससे छोटे अंतर नहीं गिने जाते। कुछ और खोले बिना उसी सीन में फिर से मापें।"
    FpsVWorse = "`n`nनतीजा: पिछले माप से धीमा। आख़िरी प्रीसेट या ट्वीक हटाकर फिर से मापें।"
}
$script:SIGuardText['hi'] = @{
    Line = "GUARD: {0} ऑप्टिमाइज़ेशन बंद हो गए ({1})। दोबारा लागू करने के लिए {2} दबाएँ।"
    Title = "SIGAME GUARD"
}
$script:SIProText['hi'] = @{
    BtnDriver = "{0} ड्राइवर पेज"
    BtnExport = "प्रोफ़ाइल एक्सपोर्ट करें"
    BtnImport = "प्रोफ़ाइल इंपोर्ट करें"
    BtnWhatsNew = "नया क्या है"
    BtnZip = "सपोर्ट zip"
    DriverTip = "आपके GPU निर्माता का आधिकारिक ड्राइवर डाउनलोड पेज खोलता है।"
    ExportDone = "प्रोफ़ाइल सेव हुआ:`n{0}"
    Gpu = "GPU: {0}  -  ड्राइवर {1} ({2})"
    HintBattery = "{0} बैटरी पर शुरू हुआ। पूरी स्पीड के लिए चार्जर लगाएँ।"
    HintPreset = "{0} के लिए SI PRESET `"{1}`" तैयार है और अभी लागू नहीं है। SIGAME > SI PRESETS खोलें।"
    ImportBad = "यह फ़ाइल SIGAME प्रोफ़ाइल नहीं है।"
    ImportDone = "प्रोफ़ाइल इंपोर्ट हुआ: बूस्ट सूची में {0} गेम।"
    ImportPreset = "इस प्रोफ़ाइल में {0} SI PRESETS हैं ऐसे गेम के लिए जो यहाँ मिले और अभी लागू नहीं हैं। अभी लागू करें? हर एक के लिए पहले पूछा जाएगा।"
    LaunchOpt = "{0} के लिए एक और कदम: लॉन्च ऑप्शन {1} कॉपी हो गया।`n`nSteam में: गेम पर राइट-क्लिक > Properties > Launch Options, पेस्ट करें (Ctrl+V)।"
    NoNotes = "अभी कोई नोट नहीं: अगले अपडेट के बाद दिखेंगे।"
    PowerAc = "पावर: चार्जर से जुड़ा।"
    PowerBat = "पावर: बैटरी पर ({0}%)। खेलने से पहले चार्जर लगाएँ: कई लैपटॉप बैटरी पर CPU और GPU सीमित करते हैं।"
    PowerNone = "पावर: कोई बैटरी नहीं (डेस्कटॉप)।"
    ProfileTip = "आपकी बूस्ट सूची, लागू SI PRESETS और गुमनाम आँकड़ों की पसंद एक फ़ाइल में: इसे रखें या नई इंस्टॉल के बाद इंपोर्ट करें।"
    Title = "PC जाँच और PRO टूल"
    VoteDown = "यह प्रीसेट मेरे लिए ठीक नहीं"
    VoteLocal = "{0} के लिए वोट यहाँ सेव हुआ; गुमनाम आँकड़े बंद हैं, इसलिए भेजा नहीं गया।"
    VoteThanks = "धन्यवाद, {0} के लिए वोट भेजा गया।"
    VoteUp = "इस प्रीसेट से मदद मिली"
    ZipDone = "डेस्कटॉप पर सेव हुआ:`n{0}`n`nइसमें SIGAME की रिपोर्ट और लॉग हैं। कोई पासवर्ड नहीं; लॉग में फ़ोल्डर पाथ हो सकते हैं: शेयर करने से पहले देख लें।"
    ZipFail = "सपोर्ट zip नहीं बन सका: {0}"
    ZipTip = "SIGAME की रिपोर्ट और लॉग को डेस्कटॉप पर एक zip में इकट्ठा करता है, ताकि GitHub issue में जोड़ सकें।"
}
$script:SIHudTextMore['hi'] = @{
    AuditInitSub = "सिस्टम ट्वीक, नेटवर्क लेटेंसी और इंस्टॉल किए गए गेम जाँच रहे हैं..."
    AuditInitTitle = "PC स्कैन हो रहा है..."
    AuditNeedFmt = "PC स्थिति: ऑप्टिमाइज़ेशन चाहिए ({0}% - ट्वीक {1}/{2}, गेम {3}/{4})"
    AuditOptFmt = "PC स्थिति: {0}% ऑप्टिमाइज़्ड (ट्वीक {1}/{2}, गेम {3}/{4})"
    AuditPartFmt = "PC स्थिति: आंशिक रूप से ऑप्टिमाइज़्ड ({0}% - ट्वीक {1}/{2}, गेम {3}/{4})"
    AuditSubNeedFmt = "पहचाना गया प्रोफ़ाइल: {0}। {1} ऑप्टिमाइज़ेशन तैयार हैं। सब कुछ अपने-आप ऑप्टिमाइज़ करने के लिए {2} दबाएँ।"
    AuditSubOptFmt = "सक्रिय प्रोफ़ाइल: {0}। आपका PC और गेम सबसे अच्छे परफ़ॉर्मेंस पर सेट हैं।"
    AutoStartWindows = "Windows के साथ शुरू करें (Auto-Boost के साथ सिस्टम ट्रे में छोटा)"
    BadgeActive = "[सक्रिय]"
    BadgePending = "[बाकी]"
    BarGames = "गेम और GPU अधिकतम"
    BarKernel = "कर्नेल और सिस्टम"
    BtnAddGame = "+ गेम जोड़ें (.EXE)"
    BtnInspect = "जाँचें"
    BtnOptimize = "ऑप्टिमाइज़"
    BtnPlay = "खेलें"
    BtnRebootNow = "अभी रीस्टार्ट"
    BtnTest = "टेस्ट"
    BtnUndo = "सब पहले जैसा करें"
    Card1Title = "1. फ़्रेम टाइम माप और सक्रिय कर्नेल ट्वीक"
    Card2Sub = "ऑप्टिमाइज़ करने से सभी गेम को हाई-परफ़ॉर्मेंस GPU, ऊँची CPU/IO प्राथमिकता, बिना फ़ुलस्क्रीन लैग और RAM Auto-Boost मिलता है।"
    Card2Title = "2. मिले हुए PC गेम"
    Card2TitleFmt = "2. मिले हुए PC गेम (कुल {0}, {1} ऑप्टिमाइज़्ड)"
    DiskFreeFmt = "{0} ({1} GB खाली)"
    GameNeedBadge = "[ऑप्टिमाइज़ेशन चाहिए]"
    GameOptBadge = "[ऑप्टिमाइज़्ड]"
    GamesEmpty = "स्टोर से कोई गेम अपने-आप नहीं मिला। `"+ गेम जोड़ें (.EXE)`" से कोई भी गेम जोड़ें।"
    GaugePing = "PING MS"
    GaugeReactivity = "रिस्पॉन्स %"
    GaugeTimer = "टाइमर MS"
    HeaderBackupInit = "बैकअप: जाँच रहे हैं..."
    HeaderRestoreInit = "रिस्टोर पॉइंट: जाँच रहे हैं..."
    HealthChecking = "गेमिंग हेल्थ जाँच रहे हैं (GPU ड्राइवर, VBS, पेजफ़ाइल)..."
    HwDetecting = "हार्डवेयर पहचान रहे हैं..."
    HwSummaryFmt = "CPU: {0}`nGPU: {1}`nRAM: {2}  |  डिस्क: {3}  |  प्रोफ़ाइल: {4}"
    LeftHudHeader = "सिस्टम माप // PC स्थिति"
    LogHeader = "पूरा लॉग देखें (लॉग)"
    MetricStartup = "  |  स्टार्टअप: "
    ModeMaxFps = "अधिकतम FPS"
    ModeSession = "सिर्फ़ इस सेशन के लिए (रजिस्ट्री नहीं)"
    ModeStreaming = "स्ट्रीमिंग"
    RamDoneFmt = "RAM Panic Boost पूरा: +{0} MB खाली (Standby List + Working Set), टाइमर 0.5ms।"
    ReadyStatusFmt = "तैयार। PC, नेटवर्क और गेम अपने-आप ऑप्टिमाइज़ करने के लिए {0} दबाएँ।"
    RebootBannerText = "HAGS, BCD और CPU प्राथमिकता 26hex चालू करने के लिए रीस्टार्ट की सलाह है।"
    RebootConfirmMsg = "सभी हार्डवेयर और नेटवर्क ऑप्टिमाइज़ेशन लागू करने के लिए अभी Windows रीस्टार्ट करें?"
    RebootConfirmTitle = "Windows रीस्टार्ट"
    RightHudHeader = "हार्डवेयर जाँच और गेमिंग मोड"
    StatusStarting = "शुरू हो रहा है..."
    SubHeader = "CYBER-HUD कर्नेल और ई-स्पोर्ट्स ऑप्टिमाइज़र"
    TabDashboard = "डैशबोर्ड HUD"
    TabInspect = "पारदर्शिता और एंटी-चीट"
    TabKernel = "कर्नेल और ट्वीक"
    TabRam = "RAM खाली करें"
    TrustInit = "SIGAME सुरक्षा कवच: अपने-आप JSON बैकअप + रिस्टोर पॉइंट + एंटी-चीट 100% सुरक्षित"
    UndoConfirmMsg = "बैकअप से PC और गेम की सभी मूल सेटिंग वापस लाएँ?"
    UndoConfirmTitle = "सब पहले जैसा करें"
    UndoDoneMsg = "सभी बदलाव (Hard/BCD ट्वीक सहित) वापस कर दिए गए।"
}
$script:SITweakText['hi'] = @{
    GameMode = @("गेम मोड", "Windows चल रहे गेम को प्राथमिकता और संसाधन देता है।")
    MouseAcceleration = @("माउस एक्सेलरेशन", "माउस एक्सेलरेशन बंद करता है ताकि पॉइंटर निशाने से आगे न जाए।")
    BackgroundApps = @("बैकग्राउंड ऐप", "Microsoft Store ऐप को बैकग्राउंड में चलने से रोकता है।")
    VisualEffects = @("विज़ुअल इफ़ेक्ट", "विज़ुअल इफ़ेक्ट को सबसे अच्छे परफ़ॉर्मेंस पर सेट करता है।")
    DeliveryOptimization = @("डिलीवरी ऑप्टिमाइज़ेशन", "Windows को आपके इंटरनेट से दूसरे PC को अपडेट भेजने से रोकता है।")
    Telemetry = @("टेलीमेट्री", "Microsoft टेलीमेट्री, एरर रिपोर्टिंग सेवाएँ और विज्ञापन ID बंद करता है।")
    ActivityHistory = @("गतिविधि इतिहास", "Windows को आपकी गतिविधि प्रकाशित और अपलोड करने से रोकता है।")
    MultiplaneOverlay = @("Multiplane Overlay", "कुछ ग्राफ़िक्स कार्ड Windows ओवरले के साथ ठीक नहीं चलते। चुनें कि MPO कैसे काम करे।")
    Widgets = @("विजेट", "टास्कबार से विजेट पैनल हटाता है। पहले जैसा करने से वापस आता है।")
    WindowsAI = @("Windows AI / Recall", "AI सेटिंग छुपाता है और Recall फ़ीचर व AI सेवाएँ बंद करता है।")
    UltimatePerformance = @("अल्टीमेट परफ़ॉर्मेंस", "पावर प्लान `"Ultimate Performance`" जोड़कर चालू करता है। लैपटॉप पर छोड़ दिया जाता है।")
    GameDVR = @("Game Bar कैप्चर", "Game Bar की बैकग्राउंड रिकॉर्डिंग बंद करता है ताकि गेम छुपकर रिकॉर्ड न हों।")
    HAGS = @("हार्डवेयर-एक्सेलरेटेड GPU शेड्यूलिंग", "हार्डवेयर-एक्सेलरेटेड GPU शेड्यूलिंग (HAGS)। रीस्टार्ट ज़रूरी।")
    WindowedGameOptimizations = @("विंडो वाले गेम के ऑप्टिमाइज़ेशन", "Windows फ़ुलस्क्रीन ऑप्टिमाइज़ेशन को विंडो मोड वाले गेम पर भी लागू करता है।")
    MemoryIntegrity = @("मेमोरी इंटीग्रिटी", "कोर आइसोलेशन (HVCI)। सिर्फ़ दिखाया जाता है, SIGAME इसे नहीं बदलता।")
    TCPAutoTuning = @("TCP रिसीव विंडो ऑटो-ट्यूनिंग", "TCP रिसीव विंडो को लगभग हर स्थिति में बढ़ने देता है। Windows का डिफ़ॉल्ट `"normal`" है।")
    DNSServer = @("DNS सर्वर", "इस्तेमाल हो रहे नेटवर्क एडॉप्टर का DNS सेट करता है। पहले एडवांस्ड में DNS टेस्ट करें।")
    NetworkThrottling = @("नेटवर्क थ्रॉटलिंग इंडेक्स", "Windows बैकग्राउंड के लिए नेटवर्क का 10% रखता है। यह इस आरक्षण को हटाता है। रीस्टार्ट ज़रूरी।")
    SystemResponsiveness = @("सिस्टम रिस्पॉन्सिवनेस", "Windows बैकग्राउंड के लिए प्रोसेसर का 20% रखता है। यह इसे 10% करता है, गेम को ज़्यादा मिलता है। रीस्टार्ट ज़रूरी।")
    TransparencyEffects = @("पारदर्शिता इफ़ेक्ट", "विंडो की पारदर्शिता बंद करता है, वही विकल्प जो सेटिंग > पर्सनलाइज़ेशन > रंग में है।")
    HibernationOff = @("हाइबरनेशन", "हाइबरनेशन बंद करता है और hiberfil.sys की जगह खाली करता है। लैपटॉप के लिए सलाह नहीं।")
    TaskbarEndTask = @("टास्कबार End Task", "टास्कबार के राइट-क्लिक मेनू में `"End task`" जोड़ता है, ताकि अटका गेम एक क्लिक में बंद हो। सिर्फ़ Windows 11।")
    MmcssGamesTask = @("Games टास्क प्राथमिकता (MMCSS)", "Windows के Games टास्क को High श्रेणी, प्राथमिकता 6 और ऊँची I/O प्राथमिकता देता है। पहले जैसा करने से आपके मान वापस आते हैं। रीस्टार्ट ज़रूरी।")
    LongPaths = @("लंबे फ़ाइल पाथ (260 अक्षरों से ज़्यादा)", "Windows और सपोर्ट करने वाले ऐप को 260 अक्षरों से लंबे पाथ इस्तेमाल करने देता है, ताकि गहरे मॉड और गेम फ़ोल्डर पाथ बहुत लंबा होने से फ़ेल न हों। Undo आपकी पुरानी वैल्यू वापस लाता है।")
    VerboseStatus = @("स्टार्टअप और शटडाउन के विस्तृत संदेश", "स्टार्टअप, शटडाउन, साइन इन और साइन आउट पर Windows दिखाता है कि वह क्या कर रहा है, ताकि आप देखें कौन सा चरण धीमा या अटका है। Undo आपकी पुरानी वैल्यू वापस लाता है।")
    CrashNoAutoReboot = @("क्रैश के बाद ब्लू स्क्रीन पर रुकें", "सिस्टम क्रैश के बाद PC तुरंत रीस्टार्ट होने के बजाय ब्लू स्क्रीन पर रुकता है, ताकि आप वह स्टॉप कोड पढ़ सकें जो गेम क्रैश के पीछे का ड्राइवर बताता है। Undo आपकी पुरानी वैल्यू वापस लाता है।")
    AccessHotkeysOff = @("गेम में Sticky Keys शॉर्टकट बंद", "Sticky Keys (SHIFT पाँच बार), Filter Keys (दायाँ SHIFT आठ सेकंड) और Toggle Keys (NUM LOCK दबाकर रखना) खोलने वाले शॉर्टकट बंद करता है, ताकि गेम कभी डेस्कटॉप पर न फेंका जाए। फ़ीचर खुद वैसे ही रहते हैं। Undo शॉर्टकट वापस लाता है।")
    NtfsLastAccessOff = @("NTFS लास्ट एक्सेस टाइम बंद", "NTFS ड्राइव पर फ़ोल्डर लिस्ट होने पर Windows हर फ़ोल्डर का लास्ट एक्सेस टाइम अपडेट करना बंद कर देता है, ताकि बड़े गेम और मॉड फ़ोल्डर लिस्ट करने पर डिस्क पर कम लिखा जाए। Undo आपकी पुरानी वैल्यू वापस लाता है। रीस्टार्ट ज़रूरी है।")
    PcieAspmOff = @("PCIe लिंक पावर सेविंग बंद", "सक्रिय पावर प्लान में PCI Express Link State Power Management को प्लग-इन और बैटरी दोनों पर Off करता है, ताकि खाली PCIe लिंक (ग्राफ़िक्स कार्ड, NVMe ड्राइव) लो पावर स्टेट में न जाएँ। बिजली ज़्यादा खर्च होती है, खासकर लैपटॉप पर। UNDO पुराने मान वापस लाता है।")
    DiskIdleOff = @("हार्ड डिस्क कभी बंद नहीं होती", "सक्रिय पावर प्लान में 'इसके बाद हार्ड डिस्क बंद करें' को बिजली और बैटरी दोनों पर 0 = कभी नहीं पर सेट करता है, ताकि गेम लोड होते समय हार्ड डिस्क रुककर फिर से न घूमे। बिजली की खपत बढ़ती है, खासकर लैपटॉप पर। UNDO आपके पुराने मान वापस लाता है।")
    CoreParkingOff = @("CPU कोर पार्किंग बंद", "सक्रिय पावर प्लान में न्यूनतम अनपार्क्ड कोर (CPMinCores) को बिजली और बैटरी दोनों पर 100% पर सेट करता है: Microsoft बताता है कि 100% पर कोर पार्किंग एल्गोरिदम बंद हो जाता है, इसलिए सभी लॉजिकल प्रोसेसर सक्रिय रहते हैं। दो तरह के कोर वाले CPU पर दूसरी श्रेणी के लिए भी यही किया जाता है। बिजली की खपत बढ़ती है। UNDO आपके पुराने मान वापस लाता है।")
    MinProcessorState100 = @("बिजली पर न्यूनतम प्रोसेसर स्थिति 100%", "बिजली पर चलते समय सक्रिय पावर प्लान की न्यूनतम प्रोसेसर स्थिति को 100% पर सेट करता है, ताकि खेलते समय CPU अपनी पूरी परफॉर्मेंस स्थिति से नीचे न जाए। दो तरह के कोर वाले CPU पर दूसरी श्रेणी के लिए भी यही किया जाता है। बैटरी के मान वैसे ही रहते हैं। बिजली की खपत और गर्मी बढ़ती है। UNDO आपके पुराने मान वापस लाता है।")
    BoostAggressive = @("बिजली पर प्रोसेसर बूस्ट मोड आक्रामक", "बिजली पर चलते समय सक्रिय पावर प्लान के प्रोसेसर परफॉर्मेंस बूस्ट मोड को आक्रामक पर सेट करता है। Microsoft बताता है कि आक्रामक मोड में CPPC प्रोसेसर पर सिस्टम अधिकतम बूस्ट चुनता है (सक्षम मोड में एक लक्ष्य बूस्ट)। बैटरी के मान वैसे ही रहते हैं। बिजली की खपत और गर्मी बढ़ती है। UNDO आपका पुराना मान वापस लाता है।")
    AhciLinkActive = @("बिजली पर SATA लिंक पावर सेविंग बंद", "बिजली पर चलते समय सक्रिय पावर प्लान के AHCI लिंक पावर मैनेजमेंट - HIPM/DIPM को सक्रिय पर सेट करता है: Microsoft बताता है कि सक्रिय मोड में AHCI (SATA) से जुड़ी डिस्क और SSD के लिए लिंक पावर मैनेजमेंट का उपयोग नहीं होता। बैटरी का मान वैसा ही रहता है। UNDO आपका पुराना मान वापस लाता है।")
    DeviceIdlePerformance = @("बिजली पर डिवाइस निष्क्रिय नीति परफॉर्मेंस", "बिजली पर चलते समय सक्रिय पावर प्लान की डिवाइस निष्क्रिय नीति को परफॉर्मेंस पर सेट करता है: Microsoft बताता है कि परफॉर्मेंस मोड में Windows कर्नेल पावर मैनेजर द्वारा देखे जाने वाले डिवाइस के लिए बचत वाले नहीं, बल्कि परफॉर्मेंस वाले निष्क्रिय टाइमआउट उपयोग होते हैं। बैटरी का मान वैसा ही रहता है। UNDO आपका पुराना मान वापस लाता है।")
    EnergyPreferencePerformance = @("बिजली पर CPU ऊर्जा प्राथमिकता परफॉर्मेंस पर", "बिजली पर चलते समय सक्रिय पावर प्लान का PerfEnergyPreference हर प्रोसेसर क्लास के लिए 0 पर सेट करता है: Microsoft बताता है कि 0 ऊर्जा परफॉर्मेंस प्राथमिकता रजिस्टर को परफॉर्मेंस के पक्ष में सेट करता है। यह CPPC संस्करण 2 और चालू स्वायत्त मोड वाले सिस्टम पर काम करता है। बैटरी का मान वैसा ही रहता है। UNDO आपके पुराने मान वापस लाता है।")
    IncreasePolicyRocket = @("बिजली पर CPU गति सीधे सबसे ऊँची अवस्था पर", "बिजली पर चलते समय सक्रिय पावर प्लान का PerfIncreasePolicy हर प्रोसेसर क्लास के लिए Rocket पर सेट करता है: Microsoft बताता है कि यह मान CPU को ज़्यादा परफॉर्मेंस चाहिए होने पर धीरे-धीरे नहीं, बल्कि सीधे सबसे तेज़ परफॉर्मेंस अवस्था चुनता है। Microsoft के अनुसार यह स्वायत्त परफॉर्मेंस अवस्थाओं वाले सिस्टम पर लागू नहीं होता। बैटरी का मान वैसा ही रहता है। UNDO आपके पुराने मान वापस लाता है।")
    LatencyHintMax = @("बिजली पर क्लिक और टच पर CPU पूरी गति पर", "बिजली पर चलते समय सक्रिय पावर प्लान का PerfLatencyHint हर प्रोसेसर क्लास के लिए 100% पर सेट करता है: Microsoft बताता है कि लेटेंसी संवेदनशीलता संकेत माउस बटन छोड़ने और टच जेस्चर जैसी घटनाओं से बनते हैं, और तब पूरे सिस्टम का परफॉर्मेंस आपके तय स्तर तक बढ़ जाता है। बैटरी का मान वैसा ही रहता है। UNDO आपके पुराने मान वापस लाता है।")
    DutyCyclingOff = @("बिजली पर CPU ड्यूटी साइक्लिंग बंद", "बिजली पर चलते समय सक्रिय पावर प्लान का DutyCycling अक्षम पर सेट करता है: Microsoft बताता है कि अक्षम होने पर प्रोसेसर ड्यूटी साइक्लिंग की अनुमति नहीं होती (जो सिस्टम इसे सपोर्ट करते हैं)। बैटरी का मान वैसा ही रहता है। UNDO आपका पुराना मान वापस लाता है।")
    WakeTimersOff = @("वेक टाइमर बंद (पावर प्लान)", "सक्रिय पावर प्लान की 'वेक टाइमर की अनुमति दें' (RTCWAKE) सेटिंग को बिजली और बैटरी दोनों पर 'अक्षम' करता है, ताकि शेड्यूल किए गए कार्य PC को स्लीप से न जगाएं। Windows के मान: 0 = अक्षम, 1 = सक्षम, 2 = केवल महत्वपूर्ण वेक टाइमर। Microsoft msched.admx में बताता है कि यदि ऑपरेटिंग सिस्टम की वेक नीति स्पष्ट रूप से अक्षम है, तो स्वचालित रखरखाव की वेक नीति का कोई प्रभाव नहीं होता। UNDO पुराने मान वापस लाता है।")
    FastStartupOff = @("फ़ास्ट स्टार्टअप बंद", "HiberbootEnabled को 0 पर सेट करता है, जिसे Microsoft फ़ास्ट स्टार्टअप बंद करने का मान बताता है, इसलिए शट डाउन अब फ़ास्ट स्टार्टअप का उपयोग नहीं करता। UNDO आपका पुराना मान वापस लाता है।")
    PowerThrottlingOff = @("Power Throttling बंद", "Microsoft की नीति Turn off Power Throttling को सक्षम करता है। Microsoft बताता है: यह नीति सक्षम करने पर Power Throttling बंद हो जाता है; अक्षम या कॉन्फ़िगर न करने पर उपयोगकर्ता यह सेटिंग नियंत्रित करते हैं। Microsoft इस नीति को Pro, Enterprise और Education संस्करणों के लिए बताता है। UNDO आपका पुराना मान वापस लाता है।")
    FeedbackNotificationsOff = @("फ़ीडबैक सूचनाएं नहीं", "Microsoft की नीति Do not show feedback notifications को सक्षम करता है। Microsoft बताता है: यह नीति सक्षम करने पर उपयोगकर्ताओं को Feedback Hub ऐप के जरिए फ़ीडबैक सूचनाएं नहीं दिखतीं। UNDO आपका पुराना मान वापस लाता है।")
    TailoredExperiencesOff = @("डायग्नोस्टिक डेटा से अनुकूलित अनुभव नहीं", "आपके उपयोगकर्ता के लिए Microsoft की नीति Do not use diagnostic data for tailored experiences को सक्षम करता है। Microsoft बताता है: यह नीति सक्षम करने पर Windows इस डिवाइस के डायग्नोस्टिक डेटा से लॉक स्क्रीन सामग्री, Windows टिप्स, Microsoft उपभोक्ता सुविधाएं या संबंधित सुविधाएं अनुकूलित नहीं करता; टिप्स और ऑफ़र दिखते रहते हैं पर कम प्रासंगिक हो सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    ThirdPartySuggestionsOff = @("Windows स्पॉटलाइट में तृतीय-पक्ष सुझाव नहीं", "आपके उपयोगकर्ता के लिए Microsoft की नीति Do not suggest third-party content in Windows spotlight को सक्षम करता है। Microsoft बताता है कि यह नीति लॉक स्क्रीन स्पॉटलाइट, Start मेनू में सुझाए गए ऐप और Windows टिप्स जैसी Windows स्पॉटलाइट सुविधाओं में तृतीय-पक्ष प्रकाशकों के ऐप और सामग्री सुझावों को नियंत्रित करती है; Microsoft सुविधाओं, ऐप और सेवाओं के सुझाव दिख सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    SearchLocationOff = @("खोज स्थान का उपयोग नहीं करती", "Microsoft की नीति Allow search and Cortana to use location को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है कि यह नीति तय करती है कि खोज और Cortana स्थान-आधारित परिणाम दे सकते हैं या नहीं, और 0 सबसे प्रतिबंधात्मक मान है: खोज स्थान का उपयोग नहीं करती। UNDO आपका पुराना मान वापस लाता है।")
    RemovableDriveIndexingOff = @("हटाने योग्य ड्राइव की इंडेक्सिंग नहीं", "Microsoft की नीति Do not allow locations on removable drives to be added to libraries को सक्षम करता है। Microsoft बताता है: यह नीति सक्षम करने पर हटाने योग्य ड्राइव के स्थान लाइब्रेरी में नहीं जोड़े जा सकते और इंडेक्स नहीं किए जा सकते। UNDO आपका पुराना मान वापस लाता है।")
    ClipboardHistoryOff = @("क्लिपबोर्ड इतिहास बंद", "Microsoft की नीति Allow Clipboard History को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है कि यह नीति तय करती है कि क्लिपबोर्ड सामग्री का इतिहास मेमोरी में रखा जा सकता है या नहीं, और इसे अक्षम करने पर इतिहास नहीं रखा जाता; बदलाव तुरंत लागू होता है। Win+V में इतिहास नहीं दिखता। UNDO आपका पुराना मान वापस लाता है।")
    CrossDeviceClipboardOff = @("डिवाइसों के बीच क्लिपबोर्ड सिंक नहीं", "Microsoft की नीति Allow Clipboard synchronization across devices को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: यह नीति अक्षम करने पर डिवाइस आपस में क्लिपबोर्ड सामग्री साझा नहीं कर सकते; 0 सबसे प्रतिबंधात्मक मान है और बदलाव तुरंत लागू होता है। UNDO आपका पुराना मान वापस लाता है।")
    CortanaOff = @("Cortana बंद", "Microsoft की नीति Allow Cortana को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: यह सेटिंग अक्षम करने पर Cortana बंद हो जाती है, और डिवाइस पर चीज़ें खोजने के लिए खोज उपलब्ध रहती है। UNDO आपका पुराना मान वापस लाता है।")
    FindMyDeviceOff = @("मेरा डिवाइस ढूंढें बंद", "Microsoft की नीति Turn On/Off Find My Device को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: मेरा डिवाइस ढूंढें चालू होने पर डिवाइस और उसका स्थान क्लाउड में पंजीकृत होते हैं; बंद होने पर पंजीकृत नहीं होते और यह सुविधा काम नहीं करती। UNDO आपका पुराना मान वापस लाता है।")
    BrowserSyncOff = @("ब्राउज़र सेटिंग्स सिंक नहीं", "Microsoft की नीति Do not sync browser settings को Disable Syncing (2) पर सेट करता है। Microsoft बताता है कि ब्राउज़र समूह इस PC से सिंक नहीं होता: इतिहास और पसंदीदा जैसी जानकारी वाला ब्राउज़र समूह सिंक नहीं होता और सेटिंग्स सिंक पेज पर बंद रहता है। UNDO आपका पुराना मान वापस लाता है।")
    OnlineSpeechOff = @("ऑनलाइन वाक् पहचान बंद", "Microsoft की नीति Allow users to enable online speech recognition services को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: यह नीति अक्षम करने पर वाक् सेवाएं बंद हो जाती हैं और उपयोगकर्ता उन्हें सेटिंग्स से चालू नहीं कर सकते; 0 सबसे प्रतिबंधात्मक मान है। UNDO आपका पुराना मान वापस लाता है।")
    AdvertisingIdPolicyOff = @("सभी के लिए विज्ञापन ID बंद (नीति)", "पूरे PC के लिए Microsoft की नीति Turn off the advertising ID को सक्षम (1) करता है। Microsoft बताता है: यह नीति सक्षम करने पर विज्ञापन ID बंद हो जाती है और ऐप इसे ऐप-पार अनुभवों के लिए उपयोग नहीं कर सकते। सामान्य विज्ञापन ID tweak केवल आपके उपयोगकर्ता को बदलता है; यह डिवाइस नीति है। UNDO आपका पुराना मान वापस लाता है।")
    SearchHighlightsOff = @("खोज हाइलाइट्स बंद", "Microsoft की नीति Allow search highlights को बंद (0) पर सेट करता है। Microsoft बताता है: यह सेटिंग अक्षम करने से खोज होम और टास्कबार खोज बॉक्स (Windows 10) या स्टार्ट मेनू खोज बॉक्स (Windows 11) में खोज हाइलाइट्स बंद हो जाते हैं। UNDO आपका पुराना मान वापस लाता है।")
    WebSearchResultsOff = @("Windows खोज में वेब परिणाम नहीं", "Microsoft की नीति Do not search the web or display web results in Search को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: उपयोगकर्ता के खोजने पर वेब पर क्वेरी नहीं होती और वेब परिणाम नहीं दिखते। UNDO आपका पुराना मान वापस लाता है।")
    MapsAutoUpdateOff = @("मानचित्र स्वतः डाउनलोड नहीं", "Microsoft की नीति Turn off Automatic Download and Update of Map Data को जबरन बंद (0) पर सेट करता है। Microsoft बताता है: मानचित्र डेटा का स्वचालित डाउनलोड और अपडेट बंद होता है; सिस्टम > ऑफ़लाइन मानचित्र में जांच सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    WerPolicyOff = @("Windows त्रुटि रिपोर्टिंग बंद (नीति)", "Microsoft की नीति Disable Windows Error Reporting को सक्षम (1) करता है। Microsoft बताता है: सॉफ़्टवेयर के काम करना बंद करने या विफल होने पर रिपोर्ट एकत्र नहीं होतीं और Microsoft को नहीं भेजी जातीं, और नियंत्रण कक्ष के सुरक्षा और रखरखाव में समाधान जानकारी उपलब्ध नहीं होती। UNDO आपका पुराना मान वापस लाता है।")
    WerAdditionalDataOff = @("त्रुटि रिपोर्ट में अतिरिक्त डेटा नहीं", "Microsoft की नीति Do not send additional data को सक्षम (1) करता है। Microsoft बताता है: Windows त्रुटि रिपोर्ट के जवाब में Microsoft के अतिरिक्त डेटा अनुरोध उपयोगकर्ता को बताए बिना स्वतः अस्वीकार हो जाते हैं। UNDO आपका पुराना मान वापस लाता है।")
    TileNotificationsOff = @("लाइव टाइल सूचनाएं बंद", "आपके उपयोगकर्ता के लिए Microsoft की नीति Turn off tile notifications को सक्षम (1) करता है। Microsoft बताता है: ऐप और सिस्टम सुविधाएं स्टार्ट स्क्रीन में अपनी टाइल और टाइल बैज अपडेट नहीं कर सकतीं; रीबूट की जरूरत नहीं। UNDO आपका पुराना मान वापस लाता है।")
    LinguisticDataOff = @("स्याही और टाइपिंग डेटा Microsoft को नहीं", "Microsoft की नीति Improve inking and typing recognition को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: यह नीति Windows पर चलने वाले ऐप और सेवाओं की भाषा पहचान और सुझाव क्षमताओं को बेहतर बनाने के लिए स्याही और टाइपिंग डेटा Microsoft को भेजने को नियंत्रित करती है। UNDO आपका पुराना मान वापस लाता है।")
    GameDvrPolicyOff = @("सभी के लिए गेम रिकॉर्डिंग बंद (नीति)", "पूरे PC के लिए Microsoft की नीति Enables or disables Windows Game Recording and Broadcasting को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: यह सेटिंग अक्षम करने पर Windows गेम रिकॉर्डिंग की अनुमति नहीं होती। सामान्य Game DVR tweak केवल आपके उपयोगकर्ता को बदलता है; यह डिवाइस नीति है। UNDO आपका पुराना मान वापस लाता है।")
    FontProvidersOff = @("ऑनलाइन फ़ॉन्ट डाउनलोड नहीं", "Microsoft की नीति Enable Font Providers को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: fs.microsoft.com पर कोई ट्रैफ़िक नहीं और केवल स्थानीय रूप से इंस्टॉल फ़ॉन्ट उपलब्ध होते हैं। रीबूट के बाद (या FontCache सेवा फिर से शुरू करने के बाद) लागू होता है। UNDO आपका पुराना मान वापस लाता है।")
    PhoneLinkOff = @("फ़ोन-PC लिंक बंद", "Microsoft की नीति Phone-PC linking on this device को लिंक न करें (0) पर सेट करता है। Microsoft बताता है: डिवाइस को फ़ोन से लिंक नहीं किया जा सकता, यह लिंक किए गए फ़ोन की डिवाइस सूची से खुद को हटा देता है और PC पर जारी रखें अनुभवों में भाग नहीं ले सकता। रीबूट के बाद लागू होता है। UNDO आपका पुराना मान वापस लाता है।")
    SpeechModelUpdateOff = @("बैकग्राउंड में वाक् मॉडल डाउनलोड नहीं", "Microsoft की नीति Allow automatic update of Speech Data को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: सक्षम (डिफ़ॉल्ट) होने पर डिवाइस समय-समय पर अपडेटेड वाक् पहचान और वाक् संश्लेषण मॉडल जांचता है और BITS से Microsoft सेवा से डाउनलोड करता है; 0 ये अपडेट रोक देता है। UNDO आपका पुराना मान वापस लाता है।")
    NotificationMirroringOff = @("सूचना मिररिंग बंद", "आपके उपयोगकर्ता के लिए Microsoft की नीति Turn off notification mirroring को सक्षम (1) करता है। Microsoft बताता है: ऐप और सिस्टम की सूचनाएं आपके अन्य डिवाइस पर मिरर नहीं होतीं; रीबूट की जरूरत नहीं। UNDO आपका पुराना मान वापस लाता है।")
    WiFiSenseOff = @("सुझाए गए खुले हॉटस्पॉट से अपने आप कनेक्ट नहीं", "Microsoft की नीति Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: सुझाए गए खुले हॉटस्पॉट से कनेक्ट, संपर्कों द्वारा साझा नेटवर्क से कनेक्ट और सशुल्क सेवाएं सक्षम करना बंद हो जाते हैं और उपयोगकर्ता उन्हें चालू नहीं कर सकते। UNDO आपका पुराना मान वापस लाता है।")
    InkSuggestedAppsOff = @("Windows Ink Workspace में सुझाए गए ऐप नहीं", "Microsoft की नीति Allow suggested apps in Windows Ink Workspace को अनुमति नहीं (0) पर सेट करता है। Microsoft मान 0 अनुमति नहीं और 1 (डिफ़ॉल्ट) अनुमति दर्ज करता है। UNDO आपका पुराना मान वापस लाता है।")
    CortanaAboveLockOff = @("लॉक स्क्रीन पर Cortana आवाज़ नहीं", "Microsoft की नीति Allow Cortana above lock screen को अनुमति नहीं (0) पर सेट करता है। Microsoft बताता है: अक्षम करने पर उपयोगकर्ता को आवाज़ से Cortana इस्तेमाल करने के लिए सिस्टम अनलॉक करना होगा। UNDO आपका पुराना मान वापस लाता है।")
    PeopleBarOff = @("पीपल बार बंद", "आपके उपयोगकर्ता के लिए Microsoft की नीति Remove the People Bar from the taskbar को सक्षम (1) करता है। Microsoft बताता है: टास्कबार से पीपल आइकन हट जाता है, टास्कबार सेटिंग्स का संबंधित टॉगल हट जाता है और उपयोगकर्ता लोगों को टास्कबार पर पिन नहीं कर सकते। UNDO आपका पुराना मान वापस लाता है।")
    DriverUpdatesOff = @("Windows Update से ड्राइवर बाहर (नीति)", "पूरे PC के लिए Microsoft की नीति Do not include drivers with Windows Updates को सक्षम (1) करता है। Microsoft बताता है: सक्षम होने पर Windows की गुणवत्ता अपडेट में ड्राइवर शामिल नहीं होते। Microsoft इसे Pro, Enterprise और Education के लिए बताता है (Home नहीं)। उपयोगी है अगर आप ग्राफ़िक्स ड्राइवर खुद निर्माता से इंस्टॉल करते हैं। UNDO आपका पुराना मान वापस लाता है।")
    RecallSnapshotsOff = @("Recall स्नैपशॉट नहीं (नीति)", "पूरे PC के लिए Microsoft की नीति Turn off saving snapshots for use with Recall को 1 करता है। Microsoft बताता है: 1 होने पर Recall के लिए स्नैपशॉट सेव नहीं होते। Microsoft इसे Pro, Enterprise और Education (Home नहीं) के लिए, KB5055627 वाले Windows 11 24H2 और बाद के लिए बताता है। Windows AI / Recall ट्वीक AI सेटिंग छिपाता है; यह दस्तावेज़ित डिवाइस नीति है। UNDO आपका पुराना मान वापस लाता है।")
    WidgetsPolicyOff = @("पूरे PC के लिए विजेट बंद (नीति)", "पूरे PC के लिए Microsoft की नीति Allow widgets को 0 (अनुमति नहीं) करता है। Microsoft बताता है: यह टास्कबार की सामग्री सहित पूरे विजेट अनुभव पर लागू होती है। Microsoft इसे Pro, Enterprise और Education (Home नहीं) के लिए, Windows 11 पर बताता है। Widgets ट्वीक केवल आपके यूज़र के लिए बटन छिपाता है; यह दस्तावेज़ित डिवाइस नीति है। UNDO आपका पुराना मान वापस लाता है।")
    SearchBoxHistoryOff = @("फ़ाइल एक्सप्लोरर खोज इतिहास नहीं (नीति)", "आपके यूज़र के लिए Microsoft की नीति Turn off display of recent search entries in the File Explorer search box को सक्षम (1) करता है। Microsoft बताता है: फ़ाइल एक्सप्लोरर सर्च बॉक्स में टाइप करते समय सुझाव नहीं दिखाता और सर्च बॉक्स की प्रविष्टियाँ रजिस्ट्री में सेव नहीं करता। Microsoft इसे Pro, Enterprise और Education के लिए बताता है (Home नहीं)। UNDO आपका पुराना मान वापस लाता है।")
    BackgroundAppsPolicyOff = @("Windows ऐप्स बैकग्राउंड में बंद (नीति)", "पूरे PC के लिए Microsoft की नीति Let Windows apps run in the background को Force Deny (2) करता है। Microsoft 2 को सबसे सख़्त मान बताता है और चेतावनी देता है कि Windows ऐप्स में मैसेज, ईमेल और वॉइसमेल की सूचनाएँ रुक सकती हैं। Microsoft इसे Pro, Enterprise और Education के लिए बताता है (Home नहीं)। बैकग्राउंड ऐप्स ट्वीक केवल आपके यूज़र की सेटिंग बदलता है; यह दस्तावेज़ित डिवाइस नीति है। UNDO आपका पुराना मान वापस लाता है।")
    CloudSearchOff = @("Windows खोज में क्लाउड स्रोत नहीं (नीति)", "पूरे PC के लिए Microsoft की नीति Allow Cloud Search को 0 (अनुमति नहीं) करता है। Microsoft बताता है: यह नीति तय करती है कि खोज OneDrive और SharePoint जैसे क्लाउड स्रोतों में खोज सकती है या नहीं। Microsoft इसे Pro, Enterprise और Education के लिए बताता है (Home नहीं)। UNDO आपका पुराना मान वापस लाता है।")
    IndexerBatteryPause = @("बैटरी पर इंडेक्सिंग रुकी (नीति)", "पूरे PC के लिए Microsoft की समूह नीति Prevent indexing when running on battery power to conserve energy को सक्षम (1) करता है। Microsoft Search.admx में बताता है: सक्षम होने पर कंप्यूटर बैटरी पर चलते समय इंडेक्सर रुक जाता है; डिफ़ॉल्ट अक्षम है। लैपटॉप के लिए। UNDO आपका पुराना मान वापस लाता है।")
    NoAutoRebootLoggedOn = @("साइन-इन रहते अपडेट से स्वतः रीस्टार्ट नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति NoAutoRebootWithLoggedOnUsers को सक्षम (1) करता है। Microsoft WindowsUpdate.admx में बताता है: सक्षम होने पर, जब तक कोई उपयोगकर्ता साइन-इन है, स्वचालित अपडेट निर्धारित इंस्टॉलेशन के दौरान कंप्यूटर को अपने-आप रीस्टार्ट नहीं करता, बल्कि उपयोगकर्ता को रीस्टार्ट करने के लिए सूचित करता है। Microsoft के अनुसार यह तभी लागू होती है जब स्वचालित अपडेट इंस्टॉलेशन शेड्यूल करने पर सेट हो (Configure Automatic Updates); वरना इसका कोई असर नहीं। UNDO आपका पुराना मान वापस लाता है।")
    AccountNotifStartOff = @("Start में अकाउंट सूचनाएँ बंद (नीति)", "आपके यूज़र के लिए Microsoft की नीति Turn off account notifications in Start (DisableAccountNotifications) को 1 करता है। Microsoft बताता है: सक्षम होने पर Windows, Microsoft अकाउंट और लोकल यूज़र्स के लिए, Start में यूज़र टाइल पर अकाउंट से जुड़ी सूचनाएँ नहीं भेजता। Microsoft इसे Windows 11 24H2 और बाद के Pro, Enterprise और Education के लिए बताता है (Home नहीं)। UNDO आपका पुराना मान वापस लाता है।")
    SettingsOnlineTipsOff = @("सेटिंग्स में ऑनलाइन टिप्स बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति Allow Online Tips (AllowOnlineTips) को अक्षम (0) करता है। Microsoft ControlPanel.admx में बताता है: अक्षम होने पर सेटिंग्स ऐप टिप्स और सहायता सामग्री लाने के लिए Microsoft की सामग्री सेवाओं से संपर्क नहीं करता। UNDO आपका पुराना मान वापस लाता है।")
    NewsFeedsPolicyOff = @("टास्कबार पर समाचार और रुचियाँ बंद (Windows 10 नीति)", "पूरे PC के लिए Microsoft की समूह नीति EnableFeeds (टास्कबार पर समाचार और रुचियाँ) को अक्षम (0) करता है। Microsoft Feeds.admx में बताता है: यह नीति तय करती है कि डिवाइस पर समाचार और रुचियाँ अनुमत हैं या नहीं। यह Windows 10 टास्कबार फ़ीड है; Windows 11 के लिए विजेट्स नीति ट्वीक है। UNDO आपका पुराना मान वापस लाता है।")
    LockScreenToastsOff = @("लॉक स्क्रीन पर टोस्ट सूचनाएँ बंद (नीति)", "आपके यूज़र के लिए Microsoft की समूह नीति NoToastApplicationNotificationOnLockScreen को सक्षम (1) करता है। Microsoft WPN.admx में बताता है: सक्षम होने पर ऐप्स लॉक स्क्रीन पर टोस्ट सूचनाएँ नहीं दिखा सकते, और कंप्यूटर या सेवाओं को रीस्टार्ट करने की ज़रूरत नहीं है। UNDO आपका पुराना मान वापस लाता है।")
    CloudNotificationsOff = @("सूचनाओं के लिए नेटवर्क उपयोग बंद (WNS, नीति)", "पूरे PC के लिए Microsoft की समूह नीति NoCloudApplicationNotification को सक्षम (1) करता है। Microsoft WPN.admx में बताता है: यह Windows और Windows Push Notification Services (WNS) के बीच कनेक्शन बंद करती है; ऐप्स और सिस्टम फ़ीचर WNS या नोटिफ़िकेशन पोलिंग API से नेटवर्क सूचनाएँ नहीं पाते, और ऐप्स टाइल अपडेट के लिए अपनी सेवाओं को पोल नहीं कर सकते। PC पर चल रहे ऐप्स की लोकल API कॉल से बनी सूचनाएँ चलती रहती हैं। रीस्टार्ट की ज़रूरत नहीं। चेतावनी: Store ऐप्स की पुश सूचनाएँ रुक जाती हैं। UNDO आपका पुराना मान वापस लाता है।")
    AppTelemetryOff = @("एप्लिकेशन टेलीमेट्री बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'एप्लिकेशन टेलीमेट्री बंद करें' (AITEnable = 0) सेट करता है। Microsoft AppCompat.admx में बताता है: एप्लिकेशन टेलीमेट्री एक तंत्र है जो ऐप्स द्वारा Windows के खास सिस्टम घटकों के अनाम उपयोग को ट्रैक करता है, और यह नीति उस उपयोग डेटा का संग्रह रोकती है। यह बाद में खोले गए ऐप्स पर लागू होती है; सभी ऐप्स के लिए रोकने हेतु Microsoft PC रीस्टार्ट करने को कहता है। UNDO आपका पुराना मान वापस लाता है।")
    StepsRecorderOff = @("स्टेप्स रिकॉर्डर बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'स्टेप्स रिकॉर्डर बंद करें' (DisableUAR = 1) सेट करता है। Microsoft AppCompat.admx में बताता है: स्टेप्स रिकॉर्डर यूज़र के किए गए कदमों का रिकॉर्ड रखता है, जिसमें कीबोर्ड और माउस इनपुट, यूज़र इंटरफ़ेस डेटा और स्क्रीनशॉट शामिल हैं; यह डेटा Windows त्रुटि रिपोर्टिंग जैसे फ़ीडबैक सिस्टम इस्तेमाल कर सकते हैं। नीति सक्षम होने पर स्टेप्स रिकॉर्डर अक्षम हो जाता है। UNDO आपका पुराना मान वापस लाता है।")
    CeipOff = @("ग्राहक अनुभव सुधार कार्यक्रम बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'Windows ग्राहक अनुभव सुधार कार्यक्रम बंद करें' (CEIPEnable = 0) सेट करता है। Microsoft ICM.admx में बताता है: यह कार्यक्रम हार्डवेयर कॉन्फ़िगरेशन और सॉफ़्टवेयर व सेवाओं के उपयोग की जानकारी इकट्ठा करता है ताकि रुझान और उपयोग पैटर्न पहचाने जा सकें; नीति सक्षम होने पर सभी यूज़र इससे बाहर हो जाते हैं। AppCompat.admx भी बताता है कि कार्यक्रम बंद होने पर एप्लिकेशन टेलीमेट्री भी बंद रहती है। UNDO आपका पुराना मान वापस लाता है।")
    AutoPlayOffAllDrives = @("सभी ड्राइव पर ऑटोप्ले बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'ऑटोप्ले बंद करें' को 'सभी ड्राइव' (NoDriveTypeAutoRun = 255) पर सेट करता है। Microsoft AutoPlay.admx में बताता है: मीडिया डालते ही ऑटोप्ले ड्राइव पढ़ना शुरू कर देता है, इसलिए प्रोग्राम की सेटअप फ़ाइलें और संगीत या ऑडियो मीडिया तुरंत शुरू हो जाते हैं; यह नीति रिमूवेबल और CD-ROM ड्राइव पर या सभी ड्राइव पर ऑटोप्ले बंद करती है, यह ट्वीक 'सभी ड्राइव' इस्तेमाल करता है। जहाँ ऑटोप्ले डिफ़ॉल्ट रूप से बंद है वहाँ यह उसे चालू नहीं कर सकती। UNDO आपका पुराना मान वापस लाता है।")
    AutorunCommandsOff = @("AutoRun कमांड कभी न चलाएँ (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'AutoRun का डिफ़ॉल्ट व्यवहार सेट करें' को 'कोई autorun कमांड न चलाएँ' (NoAutorun = 1) पर सेट करता है। Microsoft AutoPlay.admx में बताता है: AutoRun कमांड आमतौर पर autorun.inf फ़ाइलों में होते हैं और सेटअप प्रोग्राम या दूसरी रूटीन शुरू करते हैं; यूज़र की जानकारी के बिना कोड चलना सुरक्षा समस्या है, और Windows Vista से डिफ़ॉल्ट रूप से यूज़र से पूछा जाता है। इस विकल्प से autorun कमांड पूरी तरह बंद हो जाते हैं। UNDO आपका पुराना मान वापस लाता है।")
    HandwritingSharingOff = @("हस्तलेखन नमूने कभी साझा नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'हस्तलेखन वैयक्तिकरण डेटा साझाकरण बंद करें' (PreventHandwritingDataSharing = 1) सेट करता है। Microsoft ShapeCollector.admx में बताता है: हस्तलेखन पहचान वैयक्तिकरण टूल से Tablet PC यूज़र हस्तलेखन नमूने देकर पहचान को अपनी लिखावट के अनुसार ढाल सकते हैं; टूल चाहें तो ये नमूने Microsoft के साथ साझा कर सकता है और सुरक्षित कनेक्शन से Microsoft को रिपोर्ट भेजता है; नीति सक्षम होने पर यूज़र नमूने Microsoft के साथ साझा करना नहीं चुन सकते। UNDO आपका पुराना मान वापस लाता है।")
    HandwritingErrorReportsOff = @("हस्तलेखन त्रुटि रिपोर्ट बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'हस्तलेखन पहचान त्रुटि रिपोर्टिंग बंद करें' (PreventHandwritingErrorReports = 1) सेट करता है। Microsoft InkWatson.admx में बताता है: इस टूल से यूज़र Tablet PC इनपुट पैनल में मिली त्रुटियों की रिपोर्ट कर सकते हैं; टूल त्रुटि रिपोर्ट बनाकर सुरक्षित कनेक्शन से Microsoft को भेजता है; नीति सक्षम होने पर यूज़र न टूल शुरू कर सकते हैं न Microsoft को त्रुटि रिपोर्ट भेज सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    WebWizardDownloadOff = @("वेब विज़ार्ड प्रदाता डाउनलोड नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'वेब प्रकाशन और ऑनलाइन ऑर्डरिंग विज़ार्ड के लिए इंटरनेट डाउनलोड बंद करें' (NoWebServices = 1) सेट करता है। Microsoft ICM.admx में बताता है: इन विज़ार्ड से यूज़र ऑनलाइन स्टोरेज और फ़ोटो प्रिंटिंग जैसी सेवा कंपनियाँ चुन सकते हैं; डिफ़ॉल्ट रूप से Windows एक Windows वेबसाइट से डाउनलोड किए प्रदाता और रजिस्ट्री वाले प्रदाता दिखाता है; नीति सक्षम होने पर Windows प्रदाता डाउनलोड नहीं करता और केवल लोकल रजिस्ट्री में कैश किए प्रदाता दिखाता है। UNDO आपका पुराना मान वापस लाता है।")
    WebWizardTasksOff = @("'प्रिंट ऑर्डर करें' और 'वेब पर प्रकाशित करें' कार्य बंद (नीति)", "पूरे PC के लिए Microsoft की दो समूह नीतियाँ सेट करता है: 'चित्रों का प्रिंट ऑर्डर करें कार्य बंद करें' (NoOnlinePrintsWizard = 1) और 'फ़ाइलों और फ़ोल्डरों का वेब पर प्रकाशित करें कार्य बंद करें' (NoPublishingWizard = 1)। Microsoft ICM.admx में बताता है: ऑनलाइन प्रिंट ऑर्डरिंग विज़ार्ड और वेब प्रकाशन विज़ार्ड प्रदाताओं की सूची डाउनलोड करते हैं ताकि यूज़र प्रिंट ऑर्डर कर सकें या सामग्री वेब पर प्रकाशित कर सकें; नीतियाँ सक्षम होने पर ये कार्य Windows फ़ोल्डरों से हटा दिए जाते हैं। UNDO आपके पुराने मान वापस लाता है।")
    LockScreenCameraOff = @("लॉक स्क्रीन पर कैमरा नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'लॉक स्क्रीन कैमरा सक्षम करना रोकें' (NoLockScreenCamera = 1) सेट करता है। Microsoft ControlPanelDisplay.admx में बताता है: डिफ़ॉल्ट रूप से यूज़र लॉक स्क्रीन पर उपलब्ध कैमरा खोलना सक्षम कर सकते हैं; नीति सक्षम होने पर PC सेटिंग्स में लॉक स्क्रीन कैमरा का टॉगल अक्षम हो जाता है और लॉक स्क्रीन पर कैमरा नहीं खोला जा सकता। UNDO आपका पुराना मान वापस लाता है।")
    LockScreenSlideshowOff = @("लॉक स्क्रीन पर स्लाइड शो नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'लॉक स्क्रीन स्लाइड शो सक्षम करना रोकें' (NoLockScreenSlideshow = 1) सेट करता है। Microsoft ControlPanelDisplay.admx में बताता है: डिफ़ॉल्ट रूप से यूज़र कंप्यूटर लॉक होने के बाद चलने वाला स्लाइड शो सक्षम कर सकते हैं; नीति सक्षम होने पर यूज़र PC सेटिंग्स में स्लाइड शो की सेटिंग नहीं बदल सकते और कोई स्लाइड शो शुरू नहीं होता। UNDO आपका पुराना मान वापस लाता है।")
    StoreOpenWithOff = @("'इसके साथ खोलें' में Store खोज नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'Store तक पहुँच बंद करें' (NoUseStoreOpenWith = 1) सेट करता है। Microsoft ICM.admx में बताता है: जब यूज़र ऐसा फ़ाइल प्रकार या प्रोटोकॉल खोलता है जो कंप्यूटर के किसी ऐप से जुड़ा नहीं है, तो वह लोकल ऐप चुन सकता है या Store सेवा से ऐप ढूँढ सकता है; नीति सक्षम होने पर 'इसके साथ खोलें' डायलॉग से 'Store में ऐप खोजें' आइटम हटा दिया जाता है। UNDO आपका पुराना मान वापस लाता है।")
    HttpPrintingOff = @("HTTP पर प्रिंटिंग नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'HTTP पर प्रिंटिंग बंद करें' (DisableHTTPPrinting = 1) सेट करता है। Microsoft ICM.admx में बताता है: HTTP पर प्रिंटिंग से क्लाइंट इंट्रानेट और इंटरनेट के प्रिंटरों पर प्रिंट कर सकता है; यह नीति केवल क्लाइंट पक्ष पर लागू होती है, और सक्षम होने पर क्लाइंट HTTP पर इंटरनेट प्रिंटरों पर प्रिंट नहीं कर सकता। UNDO आपका पुराना मान वापस लाता है।")
    WebPnPDownloadOff = @("HTTP पर प्रिंट ड्राइवर डाउनलोड नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'HTTP पर प्रिंट ड्राइवर डाउनलोड बंद करें' (DisableWebPnPDownload = 1) सेट करता है। Microsoft ICM.admx में बताता है: यह नीति तय करती है कि क्लाइंट HTTP पर प्रिंट ड्राइवर पैकेज डाउनलोड कर सकता है या नहीं; यह केवल उन ड्राइवरों का डाउनलोड रोकती है जो अभी लोकल रूप से इंस्टॉल नहीं हैं और HTTP पर प्रिंटिंग नहीं रोकती; सक्षम होने पर प्रिंट ड्राइवर HTTP पर डाउनलोड नहीं किए जा सकते। UNDO आपका पुराना मान वापस लाता है।")
    EventViewerLinksOff = @("इवेंट व्यूअर में Events.asp लिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'इवेंट व्यूअर Events.asp लिंक बंद करें' (MicrosoftEventVwrDisableLinks = 1) सेट करता है। Microsoft ICM.admx में बताता है: इवेंट व्यूअर आम तौर पर HTTP(S) URL को हाइपरलिंक बनाता है और Microsoft घटकों के इवेंट में 'अधिक जानकारी' लिंक जोड़ता है, जो इवेंट की जानकारी Microsoft को भेजता है; इस नीति से इवेंट विवरण के हाइपरलिंक सक्रिय नहीं होते और 'अधिक जानकारी' टेक्स्ट नहीं दिखता। UNDO आपका पुराना मान वापस लाता है।")
    StartRecentlyAddedOff = @("स्टार्ट में 'हाल ही में जोड़े गए' सूची नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'स्टार्ट मेनू से हाल ही में जोड़े गए की सूची निकालें' (HideRecentlyAddedApps = 1) सेट करता है। Microsoft StartMenu.admx में बताता है: इस नीति से स्टार्ट मेनू हाल ही में इंस्टॉल किए गए ऐप्स की 'हाल ही में जोड़े गए' सूची नहीं दिखाता, और सेटिंग्स में संबंधित विकल्प भी अक्षम हो जाता है। UNDO आपका पुराना मान वापस लाता है।")
    StartMostUsedOff = @("स्टार्ट में 'सबसे अधिक उपयोग किए गए' सूची नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'स्टार्ट मेनू में सबसे अधिक उपयोग की गई सूची दिखाएँ या छिपाएँ' को 'छिपाएँ' (ShowOrHideMostUsedApps = 2) पर सेट करता है। Microsoft StartMenu.admx में बताता है: 'छिपाएँ' उपयोगकर्ता की सेटिंग्स से अलग स्टार्ट की 'सबसे अधिक उपयोग किए गए' सूची को ज़बरदस्ती छिपाता है, और उपयोगकर्ता सेटिंग्स ऐप से उसे फिर से नहीं दिखा सकता। UNDO आपका पुराना मान वापस लाता है।")
    NewAppAlertOff = @("नया ऐप इंस्टॉल होने की सूचना नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'नया एप्लिकेशन इंस्टॉल हुआ सूचना न दिखाएँ' (NoNewAppAlert = 1) सेट करता है। Microsoft WindowsExplorer.admx में बताता है: यह नीति फ़ाइल प्रकारों (जैसे *.txt) या प्रोटोकॉल (जैसे http:) के लिए नए ऐप एसोसिएशन की सूचना हटाती है; सक्षम होने पर, अगर नया इंस्टॉल किया गया ऐप खोले गए फ़ाइल प्रकार या प्रोटोकॉल को संभाल सकता है, तब भी कोई सूचना नहीं दिखती। UNDO आपका पुराना मान वापस लाता है।")
    RecentDocsHistoryOff = @("हाल के दस्तावेज़ों का इतिहास नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'हाल ही में खोले गए दस्तावेज़ों का इतिहास न रखें' (NoRecentDocsHistory = 1) सेट करता है। Microsoft StartMenu.admx में बताता है: Windows और Windows प्रोग्राम खोले गए दस्तावेज़ों के शॉर्टकट नहीं बनाते, मौजूदा शॉर्टकट रखते हैं पर दिखाते नहीं, 'हाल के आइटम' मेनू खाली हो जाता है, Windows प्रोग्राम 'फ़ाइल' मेनू के नीचे शॉर्टकट नहीं दिखाते, और स्टार्ट व टास्कबार की जंप लिस्ट हाल में या अक्सर उपयोग की गई फ़ाइलें, फ़ोल्डर या साइटें नहीं दिखातीं। UNDO आपका पुराना मान वापस लाता है।")
    CrossDeviceOff = @("डिवाइसों के बीच अनुभव नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'इस डिवाइस पर अनुभव जारी रखें' को 'अक्षम' (EnableCdp = 0) पर सेट करता है। Microsoft GroupPolicy.admx में बताता है: नीति अक्षम होने पर Windows डिवाइस को दूसरे डिवाइस खोज नहीं सकते और यह डिवाइसों के बीच के अनुभवों में भाग नहीं ले सकता; इस नीति के बदलाव रीस्टार्ट के बाद लागू होते हैं। UNDO आपका पुराना मान वापस लाता है।")
    LogonClearBackground = @("साफ़ साइन-इन पृष्ठभूमि (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'साफ़ लॉगऑन पृष्ठभूमि दिखाएँ' (DisableAcrylicBackgroundOnLogon = 1) सेट करता है। Microsoft Logon.admx में बताता है: यह नीति साइन-इन पृष्ठभूमि छवि पर फ्रॉस्टेड ग्लास (ऐक्रेलिक) धुंधला प्रभाव बंद करती है, और छवि बिना धुंधलेपन के दिखती है। UNDO आपका पुराना मान वापस लाता है।")
    InventoryCollectorOff = @("इन्वेंटरी कलेक्टर नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'इन्वेंटरी कलेक्टर बंद करें' (DisableInventory = 1) सेट करता है। Microsoft AppCompat.admx में बताता है: इन्वेंटरी कलेक्टर सिस्टम के ऐप, फ़ाइलें, डिवाइस और ड्राइवर दर्ज करता है और संगतता समस्याओं के निदान के लिए जानकारी Microsoft को भेजता है; नीति सक्षम होने पर यह बंद हो जाता है, डेटा नहीं भेजा जाता और प्रोग्राम संगतता सहायक द्वारा इंस्टॉलेशन डेटा का संग्रह भी बंद हो जाता है। ग्राहक अनुभव सुधार कार्यक्रम पहले से बंद हो तो इस नीति का कोई असर नहीं होता। UNDO आपका पुराना मान वापस लाता है।")
    ProgramCompatAssistantOff = @("प्रोग्राम संगतता सहायक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'प्रोग्राम संगतता सहायक बंद करें' (DisablePCA = 1) सेट करता है। Microsoft AppCompat.admx में बताता है: PCA आपके चलाए गए ऐप पर नज़र रखता है और संभावित संगतता समस्या मिलने पर सुझाए गए समाधान दिखाता है; नीति सक्षम होने पर PCA बंद हो जाता है और ज्ञात संगतता समस्याओं के समाधान अब नहीं मिलते। Microsoft के अनुसार यह उन व्यवस्थापकों के लिए उपयोगी हो सकता है जिन्हें बेहतर प्रदर्शन चाहिए और जो अपने ऐप की संगतता समस्याएँ पहले से जानते हैं। UNDO आपका पुराना मान वापस लाता है।")
    SettingSyncOff = @("सेटिंग सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'सिंक न करें' को 'सक्षम' (DisableSettingSync = 2) पर सेट करता है, और 'उपयोगकर्ताओं को सिंक चालू करने दें' विकल्प बंद रहता है (DisableSettingSyncUserOverride = 1)। Microsoft SettingSync.admx में बताता है: इससे इस PC से और इस PC पर सिंक रुक जाता है, 'अपनी सेटिंग सिंक करें' बंद और अक्षम हो जाता है, और PC पर कोई सेटिंग समूह सिंक नहीं होता। UNDO आपके पुराने मान वापस लाता है।")
    OneSettingsOff = @("OneSettings डाउनलोड नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'OneSettings डाउनलोड अक्षम करें' (DisableOneSettingsDownloads = 1) सेट करता है। Microsoft DataCollection.admx में बताता है: नीति सक्षम होने पर Windows OneSettings सेवा से जुड़ने की कोशिश नहीं करता; अक्षम या कॉन्फ़िगर न होने पर Windows कॉन्फ़िगरेशन सेटिंग डाउनलोड करने के लिए समय-समय पर OneSettings सेवा से जुड़ता है। UNDO आपका पुराना मान वापस लाता है।")
    WerLoggingOff = @("Windows त्रुटि रिपोर्टिंग की इवेंट लॉग प्रविष्टियाँ नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'लॉगिंग अक्षम करें' (LoggingDisabled = 1) सेट करता है। Microsoft ErrorReporting.admx में बताता है: नीति सक्षम होने पर Windows त्रुटि रिपोर्टिंग की घटनाएँ सिस्टम इवेंट लॉग में दर्ज नहीं होतीं; अक्षम या कॉन्फ़िगर न होने पर Windows त्रुटि रिपोर्टिंग की घटनाएँ और त्रुटियाँ अन्य Windows प्रोग्रामों की तरह सिस्टम इवेंट लॉग में दर्ज होती हैं। नोट: WER क्रैश प्रविष्टियाँ फिर इवेंट व्यूअर में नहीं दिखतीं। UNDO आपका पुराना मान वापस लाता है।")
    PcLocationOff = @("स्थान बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'स्थान बंद करें' (DisableLocation = 1) सेट करता है। Microsoft Sensors.admx में बताता है: नीति सक्षम होने पर स्थान सुविधा बंद हो जाती है और इस कंप्यूटर के सभी प्रोग्राम इसकी स्थान जानकारी का उपयोग नहीं कर सकते; अक्षम या कॉन्फ़िगर न होने पर किसी प्रोग्राम को नहीं रोका जाता। नोट: आपका स्थान उपयोग करने वाले ऐप (मैप, स्थान के अनुसार मौसम, मेरा डिवाइस ढूंढें) अब इसे नहीं पाते। UNDO आपका पुराना मान वापस लाता है।")
    HelpFeedbackOff = @("सहायता फ़ीडबैक कार्यक्रम नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की दो समूह नीतियाँ सेट करता है: 'सहायता अनुभव सुधार कार्यक्रम बंद करें' (NoImplicitFeedback = 1) और 'सहायता रेटिंग बंद करें' (NoExplicitFeedback = 1)। Microsoft HelpAndSupport.admx में बताता है: सहायता अनुभव सुधार कार्यक्रम यह जानकारी इकट्ठा करता है कि ग्राहक Windows सहायता का उपयोग कैसे करते हैं ताकि Microsoft उसे बेहतर बना सके, और नीति सक्षम होने पर उपयोगकर्ता इसमें भाग नहीं ले सकते; रेटिंग बंद होने पर सहायता सामग्री में रेटिंग नियंत्रण नहीं जोड़े जाते। UNDO आपके पुराने मान वापस लाता है।")
    BalloonAdsOff = @("फ़ीचर विज्ञापन बैलून नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'फ़ीचर विज्ञापन बैलून सूचनाएँ बंद करें' (NoBalloonFeatureAdvertisements = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: नीति सक्षम होने पर फ़ीचर विज्ञापन के रूप में चिह्नित कुछ सूचना बैलून नहीं दिखाए जाते; अक्षम या कॉन्फ़िगर न होने पर फ़ीचर विज्ञापन बैलून दिखाए जाते हैं। UNDO आपका पुराना मान वापस लाता है।")
    NewHardwareBalloonsOff = @("'नया हार्डवेयर मिला' बैलून नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'डिवाइस इंस्टॉलेशन के दौरान नया हार्डवेयर मिला बैलून बंद करें' (DisableBalloonTips = 1) सेट करता है। Microsoft DeviceSetup.admx में बताता है: नीति सक्षम होने पर डिवाइस इंस्टॉल होते समय ये बैलून नहीं दिखते; अक्षम या कॉन्फ़िगर न होने पर ये इंस्टॉलेशन के दौरान दिखते हैं, जब तक डिवाइस का ड्राइवर इन्हें दबा न दे। डिवाइस पहले की तरह इंस्टॉल होते हैं। UNDO आपका पुराना मान वापस लाता है।")
    TelemetryNoticeOff = @("टेलीमेट्री बदलाव सूचनाएँ नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'टेलीमेट्री ऑप्ट-इन बदलाव सूचनाएँ कॉन्फ़िगर करें' को 'टेलीमेट्री बदलाव सूचनाएँ अक्षम करें' (DisableTelemetryOptInChangeNotification = 1) पर सेट करता है। Microsoft DataCollection.admx में बताता है: यह नीति तय करती है कि डिवाइस पहली बार लॉगऑन पर या सेटिंग्स में बदलाव होने पर टेलीमेट्री स्तर की सूचनाएँ दिखाए या नहीं; अक्षम करने पर ये सूचनाएँ दिखना बंद हो जाती हैं; सक्षम या कॉन्फ़िगर न होने पर ये पहली बार लॉगऑन पर और सेटिंग्स बदलने पर दिखती हैं। केवल सूचनाएँ बदलती हैं, टेलीमेट्री स्तर नहीं। UNDO आपका पुराना मान वापस लाता है।")
    AppDiagnosticInfoOff = @("ऐप्स दूसरे ऐप्स की डायग्नोस्टिक जानकारी नहीं पढ़ते (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'Windows ऐप्स को दूसरे ऐप्स की डायग्नोस्टिक जानकारी तक पहुँचने दें' को 'ज़बरदस्ती मना करें' (LetAppsGetDiagnosticInfo = 2) पर सेट करता है। Microsoft AppPrivacy.admx में बताता है: यह नीति तय करती है कि Windows ऐप्स दूसरे Windows ऐप्स की डायग्नोस्टिक जानकारी, उपयोगकर्ता नाम सहित, ले सकते हैं या नहीं; ज़बरदस्ती मना करने पर वे इसे नहीं ले सकते और उपयोगकर्ता इसे सेटिंग्स > गोपनीयता में नहीं बदल सकता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग्स > गोपनीयता में तय करता है। पहले से खुले ऐप्स ऐप या PC को फिर से शुरू करने के बाद बदलाव लेते हैं। UNDO आपका पुराना मान वापस लाता है।")
    AppNotificationAccessOff = @("ऐप्स आपकी सूचनाओं तक नहीं पहुँचते (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'Windows ऐप्स को सूचनाओं तक पहुँचने दें' को 'ज़बरदस्ती मना करें' (LetAppsAccessNotifications = 2) पर सेट करता है। Microsoft AppPrivacy.admx में बताता है: यह नीति तय करती है कि Windows ऐप्स सूचनाओं तक पहुँच सकते हैं या नहीं; ज़बरदस्ती मना करने पर वे नहीं पहुँच सकते और उपयोगकर्ता इसे सेटिंग्स > गोपनीयता में नहीं बदल सकता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग्स > गोपनीयता में तय करता है। पहले से खुले ऐप्स ऐप या PC को फिर से शुरू करने के बाद बदलाव लेते हैं। आपकी सूचनाएँ पढ़ने वाले ऐप्स यह पहुँच खो देते हैं। UNDO आपका पुराना मान वापस लाता है।")
    CopilotPolicyOff = @("Windows Copilot नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'Windows Copilot बंद करें' (TurnOffWindowsCopilot = 1) सेट करता है। Microsoft WindowsCopilot.admx में बताता है: नीति सक्षम होने पर उपयोगकर्ता Copilot का उपयोग नहीं कर सकते और Copilot आइकन टास्कबार पर नहीं दिखता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता Copilot उपलब्ध होने पर उसका उपयोग कर सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    AppUnpairedDevicesOff = @("ऐप्स बिना पेयर किए डिवाइस से बात नहीं करते (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'Windows ऐप्स को बिना पेयर किए डिवाइस से संवाद करने दें' को 'ज़बरदस्ती मना करें' (LetAppsSyncWithDevices = 2) पर सेट करता है। Microsoft AppPrivacy.admx में बताता है: यह नीति तय करती है कि Windows ऐप्स बिना पेयर किए वायरलेस डिवाइस से संवाद कर सकते हैं या नहीं; ज़बरदस्ती मना करने पर वे नहीं कर सकते और उपयोगकर्ता इसे नहीं बदल सकता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग्स > गोपनीयता में तय करता है। पहले से खुले ऐप्स ऐप या PC को फिर से शुरू करने के बाद बदलाव लेते हैं। UNDO आपका पुराना मान वापस लाता है।")
    MtpAutoplayOff = @("फ़ोन और कैमरे के लिए ऑटोप्ले नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'गैर-वॉल्यूम डिवाइस के लिए ऑटोप्ले की अनुमति न दें' (NoAutoplayfornonVolume = 1) सेट करता है। Microsoft AutoPlay.admx में बताता है: नीति सक्षम होने पर कैमरे या फ़ोन जैसे MTP डिवाइस के लिए ऑटोप्ले की अनुमति नहीं होती; अक्षम या कॉन्फ़िगर न होने पर गैर-वॉल्यूम डिवाइस के लिए ऑटोप्ले सक्षम रहता है। UNDO आपका पुराना मान वापस लाता है।")
    StorePinOff = @("टास्कबार पर Store पिन नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'Store ऐप को टास्कबार पर पिन करने की अनुमति न दें' (NoPinningStoreToTaskbar = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: नीति सक्षम होने पर उपयोगकर्ता Store ऐप को टास्कबार पर पिन नहीं कर सकते, और अगर वह पहले से पिन है तो अगले लॉगिन पर टास्कबार से हटा दिया जाता है; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता उसे पिन कर सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    AllBalloonsOff = @("बैलून सूचनाएँ नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'सभी बैलून सूचनाएँ बंद करें' (TaskbarNoNotification = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: नीति सक्षम होने पर उपयोगकर्ता को कोई सूचना बैलून नहीं दिखता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता को सूचना बैलून दिखते हैं। UNDO आपका पुराना मान वापस लाता है।")
    SpiAnimationsOff = @("विंडो और नियंत्रण एनिमेशन नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'सामान्य नियंत्रण और विंडो एनिमेशन बंद करें' (TurnOffSPIAnimations = 1) सेट करता है। Microsoft Explorer.admx में बताता है: यह नीति कंप्यूटर के उपयोगकर्ताओं को सीधे उपलब्ध सेटिंग्स जैसी है, और एनिमेशन बंद करने से कुछ दृष्टि अक्षमताओं वाले उपयोगकर्ताओं के लिए उपयोगिता बढ़ सकती है तथा कुछ स्थितियों में प्रदर्शन और बैटरी जीवन बेहतर हो सकता है। UNDO आपका पुराना मान वापस लाता है।")
    BgMotionAppsOff = @("बैकग्राउंड ऐप आपकी गतिविधियाँ नहीं पढ़ते (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'बैकग्राउंड में चलते समय Windows ऐप्स को उपयोगकर्ता की गतिविधियों तक पहुँचने दें' को 'जबरन अस्वीकार' (LetAppsAccessBackgroundSpatialPerception = 2) पर सेट करता है। Microsoft AppPrivacy.admx में बताता है: यह नीति तय करती है कि Windows ऐप्स बैकग्राउंड में चलते समय उपयोगकर्ता के सिर और हाथों की गतिविधि, मोशन कंट्रोलर और अन्य ट्रैक करने योग्य वस्तुओं तक पहुँच सकते हैं या नहीं। UNDO आपका पुराना मान वापस लाता है।")
    MeteredSyncOff = @("मीटर्ड कनेक्शन पर सेटिंग्स सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'मीटर्ड कनेक्शन पर सिंक न करें' (DisableSyncOnPaidNetwork = 1) सेट करता है। Microsoft SettingSync.admx में बताता है: यह मीटर्ड इंटरनेट कनेक्शन पर इस PC से और इस PC पर सिंक को रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'मीटर्ड कनेक्शन पर अपनी सेटिंग्स सिंक करें' को बंद और अक्षम कर देती है। UNDO आपका पुराना मान वापस लाता है।")
    PasswordSyncOff = @("पासवर्ड सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'पासवर्ड सिंक न करें' को सक्षम (DisableCredentialsSettingSync = 2) करता है, और 'उपयोगकर्ताओं को पासवर्ड सिंक चालू करने दें' विकल्प को अचयनित (DisableCredentialsSettingSyncUserOverride = 1) रखता है। Microsoft SettingSync.admx में बताता है: यह 'पासवर्ड' समूह को इस PC से और इस PC पर सिंक होने से रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'पासवर्ड' समूह को बंद और अक्षम कर देती है। UNDO आपके पुराने मान वापस लाता है।")
    WinSettingsSyncOff = @("अन्य Windows सेटिंग्स सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'अन्य Windows सेटिंग्स सिंक न करें' को सक्षम (DisableWindowsSettingSync = 2) करता है, और 'उपयोगकर्ताओं को अन्य Windows सेटिंग्स सिंक चालू करने दें' विकल्प को अचयनित (DisableWindowsSettingSyncUserOverride = 1) रखता है। Microsoft SettingSync.admx में बताता है: यह 'अन्य Windows सेटिंग्स' समूह को इस PC से और इस PC पर सिंक होने से रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'अन्य Windows सेटिंग्स' को बंद और अक्षम कर देती है। UNDO आपके पुराने मान वापस लाता है।")
    AppSettingsSyncOff = @("ऐप सेटिंग्स सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'ऐप सेटिंग्स सिंक न करें' को सक्षम (DisableApplicationSettingSync = 2) करता है, और 'उपयोगकर्ताओं को ऐप सेटिंग्स सिंक चालू करने दें' विकल्प को अचयनित (DisableApplicationSettingSyncUserOverride = 1) रखता है। Microsoft SettingSync.admx में बताता है: यह 'ऐप सेटिंग्स' समूह को इस PC से और इस PC पर सिंक होने से रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'ऐप सेटिंग्स' को बंद और अक्षम कर देती है। UNDO आपके पुराने मान वापस लाता है।")
    ThemeSyncOff = @("डेस्कटॉप वैयक्तिकरण सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'डेस्कटॉप वैयक्तिकरण सिंक न करें' को सक्षम (DisableDesktopThemeSettingSync = 2) करता है, और 'उपयोगकर्ताओं को डेस्कटॉप वैयक्तिकरण सिंक चालू करने दें' विकल्प को अचयनित (DisableDesktopThemeSettingSyncUserOverride = 1) रखता है। Microsoft SettingSync.admx में बताता है: यह 'डेस्कटॉप वैयक्तिकरण' समूह को इस PC से और इस PC पर सिंक होने से रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'डेस्कटॉप वैयक्तिकरण' को बंद और अक्षम कर देती है। UNDO आपके पुराने मान वापस लाता है।")
    PersonalizeSyncOff = @("वैयक्तिकरण सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'वैयक्तिकरण सिंक न करें' को सक्षम (DisablePersonalizationSettingSync = 2) करता है, और 'उपयोगकर्ताओं को वैयक्तिकरण सिंक चालू करने दें' विकल्प को अचयनित (DisablePersonalizationSettingSyncUserOverride = 1) रखता है। Microsoft SettingSync.admx में बताता है: यह 'वैयक्तिकरण' समूह को इस PC से और इस PC पर सिंक होने से रोकती है, और PC सेटिंग्स के 'अपनी सेटिंग्स सिंक करें' पेज पर 'वैयक्तिकरण' को बंद और अक्षम कर देती है। UNDO आपके पुराने मान वापस लाता है।")
    RestartNotifOff = @("अपडेट के लिए स्वचालित पुनरारंभ सूचनाएँ नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'अपडेट इंस्टॉलेशन के लिए स्वचालित पुनरारंभ सूचनाएँ बंद करें' (SetAutoRestartNotificationDisable = 1) सेट करता है। Microsoft WindowsUpdate.admx में बताता है: यह नीति नियंत्रित करती है कि उपयोगकर्ताओं को अपडेट इंस्टॉलेशन के लिए स्वचालित पुनरारंभ सूचनाएँ (रिमाइंडर और चेतावनी सूचनाओं सहित) मिलें या नहीं, और इसे सक्षम करने से सभी स्वचालित पुनरारंभ सूचनाएँ अक्षम हो जाती हैं। UNDO आपका पुराना मान वापस लाता है।")
    AppUsageTrackOff = @("ऐप उपयोग ट्रैकिंग नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'ऐप उपयोग की ट्रैकिंग बंद करें' (DisableMFUTracking = 1) सेट करता है। Microsoft EdgeUI.admx में बताता है: यह नीति Windows को सबसे अधिक उपयोग और खोजे जाने वाले ऐप्स को ट्रैक करते रहने से रोकती है; इसे सक्षम करने पर ऐप्स खोज परिणामों, खोज और साझा करें पैनों और पिकर की ऐप ड्रॉप-डाउन सूची में वर्णानुक्रम में क्रमबद्ध होते हैं। अक्षम या कॉन्फ़िगर न होने पर Windows सबसे अधिक उपयोग किए जाने वाले ऐप्स को ट्रैक करता है और वे सबसे ऊपर दिखते हैं। UNDO आपका पुराना मान वापस लाता है।")
    NotifCenterOff = @("टास्कबार में एक्शन सेंटर और सूचनाएँ नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'सूचनाएँ और एक्शन सेंटर हटाएँ' (DisableNotificationCenter = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: यह नीति टास्कबार के सूचना क्षेत्र से एक्शन सेंटर और सूचनाएँ हटाती है; इसे सक्षम करने पर सूचना क्षेत्र में एक्शन सेंटर और सूचनाएँ नहीं दिखतीं, उपयोगकर्ता सूचनाएँ दिखने पर पढ़ सकता है पर छूटी हुई सूचनाएँ नहीं देख सकता। अक्षम या कॉन्फ़िगर न होने पर सूचनाएँ और सुरक्षा व रखरखाव टास्कबार पर दिखते हैं। इस नीति के प्रभावी होने के लिए पुनरारंभ आवश्यक है। UNDO आपका पुराना मान वापस लाता है।")
    DiagViewerOff = @("डायग्नोस्टिक डेटा व्यूअर नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'डायग्नोस्टिक डेटा व्यूअर अक्षम करें' (DisableDiagnosticDataViewer = 1) सेट करता है। Microsoft DataCollection.admx में बताता है: यह नीति नियंत्रित करती है कि उपयोगकर्ता 'डायग्नोस्टिक और फ़ीडबैक' सेटिंग्स पेज से डायग्नोस्टिक डेटा व्यूअर को सक्षम और प्रारंभ कर सकते हैं या नहीं; इसे सक्षम करने पर सेटिंग्स पेज में डायग्नोस्टिक डेटा व्यूअर सक्षम नहीं होता और व्यूअर को डिवाइस से Microsoft द्वारा एकत्रित डायग्नोस्टिक डेटा दिखाने से रोका जाता है। अक्षम या कॉन्फ़िगर न होने पर सेटिंग्स पेज में डायग्नोस्टिक डेटा व्यूअर सक्षम होता है। UNDO आपका पुराना मान वापस लाता है।")
    DwmAnimOff = @("विंडो एनिमेशन नहीं (DWM नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'विंडो एनिमेशन की अनुमति न दें' (DisallowAnimations = 1) सेट करता है। Microsoft DWM.admx में बताता है: यह नीति विंडो एनिमेशन के स्वरूप को नियंत्रित करती है, जैसे विंडो को पुनर्स्थापित, छोटा और बड़ा करते समय दिखने वाले एनिमेशन; इसे सक्षम करने पर विंडो एनिमेशन बंद हो जाते हैं। अक्षम या कॉन्फ़िगर न होने पर विंडो एनिमेशन चालू रहते हैं। इस नीति का परिवर्तन लागू करने के लिए लॉग ऑफ़ आवश्यक है। UNDO आपका पुराना मान वापस लाता है।")
    LockAppNotifOff = @("लॉक स्क्रीन पर ऐप सूचनाएँ नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'लॉक स्क्रीन पर ऐप सूचनाएँ बंद करें' (DisableLockScreenAppNotifications = 1) सेट करता है। Microsoft Logon.admx में बताता है: यह नीति लॉक स्क्रीन पर ऐप सूचनाओं को दिखने से रोकने देती है; इसे सक्षम करने पर लॉक स्क्रीन पर कोई ऐप सूचना नहीं दिखती। अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता चुन सकते हैं कि कौन से ऐप लॉक स्क्रीन पर सूचनाएँ दिखाएँ। UNDO आपका पुराना मान वापस लाता है।")
    CloudContentOff = @("क्लाउड-अनुकूलित सामग्री नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'क्लाउड-अनुकूलित सामग्री बंद करें' (DisableCloudOptimizedContent = 1) सेट करता है। Microsoft CloudContent.admx में बताता है: यह नीति सभी Windows अनुभवों में क्लाउड-अनुकूलित सामग्री बंद करने देती है; इसे सक्षम करने पर क्लाउड-अनुकूलित सामग्री क्लाइंट घटक का उपयोग करने वाले Windows अनुभव इसके बजाय डिफ़ॉल्ट फ़ॉलबैक सामग्री दिखाएँगे। अक्षम या कॉन्फ़िगर न होने पर Windows अनुभव क्लाउड-अनुकूलित सामग्री का उपयोग कर सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    AcctStateContentOff = @("क्लाउड उपभोक्ता खाता स्थिति सामग्री नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'क्लाउड उपभोक्ता खाता स्थिति सामग्री बंद करें' (DisableConsumerAccountStateContent = 1) सेट करता है। Microsoft CloudContent.admx में बताता है: यह नीति सभी Windows अनुभवों में क्लाउड उपभोक्ता खाता स्थिति सामग्री बंद करने देती है; इसे सक्षम करने पर इस सामग्री के क्लाइंट घटक का उपयोग करने वाले Windows अनुभव डिफ़ॉल्ट फ़ॉलबैक सामग्री दिखाएँगे। अक्षम या कॉन्फ़िगर न होने पर Windows अनुभव क्लाउड उपभोक्ता खाता स्थिति सामग्री का उपयोग कर सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    FirstLogonAnimOff = @("पहले साइन-इन का एनिमेशन नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'पहले साइन-इन का एनिमेशन दिखाएँ' को अक्षम (EnableFirstLogonAnimation = 0) करता है। Microsoft Logon.admx में बताता है: यह नीति नियंत्रित करती है कि प्रारंभिक सेटअप पूरा करने वाला पहला उपयोगकर्ता और बाद में जोड़े गए उपयोगकर्ता कंप्यूटर में पहली बार साइन इन करते समय पहले साइन-इन का एनिमेशन देखें या नहीं, और Microsoft खाता उपयोगकर्ताओं को पहले साइन-इन के दौरान सेवाओं के लिए ऑप्ट-इन संकेत दिया जाए या नहीं। इसे अक्षम करने पर उपयोगकर्ता एनिमेशन नहीं देखेंगे और Microsoft खाता उपयोगकर्ता सेवाओं के लिए ऑप्ट-इन संकेत नहीं देखेंगे। UNDO आपका पुराना मान वापस लाता है।")
    MsgCloudSyncOff = @("संदेशों का क्लाउड सिंक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'संदेश सेवा क्लाउड सिंक की अनुमति दें' को अक्षम (AllowMessageSync = 0) करता है। Microsoft Messaging.admx में बताता है: यह नीति सेलुलर टेक्स्ट संदेशों का Microsoft क्लाउड सेवाओं में बैकअप लेने और उन्हें पुनर्स्थापित करने देती है। UNDO आपका पुराना मान वापस लाता है।")
    PrivacyOobeOff = @("साइन-इन पर गोपनीयता सेटिंग्स स्क्रीन नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'उपयोगकर्ता लॉगऑन पर गोपनीयता सेटिंग्स अनुभव लॉन्च न करें' (DisablePrivacyExperience = 1) सेट करता है। Microsoft OOBE.admx में बताता है: किसी नए उपयोगकर्ता खाते में पहली बार साइन इन करने पर, या कुछ स्थितियों में अपग्रेड के बाद, उपयोगकर्ता को खाते के लिए गोपनीयता सेटिंग्स चुनने को कहने वाली एक या कई स्क्रीन दिख सकती हैं; यह नीति सक्षम होने पर नए बनाए गए उपयोगकर्ता खातों या अपग्रेड के बाद गोपनीयता सेटिंग्स चुनने को कहे जाने वाले खातों के लिए गोपनीयता अनुभव लॉन्च नहीं होता। UNDO आपका पुराना मान वापस लाता है।")
    StandbyNetBattOff = @("बैटरी पर स्टैंडबाय में नेटवर्क की गारंटी नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'कनेक्टेड स्टैंडबाय के दौरान नेटवर्क कनेक्टिविटी की अनुमति दें (बैटरी पर)' को अक्षम (DCSettingIndex = 0) करता है। Microsoft Power.admx में बताता है: यह नीति आधुनिक स्टैंडबाय वाले सिस्टम पर स्टैंडबाय में नेटवर्क कनेक्टिविटी की स्थिति नियंत्रित करती है; इसे अक्षम करने पर स्टैंडबाय में नेटवर्क कनेक्टिविटी की गारंटी नहीं रहती; यह प्रतिबंध अभी केवल WLAN नेटवर्क पर लागू होता है और बदल सकता है। UNDO आपका पुराना मान वापस लाता है।")
    StandbyNetACOff = @("प्लग इन होने पर स्टैंडबाय में नेटवर्क की गारंटी नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'कनेक्टेड स्टैंडबाय के दौरान नेटवर्क कनेक्टिविटी की अनुमति दें (प्लग इन)' को अक्षम (ACSettingIndex = 0) करता है। Microsoft Power.admx में बताता है: यह नीति आधुनिक स्टैंडबाय वाले सिस्टम पर स्टैंडबाय में नेटवर्क कनेक्टिविटी की स्थिति नियंत्रित करती है; इसे अक्षम करने पर स्टैंडबाय में नेटवर्क कनेक्टिविटी की गारंटी नहीं रहती; यह प्रतिबंध अभी केवल WLAN नेटवर्क पर लागू होता है और बदल सकता है। UNDO आपका पुराना मान वापस लाता है।")
    MapsSettingsTrafficOff = @("ऑफ़लाइन मानचित्र सेटिंग पेज पर अनचाहा नेटवर्क ट्रैफ़िक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'ऑफ़लाइन मानचित्र सेटिंग पेज पर अनचाहा नेटवर्क ट्रैफ़िक बंद करें' (AllowUntriggeredNetworkTrafficOnSettingsPage = 0) सेट करता है। Microsoft WinMaps.admx में बताता है: यह नीति सेटिंग आपको सेटिंग > सिस्टम > ऑफ़लाइन मानचित्र में ऑफ़लाइन मानचित्र पेज पर अनचाहे नेटवर्क ट्रैफ़िक को चालू या बंद करने देती है। UNDO आपका पुराना मान वापस लाता है।")
    SigninAccountDetailsOff = @("साइन-इन स्क्रीन पर खाता विवरण नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'उपयोगकर्ता को साइन-इन पर खाता विवरण दिखाने से रोकें' (BlockUserFromShowingAccountDetailsOnSignin = 1) सेट करता है। Microsoft Logon.admx में बताता है: यह नीति उपयोगकर्ता को साइन-इन स्क्रीन पर खाता विवरण (ईमेल पता या उपयोगकर्ता नाम) दिखाने से रोकती है; इसे सक्षम करने पर उपयोगकर्ता साइन-इन स्क्रीन पर खाता विवरण दिखाना नहीं चुन सकता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता इन्हें दिखाना चुन सकता है। UNDO आपका पुराना मान वापस लाता है।")
    ExplorerMenuBarOn = @("फ़ाइल एक्सप्लोरर में मेनू बार हमेशा दिखाएँ (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'फ़ाइल एक्सप्लोरर में मेनू बार प्रदर्शित करें' (AlwaysShowClassicMenu = 1) सेट करता है। Microsoft Explorer.admx में बताता है: यह नीति फ़ाइल एक्सप्लोरर को हमेशा मेनू बार दिखाने के लिए कॉन्फ़िगर करती है; डिफ़ॉल्ट रूप से फ़ाइल एक्सप्लोरर में मेनू बार नहीं दिखता; इसे सक्षम करने पर फ़ाइल एक्सप्लोरर में मेनू बार दिखता है; अक्षम या कॉन्फ़िगर न होने पर मेनू बार नहीं दिखता; मेनू बार न दिखने पर उपयोगकर्ता ALT कुंजी दबाकर इसे खोल सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    FastUserSwitchHide = @("उपयोगकर्ता बदलें के प्रवेश बिंदु छिपाएँ (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'तेज़ उपयोगकर्ता स्विचिंग के प्रवेश बिंदु छिपाएँ' (HideFastUserSwitching = 1) सेट करता है। Microsoft Logon.admx में बताता है: यह नीति सेटिंग आपको लॉगऑन UI, प्रारंभ मेनू और कार्य प्रबंधक में 'उपयोगकर्ता बदलें' इंटरफ़ेस छिपाने देती है; इसे सक्षम करने पर यह नीति लागू कंप्यूटर पर लॉगऑन करने की कोशिश कर रहे या लॉग ऑन उपयोगकर्ता से 'उपयोगकर्ता बदलें' इंटरफ़ेस छिपा रहता है; अक्षम या कॉन्फ़िगर न होने पर यह इंटरफ़ेस तीनों जगह उपलब्ध रहता है। UNDO आपका पुराना मान वापस लाता है।")
    BalloonNotificationsOn = @("टोस्ट की जगह क्लासिक बैलून सूचनाएँ (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'बैलून सूचनाओं को टोस्ट के रूप में दिखाना अक्षम करें' (EnableLegacyBalloonNotifications = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: यह नीति बैलून को टोस्ट सूचनाओं में बदलने वाली सुविधा बंद करती है; इसे सक्षम करने पर सिस्टम और ऐप सूचनाएँ टोस्ट सूचनाओं के बजाय बैलून के रूप में दिखती हैं; अगर बैलून सूचनाएँ इस्तेमाल करने वाले किसी ऐप या सिस्टम घटक को टोस्ट सूचनाओं के साथ संगतता समस्याएँ हैं तो इसे सक्षम करें; अक्षम या कॉन्फ़िगर न होने पर सभी सूचनाएँ टोस्ट सूचनाओं के रूप में दिखती हैं। नीति लागू होने के लिए पुनरारंभ आवश्यक है। UNDO आपका पुराना मान वापस लाता है।")
    TrayIconPromotionOff = @("नए सूचना आइकनों का स्वचालित प्रचार नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'टास्कबार पर सूचना आइकनों का स्वचालित प्रचार बंद करें' (NoSystraySystemPromotion = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: यह नीति सेटिंग टास्कबार पर सूचना आइकनों के स्वचालित प्रचार को बंद करने देती है; इसे सक्षम करने पर नए जोड़े गए सूचना आइकन अस्थायी रूप से टास्कबार पर प्रचारित नहीं होते; उपयोगकर्ता अब भी सूचना नियंत्रण पैनल में आइकनों को दिखाने या छिपाने का विकल्प सेट कर सकते हैं; अक्षम या कॉन्फ़िगर न होने पर नए जोड़े गए सूचना आइकन अस्थायी रूप से टास्कबार पर प्रचारित होते हैं। UNDO आपका पुराना मान वापस लाता है।")
    AeroShakeOff = @("Aero Shake से विंडो छोटी करना बंद (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'Aero Shake विंडो छोटी करने वाला माउस जेस्चर बंद करें' (NoWindowMinimizingShortcuts = 1) सेट करता है। Microsoft Desktop.admx में बताता है: यह नीति सक्रिय विंडो को माउस से आगे-पीछे हिलाने पर विंडो को छोटा या पुनर्स्थापित होने से रोकती है; इसे सक्षम करने पर सक्रिय विंडो को माउस से आगे-पीछे हिलाने पर ऐप विंडो छोटी या पुनर्स्थापित नहीं होतीं; अक्षम या कॉन्फ़िगर न होने पर यह विंडो छोटी करने और पुनर्स्थापित करने वाला जेस्चर लागू रहता है। UNDO आपका पुराना मान वापस लाता है।")
    ControlPanelIconView = @("हमेशा सभी नियंत्रण कक्ष आइटम खोलें (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'नियंत्रण कक्ष खोलते समय हमेशा सभी नियंत्रण कक्ष आइटम खोलें' (ForceClassicControlPanel = 1) सेट करता है। Microsoft ControlPanel.admx में बताता है: यह नीति नियंत्रण कक्ष के डिफ़ॉल्ट दृश्य (श्रेणी या आइकन) को नियंत्रित करती है; इसे सक्षम करने पर नियंत्रण कक्ष आइकन दृश्य में खुलता है; अक्षम करने पर श्रेणी दृश्य में खुलता है; कॉन्फ़िगर न होने पर यह पिछले नियंत्रण कक्ष सत्र में उपयोग किए गए दृश्य में खुलता है। नोट: आइकन का आकार इस पर निर्भर करता है कि उपयोगकर्ता ने पिछले सत्र में उसे सेट किया था या नहीं। UNDO आपका पुराना मान वापस लाता है।")
    AutocorrectOff = @("गलत वर्तनी वाले शब्दों का स्वतः सुधार बंद करें (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'गलत वर्तनी वाले शब्दों का स्वतः सुधार बंद करें' (TurnOffAutocorrectMisspelledWords = 1) सेट करता है। Microsoft Globalization.admx में बताता है: यह नीति गलत वर्तनी वाले शब्दों के स्वतः सुधार का विकल्प बंद करती है, जो नियंत्रित करता है कि टाइप किए गए पाठ की त्रुटियाँ अपने आप ठीक हों या नहीं; इसे सक्षम करने पर विकल्प स्वतः सुधार न करने पर लॉक हो जाता है; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग को स्वतंत्र रूप से बदल सकता है। यह उपयोगकर्ता या किसी ऐप को सेटिंग प्रोग्राम द्वारा बदलने से नहीं रोकती, और इसकी उपलब्धता और कार्य समर्थित भाषाओं के सक्षम होने पर निर्भर करते हैं। UNDO आपका पुराना मान वापस लाता है।")
    TextPredictionsOff = @("टाइप करते समय पाठ पूर्वानुमान दिखाना बंद करें (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'टाइप करते समय पाठ पूर्वानुमान दिखाना बंद करें' (TurnOffOfferTextPredictions = 1) सेट करता है। Microsoft Globalization.admx में बताता है: यह नीति टाइप करते समय पाठ पूर्वानुमान दिखाने का विकल्प बंद करती है, जो नियंत्रित करता है कि ऑन-स्क्रीन कीबोर्ड पर उपयोगकर्ता को पाठ पूर्वानुमान सुझाव दिखें या नहीं; इसे सक्षम करने पर विकल्प पाठ पूर्वानुमान न दिखाने पर लॉक हो जाता है; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग को स्वतंत्र रूप से बदल सकता है। यह उपयोगकर्ता या किसी ऐप को सेटिंग प्रोग्राम द्वारा बदलने से नहीं रोकती, और इसकी उपलब्धता और कार्य समर्थित भाषाओं के सक्षम होने पर निर्भर करते हैं। UNDO आपका पुराना मान वापस लाता है।")
    HighlightMisspelledOff = @("गलत वर्तनी वाले शब्दों को हाइलाइट करना बंद करें (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'गलत वर्तनी वाले शब्दों को हाइलाइट करना बंद करें' (TurnOffHighlightMisspelledWords = 1) सेट करता है। Microsoft Globalization.admx में बताता है: यह नीति गलत वर्तनी वाले शब्दों को हाइलाइट करने का विकल्प बंद करती है, जो नियंत्रित करता है कि टाइप किए गए पाठ की वर्तनी त्रुटियाँ हाइलाइट हों या नहीं; इसे सक्षम करने पर विकल्प हाइलाइट न करने पर लॉक हो जाता है; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग को स्वतंत्र रूप से बदल सकता है। यह उपयोगकर्ता या किसी ऐप को सेटिंग प्रोग्राम द्वारा बदलने से नहीं रोकती, और इसकी उपलब्धता और कार्य समर्थित भाषाओं के सक्षम होने पर निर्भर करते हैं। UNDO आपका पुराना मान वापस लाता है।")
    InsertSpaceAfterPredictionOff = @("पाठ पूर्वानुमान चुनने के बाद स्पेस न डालें (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'पाठ पूर्वानुमान चुनने के बाद स्पेस डालना बंद करें' (TurnOffInsertSpace = 1) सेट करता है। Microsoft Globalization.admx में बताता है: यह नीति उस विकल्प को बंद करती है जो नियंत्रित करता है कि ऑन-स्क्रीन कीबोर्ड पर उपयोगकर्ता द्वारा पाठ पूर्वानुमान चुनने के बाद स्पेस डाला जाए या नहीं; इसे सक्षम करने पर विकल्प चयन के बाद स्पेस न डालने पर लॉक हो जाता है; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता सेटिंग को स्वतंत्र रूप से बदल सकता है। यह उपयोगकर्ता या किसी ऐप को सेटिंग प्रोग्राम द्वारा बदलने से नहीं रोकती, और इसकी उपलब्धता और कार्य समर्थित भाषाओं के सक्षम होने पर निर्भर करते हैं। UNDO आपका पुराना मान वापस लाता है।")
    ContentViewSnippetsOff = @("सामग्री दृश्य में स्निपेट नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'सामग्री दृश्य मोड में स्निपेट का प्रदर्शन बंद करें' (HideContentViewModeSnippets = 1) सेट करता है। Microsoft WindowsExplorer.admx में बताता है: यह नीति सामग्री दृश्य मोड में स्निपेट का प्रदर्शन बंद करने देती है; इसे सक्षम करने पर फ़ाइल एक्सप्लोरर सामग्री दृश्य मोड में स्निपेट नहीं दिखाता; अक्षम या कॉन्फ़िगर न होने पर फ़ाइल एक्सप्लोरर डिफ़ॉल्ट रूप से सामग्री दृश्य मोड में स्निपेट दिखाता है। UNDO आपका पुराना मान वापस लाता है।")
    RemoteJumpListItemsOff = @("जंप सूचियों में दूरस्थ आइटम नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'दूरस्थ स्थानों से जंप सूचियों में आइटम प्रदर्शित या ट्रैक न करें' (NoRemoteDestinations = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: इसे सक्षम करने पर प्रारंभ मेनू और टास्कबार केवल उन फ़ाइलों को ट्रैक करते हैं जिन्हें उपयोगकर्ता इस कंप्यूटर पर स्थानीय रूप से खोलता है; उपयोगकर्ता द्वारा नेटवर्क पर दूरस्थ कंप्यूटरों से खोली गई फ़ाइलें जंप सूचियों में न ट्रैक होती हैं न दिखाई जाती हैं। Microsoft के अनुसार इसका उपयोग नेटवर्क ट्रैफ़िक कम करने के लिए करें, विशेष रूप से धीमे नेटवर्क कनेक्शन पर। यह Windows को उन दूरस्थ फ़ाइलों को दिखाने से नहीं रोकता जिन्हें उपयोगकर्ता ने स्पष्ट रूप से जंप सूचियों में पिन किया है। UNDO आपका पुराना मान वापस लाता है।")
    RemoteIndexQueriesOff = @("इंडेक्स पर दूरस्थ क्वेरी नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'क्लाइंट को इंडेक्स पर दूरस्थ रूप से क्वेरी करने से रोकें' (PreventRemoteQueries = 1) सेट करता है। Microsoft Search.admx में बताता है: सक्षम होने पर क्लाइंट इस कंप्यूटर के इंडेक्स पर दूरस्थ रूप से क्वेरी नहीं कर सकते, इसलिए इस कंप्यूटर पर संग्रहीत नेटवर्क शेयर ब्राउज़ करते समय वे इंडेक्स का उपयोग करके खोज नहीं कर पाएँगे। अक्षम होने पर क्लाइंट के खोज अनुरोध इस कंप्यूटर के इंडेक्स का उपयोग करते हैं; डिफ़ॉल्ट अक्षम है। UNDO आपका पुराना मान वापस लाता है।")
    LocalSecurityQuestionsOff = @("स्थानीय खातों के लिए सुरक्षा प्रश्न नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'स्थानीय खातों के लिए सुरक्षा प्रश्नों के उपयोग को रोकें' (NoLocalPasswordResetQuestions = 1) सेट करता है। Microsoft CredUI.admx में बताता है: यदि आप यह नीति सेटिंग चालू करते हैं, तो स्थानीय उपयोगकर्ता अपने पासवर्ड रीसेट करने के लिए सुरक्षा प्रश्न सेट अप और उपयोग नहीं कर पाएँगे। UNDO आपका पुराना मान वापस लाता है।")
    DefenderScanLowCpu = @("निर्धारित स्कैन कम CPU प्राथमिकता पर (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'निर्धारित स्कैन के लिए कम CPU प्राथमिकता कॉन्फ़िगर करें' (LowCpuPriority = 1) सेट करता है। Microsoft WindowsDefender.admx में बताता है: यह नीति निर्धारित स्कैन के लिए कम CPU प्राथमिकता को सक्षम या अक्षम करने देती है; इसे सक्षम करने पर निर्धारित स्कैन के दौरान कम CPU प्राथमिकता उपयोग होती है, और अक्षम या कॉन्फ़िगर न होने पर निर्धारित स्कैन की CPU प्राथमिकता नहीं बदलती। UNDO आपका पुराना मान वापस लाता है।")
    RestartAutoSignOnOff = @("पुनरारंभ के बाद स्वचालित साइन-इन और लॉक नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'पुनरारंभ के बाद अंतिम इंटरैक्टिव उपयोगकर्ता को स्वचालित रूप से साइन इन और लॉक करें' को अक्षम (DisableAutomaticRestartSignOn = 1) करता है। Microsoft WinLogon.admx में बताता है: यह नीति नियंत्रित करती है कि सिस्टम पुनरारंभ होने या शटडाउन और कोल्ड बूट के बाद डिवाइस अंतिम इंटरैक्टिव उपयोगकर्ता को स्वचालित रूप से साइन इन और लॉक करे या नहीं; कॉन्फ़िगर न होने पर यह डिफ़ॉल्ट रूप से सक्षम होती है; अक्षम करने पर डिवाइस स्वचालित साइन इन कॉन्फ़िगर नहीं करता और सिस्टम पुनरारंभ के बाद उपयोगकर्ता के लॉक स्क्रीन ऐप्स पुनरारंभ नहीं होते। UNDO आपका पुराना मान वापस लाता है।")
    DefenderEnhancedNotifyOff = @("Microsoft Defender एंटीवायरस की उन्नत सूचनाएँ नहीं (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'उन्नत सूचनाएँ बंद करें' (DisableEnhancedNotifications = 1) सेट करता है। Microsoft WindowsDefender.admx में बताता है: यह नीति तय करती है कि Microsoft Defender एंटीवायरस की उन्नत सूचनाएँ क्लाइंट पर दिखें या नहीं; अक्षम या कॉन्फ़िगर न होने पर वे दिखती हैं; सक्षम करने पर वे नहीं दिखतीं। UNDO आपका पुराना मान वापस लाता है।")
    DefenderRestorePointOn = @("सफ़ाई से पहले Defender का दैनिक पुनर्स्थापना बिंदु (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'सिस्टम पुनर्स्थापना बिंदु बनाएँ' को सक्षम (DisableRestorePoint = 0) करता है। Microsoft WindowsDefender.admx में बताता है: यह नीति सफ़ाई से पहले हर दिन कंप्यूटर पर सिस्टम पुनर्स्थापना बिंदु बनाने देती है; सक्षम करने पर सिस्टम पुनर्स्थापना बिंदु बनाया जाता है; अक्षम या कॉन्फ़िगर न होने पर नहीं बनाया जाता। UNDO आपका पुराना मान वापस लाता है।")
    StartRunAsOtherUserOn = @("Start में 'किसी अन्य उपयोगकर्ता के रूप में चलाएँ' दिखाएँ (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'Start में किसी अन्य उपयोगकर्ता के रूप में चलाएँ कमांड दिखाएँ' (ShowRunAsDifferentUserInStart = 1) सेट करता है। Microsoft StartMenu.admx में बताता है: यह नीति Start ऐप बार पर 'किसी अन्य उपयोगकर्ता के रूप में चलाएँ' कमांड को दिखाती या छिपाती है; इसे सक्षम करने पर उपयोगकर्ता इस सुविधा का समर्थन करने वाले ऐप्स के लिए Start से यह कमांड उपयोग कर सकते हैं; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता किसी भी ऐप के लिए Start से यह कमांड उपयोग नहीं कर सकते। यह नीति अन्य तरीकों को नहीं रोकती, जैसे टास्कबार में ऐप की जंप लिस्ट पर Shift + राइट-क्लिक। UNDO आपका पुराना मान वापस लाता है।")
    MeetNowIconOff = @("सूचना क्षेत्र में 'अभी मिलें' आइकन नहीं (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'अभी मिलें आइकन निकालें' (HideSCAMeetNow = 1) सेट करता है। Microsoft Taskbar.admx में बताता है: यह नीति सिस्टम नियंत्रण क्षेत्र से 'अभी मिलें' आइकन निकालने देती है; इसे सक्षम करने पर 'अभी मिलें' आइकन सिस्टम सूचना क्षेत्र में नहीं दिखता; अक्षम या कॉन्फ़िगर न होने पर 'अभी मिलें' आइकन सिस्टम सूचना क्षेत्र में दिखता है। UNDO आपका पुराना मान वापस लाता है।")
    HibernateMenuOn = @("पावर विकल्प मेनू में हाइबरनेट दिखाएँ (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'पावर विकल्प मेनू में हाइबरनेट दिखाएँ' (ShowHibernateOption = 1) सेट करता है। Microsoft WindowsExplorer.admx में बताता है: यह नीति पावर विकल्प मेनू में हाइबरनेट को दिखाती या छिपाती है; इसे सक्षम करने पर हाइबरनेट विकल्प पावर विकल्प मेनू में दिखता है (यदि कंप्यूटर का हार्डवेयर इसका समर्थन करता है); अक्षम करने पर हाइबरनेट विकल्प पावर विकल्प मेनू में कभी नहीं दिखता; कॉन्फ़िगर न होने पर उपयोगकर्ता कंट्रोल पैनल के पावर विकल्प में चुन सकते हैं कि हाइबरनेट दिखे या नहीं। UNDO आपका पुराना मान वापस लाता है।")
    WmpMusicMetadataOff = @("Windows Media Player इंटरनेट से संगीत फ़ाइल की मीडिया जानकारी नहीं लाता (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'संगीत फ़ाइल मीडिया जानकारी की पुनर्प्राप्ति रोकें' (PreventMusicFileMetadataRetrieval = 1) सेट करता है। Microsoft WindowsMediaPlayer.admx में बताता है: यह नीति संगीत फ़ाइलों की मीडिया जानकारी को इंटरनेट से पुनर्प्राप्त होने से रोकती है; इसे सक्षम करने पर प्लेयर WMA और MP3 जैसी संगीत फ़ाइलों की मीडिया जानकारी इंटरनेट से स्वचालित रूप से प्राप्त नहीं कर सकता, और पहले उपयोग वाले संवाद तथा प्लेयर के गोपनीयता और मीडिया लाइब्रेरी टैब में इंटरनेट से गुम मीडिया जानकारी लाकर संगीत फ़ाइलें (WMA और MP3) अपडेट करने वाला चेक बॉक्स चयनित नहीं होता और उपलब्ध नहीं होता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता यह चेक बॉक्स बदल सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    WmpDiscMetadataOff = @("Windows Media Player इंटरनेट से CD और DVD की मीडिया जानकारी नहीं लाता (नीति)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'CD और DVD मीडिया जानकारी की पुनर्प्राप्ति रोकें' (PreventCDDVDMetadataRetrieval = 1) सेट करता है। Microsoft WindowsMediaPlayer.admx में बताता है: यह नीति CD और DVD की मीडिया जानकारी को इंटरनेट से पुनर्प्राप्त होने से रोकती है; इसे सक्षम करने पर प्लेयर उपयोगकर्ताओं द्वारा चलाई गई CD और DVD की मीडिया जानकारी इंटरनेट से स्वचालित रूप से प्राप्त नहीं कर सकता, और पहले उपयोग वाले संवाद के गोपनीयता विकल्प टैब तथा प्लेयर के गोपनीयता टैब में इंटरनेट से CD और DVD की मीडिया जानकारी लाने वाला चेक बॉक्स चयनित नहीं होता और उपलब्ध नहीं होता; अक्षम या कॉन्फ़िगर न होने पर उपयोगकर्ता यह चेक बॉक्स बदल सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    DeviceMetadataAppsOff = @("Windows डिवाइस मेटाडेटा से जुड़े ऐप डाउनलोड नहीं करता (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'डिवाइस मेटाडेटा से जुड़े ऐप का स्वचालित डाउनलोड रोकें' (PreventDeviceMetadataFromNetwork = 1) सेट करता है। Microsoft DeviceSetup.admx में बताता है: यह नीति Windows को डिवाइस मेटाडेटा से जुड़े ऐप डाउनलोड करने से रोकती है; इसे सक्षम करने पर Windows इंस्टॉल किए गए डिवाइस के लिए डिवाइस मेटाडेटा से जुड़े ऐप डाउनलोड नहीं करता, और यह नीति डिवाइस इंस्टॉलेशन सेटिंग्स संवाद (कंट्रोल पैनल, सिस्टम और सुरक्षा, सिस्टम, उन्नत सिस्टम सेटिंग्स, हार्डवेयर टैब) की सेटिंग पर प्राथमिकता लेती है; अक्षम या कॉन्फ़िगर न होने पर यही संवाद तय करता है कि ये ऐप डाउनलोड हों या नहीं। UNDO आपका पुराना मान वापस लाता है।")
    PerfTrackOff = @("Windows PerfTrack प्रतिक्रियाशीलता ट्रैकिंग बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'PerfTrack सक्षम/अक्षम करें' को अक्षम (ScenarioExecutionEnabled = 0) पर सेट करता है। Microsoft PerformancePerftrack.admx में बताता है: यह नीति तय करती है कि प्रतिक्रियाशीलता घटनाओं की ट्रैकिंग सक्षम हो या अक्षम; सक्षम करने पर प्रतिक्रियाशीलता घटनाएँ संसाधित और एकत्रित होती हैं और एकत्रित डेटा SQM के माध्यम से Microsoft को भेजा जाता है; अक्षम करने पर प्रतिक्रियाशीलता घटनाएँ संसाधित नहीं होतीं; कॉन्फ़िगर न होने पर DPS डिफ़ॉल्ट रूप से Windows Performance PerfTrack सक्षम करता है। UNDO आपका पुराना मान वापस लाता है।")
    LegacyShutdownPipeOff = @("पुराना रिमोट शटडाउन इंटरफ़ेस (नेम्ड पाइप) बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'पुराना रिमोट शटडाउन इंटरफ़ेस बंद करें' (DisableShutdownNamedPipe = 1) सेट करता है। Microsoft WinInit.admx में बताता है: यह नीति पुराने रिमोट शटडाउन इंटरफ़ेस (नेम्ड पाइप) को नियंत्रित करती है, जो किसी रिमोट Windows XP या Windows Server 2003 सिस्टम से इस सिस्टम को बंद करने के लिए ज़रूरी है; सक्षम करने पर सिस्टम नेम्ड पाइप रिमोट शटडाउन इंटरफ़ेस नहीं बनाता; अक्षम या कॉन्फ़िगर न होने पर सिस्टम यह इंटरफ़ेस बनाता है। UNDO आपका पुराना मान वापस लाता है।")
    WmpMediaSharingOff = @("Windows Media Player मीडिया साझाकरण अवरुद्ध (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'मीडिया साझाकरण रोकें' (PreventLibrarySharing = 1) सेट करता है। Microsoft WindowsMediaPlayer.admx में बताता है: यह नीति Windows Media Player से मीडिया साझाकरण रोकती है; सक्षम करने पर इस कंप्यूटर के सभी उपयोगकर्ता Windows Media Player की डिजिटल मीडिया सामग्री को उसी नेटवर्क के अन्य कंप्यूटरों और डिवाइसों के साथ साझा नहीं कर सकते, और Windows Media Player में या प्लेयर की मीडिया साझाकरण सुविधा पर निर्भर प्रोग्रामों में मीडिया साझाकरण बंद हो जाता है; अक्षम या कॉन्फ़िगर न होने पर Windows Media Player का कोई भी उपयोगकर्ता मीडिया साझाकरण चालू या बंद कर सकता है। UNDO आपका पुराना मान वापस लाता है।")
    ScheduledDiagnosticsOff = @("Windows निर्धारित निदान (रखरखाव समस्या निवारण) बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'निर्धारित रखरखाव व्यवहार कॉन्फ़िगर करें' को अक्षम (EnabledExecution = 0) पर सेट करता है। Microsoft sdiagschd.admx में बताता है: यह नीति तय करती है कि सिस्टम की समस्याओं को पहले से पहचानने और हल करने के लिए निर्धारित निदान चलें या नहीं; सक्षम करने पर निष्पादन स्तर चुनना होता है: केवल पहचान और समस्या निवारण में Windows समय-समय पर समस्याएँ पहचानता है और उपयोगकर्ता को इंटरैक्टिव समाधान के लिए सूचित करता है, और पहचान, निवारण और समाधान में Windows कुछ समस्याएँ बिना उपयोगकर्ता के चुपचाप हल करता है; अक्षम करने पर Windows शेड्यूल के अनुसार समस्याएँ पहचान, निवारण या हल नहीं कर सकता; कॉन्फ़िगर न होने पर कंट्रोल पैनल की स्थानीय प्राथमिकताएँ लागू होती हैं और उनके न होने पर निर्धारित निदान डिफ़ॉल्ट रूप से सक्षम रहते हैं; रीबूट की ज़रूरत नहीं, बदलाव तुरंत लागू होते हैं; नीति केवल तब लागू होती है जब कार्य शेड्यूलर सेवा चल रही हो। UNDO आपका पुराना मान वापस लाता है।")
    LocationScriptingOff = @("Windows स्थान स्क्रिप्टिंग बंद (नीति, आपका उपयोगकर्ता)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'स्थान स्क्रिप्टिंग बंद करें' को सक्षम (DisableLocationScripting = 1) पर सेट करता है। Microsoft Sensors.admx में बताता है: यह नीति स्थान सुविधा की स्क्रिप्टिंग बंद करती है; सक्षम करने पर स्थान सुविधा की स्क्रिप्ट नहीं चलतीं; अक्षम या कॉन्फ़िगर न होने पर सभी स्थान स्क्रिप्ट चलती हैं। UNDO आपका पुराना मान वापस लाता है।")
    WmpCodecDownloadOff = @("Windows Media Player का स्वचालित कोडेक डाउनलोड अवरुद्ध (नीति, आपका उपयोगकर्ता)", "आपके उपयोगकर्ता के लिए Microsoft की समूह नीति 'कोडेक डाउनलोड रोकें' को सक्षम (PreventCodecDownload = 1) पर सेट करता है। Microsoft WindowsMediaPlayer.admx में बताता है: यह नीति Windows Media Player को कोडेक डाउनलोड करने से रोकने देती है; सक्षम करने पर Player कंप्यूटर पर कोडेक अपने आप डाउनलोड नहीं कर सकता और Player टैब का 'कोडेक अपने आप डाउनलोड करें' चेक बॉक्स उपलब्ध नहीं रहता; अक्षम करने पर कोडेक अपने आप डाउनलोड होते हैं और चेक बॉक्स उपलब्ध नहीं रहता; कॉन्फ़िगर न होने पर उपयोगकर्ता यह चेक बॉक्स बदल सकते हैं। UNDO आपका पुराना मान वापस लाता है।")
    ActiveHelpLinksOff = @("Windows सहायता के सक्रिय लिंक (ShellExecute, निर्देशित सहायता) बंद (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'सक्रिय सहायता बंद करें' को सक्षम (NoActiveHelp = 1) पर सेट करता है। Microsoft HelpAndSupport.admx में बताता है: यह नीति तय करती है कि विश्वसनीय सहायता सामग्री में सक्रिय सामग्री के लिंक दिखें या नहीं; डिफ़ॉल्ट रूप से सहायता व्यूअर ShellExecute लिंक और निर्देशित सहायता लिंक जैसे सक्रिय तत्वों के साथ सामग्री दिखाता है; सक्षम करने पर ये लिंक नहीं दिखते: टेक्स्ट दिखता है पर क्लिक करने के लिए लिंक नहीं होते; अक्षम या कॉन्फ़िगर न होने पर डिफ़ॉल्ट व्यवहार लागू होता है। UNDO आपका पुराना मान वापस लाता है।")
    AppsUserInfoAccessOff = @("ऐप (डेस्कटॉप ऐप नहीं) आपका उपयोगकर्ता नाम, खाता चित्र और डोमेन नहीं पढ़ सकते (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'ऐप (डेस्कटॉप ऐप नहीं) के साथ उपयोगकर्ता नाम, खाता चित्र और डोमेन जानकारी साझा करने का उपयोगकर्ता प्रबंधन' को सक्षम, हमेशा बंद (AllowUserInfoAccess = 2) पर सेट करता है। Microsoft UserProfiles.admx में बताता है: हमेशा बंद में उपयोगकर्ता यह सेटिंग नहीं बदल सकते और उपयोगकर्ता नाम व खाता चित्र ऐप (डेस्कटॉप ऐप नहीं) के साथ साझा नहीं होते; साथ ही एंटरप्राइज़ प्रमाणीकरण क्षमता वाले ऐप उपयोगकर्ता का UPN, SIP/URI और DNS नहीं ले सकते; यह विकल्प कुछ एंटरप्राइज़ सॉफ़्टवेयर और लाइन-ऑफ़-बिज़नेस ऐप पर बुरा असर डाल सकता है जो नेटवर्क संसाधनों से जुड़ने के लिए इस सेटिंग से सुरक्षित डोमेन जानकारी पर निर्भर हैं; कॉन्फ़िगर न होने या अक्षम होने पर उपयोगकर्ता का इस सेटिंग पर पूरा नियंत्रण रहता है। UNDO आपका पुराना मान वापस लाता है।")
    RecommendedTroubleshootingAsk = @("Windows की अनुशंसित समस्या निवारण चलने से पहले पूछती है (नीति)", "पूरे PC के लिए Microsoft की समूह नीति 'समस्या निवारण: उपयोगकर्ताओं को ज्ञात समस्याओं के लिए अनुशंसित समस्या निवारण तक पहुँच दें' को सक्षम, मान 2 (TroubleshootingAllowRecommendations = 2) पर सेट करता है। Microsoft MSDT.admx में बताता है: यह नीति डिवाइस की ज्ञात समस्याओं पर अनुशंसित समस्या निवारण लागू करती है; कॉन्फ़िगर न होने पर उपयोगकर्ता तय करता है कि यह लागू हो या नहीं और कैसे; सक्षम करने पर आप तरीका चुनते हैं: 0 = सुविधा बंद, 1 = सुविधा बंद पर गंभीर समस्या निवारण लागू, 2 = अनुशंसित समस्या निवारण उपलब्ध होने पर उपयोगकर्ता को सूचित करें और उसे चलाने या अनदेखा करने दें, 3 = अपने आप चलाएँ और बाद में सूचित करें, 4 = बिना सूचना अपने आप चलाएँ, 5 = उपयोगकर्ता को अपनी सेटिंग चुनने दें। UNDO आपका पुराना मान वापस लाता है।")
    EdgeBackgroundOff = @("Edge बैकग्राउंड में नहीं चलता", "Microsoft Edge की नीतियां StartupBoostEnabled और BackgroundModeEnabled को अक्षम पर सेट करता है। Microsoft बताता है कि ये नीतियां Windows साइन-इन पर Edge प्रोसेस शुरू करती हैं और आखिरी विंडो बंद होने के बाद भी उन्हें चलाती रहती हैं; अक्षम स्टार्टअप बूस्ट और बैकग्राउंड मोड बंद करता है। जब तक नीति सेट है, Edge सेटिंग्स के दोनों स्विच उसी का पालन करते हैं। UNDO आपके पुराने मान वापस लाता है।")
}
$script:SITweakStateText['hi'] = @{
    GameMode = @("गेम मोड चालू", "गेम मोड बंद")
    MouseAcceleration = @("एक्सेलरेशन बंद", "एक्सेलरेशन चालू")
    BackgroundApps = @("बैकग्राउंड ऐप बंद", "बैकग्राउंड ऐप की अनुमति")
    VisualEffects = @("सबसे अच्छा परफ़ॉर्मेंस सेट", "सबसे अच्छे परफ़ॉर्मेंस पर नहीं")
    DeliveryOptimization = @("डिलीवरी ऑप्टिमाइज़ेशन बंद", "डिलीवरी ऑप्टिमाइज़ेशन की अनुमति")
    Telemetry = @("टेलीमेट्री कम", "टेलीमेट्री कम नहीं")
    ActivityHistory = @("गतिविधि इतिहास बंद", "गतिविधि इतिहास चालू")
    MultiplaneOverlay = @("Multiplane Overlay बंद", "Multiplane Overlay Windows के डिफ़ॉल्ट मोड में")
    Widgets = @("विजेट हटाए गए", "विजेट इंस्टॉल हैं")
    WindowsAI = @("AI फ़ीचर बंद", "AI फ़ीचर अभी चालू")
    UltimatePerformance = @("अल्टीमेट परफ़ॉर्मेंस उपलब्ध", "अल्टीमेट परफ़ॉर्मेंस इंस्टॉल नहीं")
    GameDVR = @("बैकग्राउंड रिकॉर्डिंग बंद", "बैकग्राउंड रिकॉर्डिंग चालू")
    HAGS = @("हार्डवेयर शेड्यूलिंग चालू", "हार्डवेयर शेड्यूलिंग बंद")
    WindowedGameOptimizations = @("विंडो ऑप्टिमाइज़ेशन चालू", "विंडो ऑप्टिमाइज़ेशन बंद")
    TCPAutoTuning = @("TCP ऑटो-ट्यूनिंग normal", "TCP ऑटो-ट्यूनिंग normal नहीं")
    DNSServer = @("DNS सर्वर सेट", "Windows का DNS सर्वर")
    NetworkThrottling = @("नेटवर्क थ्रॉटलिंग बंद (0xFFFFFFFF)", "नेटवर्क थ्रॉटलिंग Windows डिफ़ॉल्ट (10)")
    SystemResponsiveness = @("सिस्टम रिस्पॉन्सिवनेस 10 (Windows: 20)", "सिस्टम रिस्पॉन्सिवनेस Windows डिफ़ॉल्ट (20)")
    TransparencyEffects = @("पारदर्शिता इफ़ेक्ट बंद", "पारदर्शिता इफ़ेक्ट चालू")
    HibernationOff = @("हाइबरनेशन बंद", "हाइबरनेशन चालू")
    TaskbarEndTask = @("End task टास्कबार मेनू में है", "End task टास्कबार मेनू में नहीं")
    MmcssGamesTask = @("Games टास्क High, प्राथमिकता 6", "Games टास्क High, प्राथमिकता 6 नहीं")
    LongPaths = @("लंबे पाथ की अनुमति है", "पाथ 260 अक्षरों तक सीमित")
    VerboseStatus = @("विस्तृत संदेश चालू", "विस्तृत संदेश बंद")
    CrashNoAutoReboot = @("PC ब्लू स्क्रीन पर रुकता है", "क्रैश के बाद PC तुरंत रीस्टार्ट होता है")
    AccessHotkeysOff = @("Sticky, Filter और Toggle Keys शॉर्टकट बंद", "Sticky, Filter या Toggle Keys शॉर्टकट चालू है")
    NtfsLastAccessOff = @("लास्ट एक्सेस अपडेट बंद", "लास्ट एक्सेस अपडेट चालू")
    PcieAspmOff = @("PCIe लिंक पावर सेविंग बंद है", "PCIe लिंक पावर सेविंग चालू है")
    DiskIdleOff = @("हार्ड डिस्क कभी बंद नहीं होती", "निष्क्रिय होने पर हार्ड डिस्क बंद होती है")
    CoreParkingOff = @("CPU कोर पार्किंग बंद", "CPU कोर पार्किंग चालू")
    MinProcessorState100 = @("बिजली पर न्यूनतम प्रोसेसर स्थिति 100%", "बिजली पर न्यूनतम प्रोसेसर स्थिति 100% से कम")
    BoostAggressive = @("बिजली पर बूस्ट आक्रामक", "बिजली पर बूस्ट आक्रामक नहीं")
    AhciLinkActive = @("बिजली पर SATA लिंक बचत बंद", "बिजली पर SATA लिंक बचत चालू")
    DeviceIdlePerformance = @("बिजली पर डिवाइस निष्क्रिय परफॉर्मेंस", "बिजली पर डिवाइस निष्क्रिय बचत")
    EnergyPreferencePerformance = @("बिजली पर CPU ऊर्जा प्राथमिकता परफॉर्मेंस", "बिजली पर CPU ऊर्जा प्राथमिकता परफॉर्मेंस नहीं")
    IncreasePolicyRocket = @("बिजली पर CPU सीधे अधिकतम", "बिजली पर CPU धीरे-धीरे बढ़ता")
    LatencyHintMax = @("बिजली पर क्लिक और टच पर CPU पूरी गति", "बिजली पर क्लिक और टच पर CPU पूरी गति नहीं")
    DutyCyclingOff = @("बिजली पर CPU ड्यूटी साइक्लिंग बंद", "बिजली पर CPU ड्यूटी साइक्लिंग की अनुमति")
    WakeTimersOff = @("वेक टाइमर बंद", "वेक टाइमर पहले जैसे")
    FastStartupOff = @("फ़ास्ट स्टार्टअप बंद", "फ़ास्ट स्टार्टअप चालू")
    PowerThrottlingOff = @("Power Throttling नीति से बंद", "उपयोगकर्ता Power Throttling नियंत्रित करते हैं")
    FeedbackNotificationsOff = @("Windows फ़ीडबैक नहीं मांगता", "Windows फ़ीडबैक मांग सकता है")
    TailoredExperiencesOff = @("डायग्नोस्टिक डेटा से अनुभव अनुकूलित नहीं होते", "डायग्नोस्टिक डेटा से अनुभव अनुकूलित हो सकते हैं")
    ThirdPartySuggestionsOff = @("तृतीय-पक्ष सुझाव बंद", "तृतीय-पक्ष सुझाव दिख सकते हैं")
    SearchLocationOff = @("खोज स्थान का उपयोग नहीं करती", "खोज स्थान का उपयोग कर सकती है")
    RemovableDriveIndexingOff = @("हटाने योग्य ड्राइव इंडेक्स नहीं होतीं", "हटाने योग्य ड्राइव इंडेक्स हो सकती हैं")
    ClipboardHistoryOff = @("क्लिपबोर्ड इतिहास नहीं रखा जाता", "क्लिपबोर्ड इतिहास रखा जा सकता है")
    CrossDeviceClipboardOff = @("क्लिपबोर्ड डिवाइसों के बीच सिंक नहीं होता", "क्लिपबोर्ड डिवाइसों के बीच सिंक हो सकता है")
    CortanaOff = @("Cortana बंद है", "Cortana की अनुमति है")
    FindMyDeviceOff = @("मेरा डिवाइस ढूंढें बंद है", "मेरा डिवाइस ढूंढें की अनुमति है")
    BrowserSyncOff = @("ब्राउज़र सेटिंग्स सिंक नहीं होतीं", "ब्राउज़र सेटिंग्स सिंक हो सकती हैं")
    OnlineSpeechOff = @("ऑनलाइन वाक् पहचान बंद है", "ऑनलाइन वाक् पहचान उपयोगकर्ता की पसंद")
    AdvertisingIdPolicyOff = @("विज्ञापन ID नीति से बंद", "विज्ञापन ID उपयोगकर्ता की पसंद")
    SearchHighlightsOff = @("खोज हाइलाइट्स बंद हैं", "खोज हाइलाइट्स चालू हैं")
    WebSearchResultsOff = @("खोज वेब परिणाम नहीं दिखाती", "खोज वेब परिणाम दिखा सकती है")
    MapsAutoUpdateOff = @("मानचित्र स्वतः अपडेट नहीं होते", "मानचित्र अपडेट उपयोगकर्ता की पसंद")
    WerPolicyOff = @("Windows त्रुटि रिपोर्टिंग बंद है", "त्रुटि रिपोर्टिंग नियंत्रण कक्ष के अनुसार")
    WerAdditionalDataOff = @("अतिरिक्त त्रुटि डेटा अस्वीकार", "अतिरिक्त डेटा सहमति सेटिंग्स के अनुसार")
    TileNotificationsOff = @("टाइल अपडेट नहीं होतीं", "टाइल अपडेट हो सकती हैं")
    LinguisticDataOff = @("स्याही और टाइपिंग डेटा नहीं भेजा जाता", "स्याही और टाइपिंग डेटा भेजा जा सकता है")
    GameDvrPolicyOff = @("गेम रिकॉर्डिंग की अनुमति नहीं", "गेम रिकॉर्डिंग की अनुमति है")
    FontProvidersOff = @("केवल स्थानीय फ़ॉन्ट, फ़ॉन्ट ट्रैफ़िक नहीं", "Windows फ़ॉन्ट डाउनलोड कर सकता है")
    PhoneLinkOff = @("यह PC फ़ोन से लिंक नहीं होता", "फ़ोन-PC लिंक की अनुमति है")
    SpeechModelUpdateOff = @("वाक् मॉडल अपडेट नहीं होते", "वाक् मॉडल अपडेट हो सकते हैं")
    NotificationMirroringOff = @("सूचनाएं मिरर नहीं होतीं", "सूचनाएं मिरर हो सकती हैं")
    WiFiSenseOff = @("सुझाए गए हॉटस्पॉट से अपने आप कनेक्ट नहीं", "सुझाए गए हॉटस्पॉट से अपने आप कनेक्ट की अनुमति")
    InkSuggestedAppsOff = @("Ink Workspace में सुझाए गए ऐप नहीं", "Ink Workspace में सुझाए गए ऐप की अनुमति")
    CortanaAboveLockOff = @("Cortana के लिए PC अनलॉक चाहिए", "Cortana लॉक स्क्रीन पर काम करता है")
    PeopleBarOff = @("पीपल बार छिपा है", "पीपल बार दिख सकता है")
    DriverUpdatesOff = @("Windows Update ड्राइवर इंस्टॉल नहीं करता", "Windows Update ड्राइवर इंस्टॉल कर सकता है")
    RecallSnapshotsOff = @("Recall स्नैपशॉट सेव नहीं करता", "Recall स्नैपशॉट सेव कर सकता है")
    WidgetsPolicyOff = @("विजेट की अनुमति नहीं", "विजेट की अनुमति है")
    SearchBoxHistoryOff = @("एक्सप्लोरर खोज इतिहास नहीं रखती", "एक्सप्लोरर खोज इतिहास रखती है")
    BackgroundAppsPolicyOff = @("Windows ऐप्स बैकग्राउंड में बंद", "Windows ऐप्स बैकग्राउंड में चल सकते हैं")
    CloudSearchOff = @("खोज क्लाउड स्रोतों का उपयोग नहीं करती", "खोज क्लाउड स्रोतों का उपयोग कर सकती है")
    IndexerBatteryPause = @("बैटरी पर इंडेक्सिंग रुकी", "बैटरी पर इंडेक्सिंग चालू")
    NoAutoRebootLoggedOn = @("साइन-इन रहते स्वतः रीस्टार्ट नहीं", "साइन-इन रहते भी अपडेट रीस्टार्ट कर सकते हैं")
    AccountNotifStartOff = @("Start में अकाउंट सूचनाएँ नहीं", "Start में अकाउंट सूचनाएँ")
    SettingsOnlineTipsOff = @("सेटिंग्स में ऑनलाइन टिप्स नहीं", "सेटिंग्स ऑनलाइन टिप्स ला सकती है")
    NewsFeedsPolicyOff = @("समाचार और रुचियाँ अनुमत नहीं", "समाचार और रुचियाँ अनुमत")
    LockScreenToastsOff = @("लॉक स्क्रीन पर टोस्ट नहीं", "लॉक स्क्रीन पर टोस्ट अनुमत")
    CloudNotificationsOff = @("WNS नेटवर्क सूचनाएँ बंद", "WNS नेटवर्क सूचनाएँ चालू")
    AppTelemetryOff = @("एप्लिकेशन टेलीमेट्री बंद", "एप्लिकेशन टेलीमेट्री चालू")
    StepsRecorderOff = @("स्टेप्स रिकॉर्डर बंद", "स्टेप्स रिकॉर्डर चालू")
    CeipOff = @("सभी यूज़र के लिए CEIP बंद", "CEIP पहले जैसा")
    AutoPlayOffAllDrives = @("सभी ड्राइव पर ऑटोप्ले बंद", "ऑटोप्ले पहले जैसा")
    AutorunCommandsOff = @("AutoRun कमांड कभी नहीं चलते", "AutoRun कमांड पहले जैसे")
    HandwritingSharingOff = @("हस्तलेखन नमूने साझा नहीं होते", "हस्तलेखन साझाकरण पहले जैसा")
    HandwritingErrorReportsOff = @("हस्तलेखन त्रुटि रिपोर्ट बंद", "हस्तलेखन त्रुटि रिपोर्ट पहले जैसी")
    WebWizardDownloadOff = @("वेब विज़ार्ड प्रदाता डाउनलोड नहीं होते", "वेब विज़ार्ड प्रदाता पहले जैसे")
    WebWizardTasksOff = @("प्रिंट ऑर्डर और वेब प्रकाशन बंद", "प्रिंट ऑर्डर और वेब प्रकाशन पहले जैसे")
    LockScreenCameraOff = @("लॉक स्क्रीन कैमरा बंद", "लॉक स्क्रीन कैमरा पहले जैसा")
    LockScreenSlideshowOff = @("लॉक स्क्रीन स्लाइड शो बंद", "लॉक स्क्रीन स्लाइड शो पहले जैसा")
    StoreOpenWithOff = @("'इसके साथ खोलें' में Store खोज बंद", "'इसके साथ खोलें' में Store खोज पहले जैसी")
    HttpPrintingOff = @("HTTP प्रिंटिंग बंद", "HTTP प्रिंटिंग पहले जैसी")
    WebPnPDownloadOff = @("HTTP प्रिंट ड्राइवर डाउनलोड बंद", "HTTP प्रिंट ड्राइवर डाउनलोड पहले जैसा")
    EventViewerLinksOff = @("इवेंट व्यूअर लिंक बंद", "इवेंट व्यूअर लिंक पहले जैसे")
    StartRecentlyAddedOff = @("'हाल ही में जोड़े गए' सूची छिपी", "'हाल ही में जोड़े गए' सूची पहले जैसी")
    StartMostUsedOff = @("'सबसे अधिक उपयोग किए गए' सूची छिपी", "'सबसे अधिक उपयोग किए गए' सूची पहले जैसी")
    NewAppAlertOff = @("नए ऐप की सूचना बंद", "नए ऐप की सूचना पहले जैसी")
    RecentDocsHistoryOff = @("हाल के दस्तावेज़ों का इतिहास बंद", "हाल के दस्तावेज़ों का इतिहास पहले जैसा")
    CrossDeviceOff = @("डिवाइसों के बीच अनुभव बंद", "डिवाइसों के बीच अनुभव पहले जैसे")
    LogonClearBackground = @("साइन-इन पृष्ठभूमि साफ़", "साइन-इन पृष्ठभूमि पहले जैसी")
    InventoryCollectorOff = @("इन्वेंटरी कलेक्टर बंद", "इन्वेंटरी कलेक्टर पहले जैसा")
    ProgramCompatAssistantOff = @("प्रोग्राम संगतता सहायक बंद", "प्रोग्राम संगतता सहायक पहले जैसा")
    SettingSyncOff = @("सेटिंग सिंक बंद", "सेटिंग सिंक पहले जैसा")
    OneSettingsOff = @("OneSettings डाउनलोड बंद", "OneSettings डाउनलोड पहले जैसे")
    WerLoggingOff = @("WER इवेंट लॉग प्रविष्टियाँ बंद", "WER इवेंट लॉग प्रविष्टियाँ पहले जैसी")
    PcLocationOff = @("स्थान बंद", "स्थान पहले जैसा")
    HelpFeedbackOff = @("सहायता फ़ीडबैक बंद", "सहायता फ़ीडबैक पहले जैसा")
    BalloonAdsOff = @("विज्ञापन बैलून बंद", "विज्ञापन बैलून पहले जैसे")
    NewHardwareBalloonsOff = @("नए हार्डवेयर बैलून बंद", "नए हार्डवेयर बैलून पहले जैसे")
    TelemetryNoticeOff = @("टेलीमेट्री सूचनाएँ बंद", "टेलीमेट्री सूचनाएँ पहले जैसी")
    AppDiagnosticInfoOff = @("ऐप्स के बीच डायग्नोस्टिक जानकारी बंद", "ऐप्स के बीच डायग्नोस्टिक जानकारी पहले जैसी")
    AppNotificationAccessOff = @("ऐप्स की सूचना पहुँच बंद", "ऐप्स की सूचना पहुँच पहले जैसी")
    CopilotPolicyOff = @("Windows Copilot बंद", "Windows Copilot पहले जैसा")
    AppUnpairedDevicesOff = @("बिना पेयर डिवाइस से संवाद बंद", "बिना पेयर डिवाइस से संवाद पहले जैसा")
    MtpAutoplayOff = @("फ़ोन और कैमरे का ऑटोप्ले बंद", "फ़ोन और कैमरे का ऑटोप्ले पहले जैसा")
    StorePinOff = @("टास्कबार पर Store पिन नहीं", "टास्कबार पर Store पहले जैसा")
    AllBalloonsOff = @("बैलून सूचनाएँ बंद", "बैलून सूचनाएँ पहले जैसी")
    SpiAnimationsOff = @("विंडो और नियंत्रण एनिमेशन बंद", "एनिमेशन पहले जैसे")
    BgMotionAppsOff = @("बैकग्राउंड ऐप गतिविधि तक पहुँच बंद", "बैकग्राउंड गतिविधि पहुँच पहले जैसी")
    MeteredSyncOff = @("मीटर्ड कनेक्शन पर सिंक नहीं", "मीटर्ड सिंक पहले जैसा")
    PasswordSyncOff = @("पासवर्ड सिंक बंद", "पासवर्ड सिंक पहले जैसा")
    WinSettingsSyncOff = @("अन्य Windows सेटिंग्स सिंक बंद", "अन्य सेटिंग्स सिंक पहले जैसा")
    AppSettingsSyncOff = @("ऐप सेटिंग्स सिंक बंद", "ऐप सेटिंग्स सिंक पहले जैसा")
    ThemeSyncOff = @("डेस्कटॉप वैयक्तिकरण सिंक बंद", "डेस्कटॉप वैयक्तिकरण सिंक पहले जैसा")
    PersonalizeSyncOff = @("वैयक्तिकरण सिंक बंद", "वैयक्तिकरण सिंक पहले जैसा")
    RestartNotifOff = @("स्वचालित पुनरारंभ सूचनाएँ बंद", "पुनरारंभ सूचनाएँ पहले जैसी")
    AppUsageTrackOff = @("ऐप उपयोग ट्रैकिंग बंद", "ऐप उपयोग ट्रैकिंग पहले जैसी")
    NotifCenterOff = @("एक्शन सेंटर हटाया गया", "एक्शन सेंटर पहले जैसा")
    DiagViewerOff = @("डायग्नोस्टिक डेटा व्यूअर बंद", "डायग्नोस्टिक डेटा व्यूअर पहले जैसा")
    DwmAnimOff = @("विंडो एनिमेशन बंद (नीति)", "विंडो एनिमेशन पहले जैसे")
    LockAppNotifOff = @("लॉक स्क्रीन ऐप सूचनाएँ बंद", "लॉक स्क्रीन सूचनाएँ पहले जैसी")
    CloudContentOff = @("क्लाउड-अनुकूलित सामग्री बंद", "क्लाउड सामग्री पहले जैसी")
    AcctStateContentOff = @("खाता स्थिति सामग्री बंद", "खाता स्थिति सामग्री पहले जैसी")
    FirstLogonAnimOff = @("पहले साइन-इन का एनिमेशन बंद", "पहले साइन-इन का एनिमेशन पहले जैसा")
    MsgCloudSyncOff = @("संदेश क्लाउड सिंक बंद", "संदेश सिंक पहले जैसा")
    PrivacyOobeOff = @("साइन-इन गोपनीयता स्क्रीन बंद", "गोपनीयता स्क्रीन पहले जैसी")
    StandbyNetBattOff = @("बैटरी स्टैंडबाय में नेटवर्क की गारंटी नहीं", "स्टैंडबाय नेटवर्क पहले जैसा")
    StandbyNetACOff = @("प्लग इन स्टैंडबाय में नेटवर्क की गारंटी नहीं", "स्टैंडबाय नेटवर्क पहले जैसा")
    MapsSettingsTrafficOff = @("ऑफ़लाइन मानचित्र पेज ट्रैफ़िक बंद", "ऑफ़लाइन मानचित्र पेज ट्रैफ़िक पहले जैसा")
    SigninAccountDetailsOff = @("साइन-इन पर खाता विवरण अवरुद्ध", "साइन-इन पर खाता विवरण पहले जैसा")
    ExplorerMenuBarOn = @("फ़ाइल एक्सप्लोरर मेनू बार हमेशा दिखे", "फ़ाइल एक्सप्लोरर मेनू बार पहले जैसा")
    FastUserSwitchHide = @("उपयोगकर्ता बदलें छिपा", "उपयोगकर्ता बदलें पहले जैसा")
    BalloonNotificationsOn = @("सूचनाएँ बैलून के रूप में (पुनरारंभ के बाद)", "सूचनाएँ पहले जैसी")
    TrayIconPromotionOff = @("नए सूचना आइकन छिपे रहते हैं", "आइकन प्रचार पहले जैसा")
    AeroShakeOff = @("Aero Shake बंद", "Aero Shake पहले जैसा")
    ControlPanelIconView = @("नियंत्रण कक्ष आइकन दृश्य में", "नियंत्रण कक्ष दृश्य पहले जैसा")
    AutocorrectOff = @("स्वतः सुधार बंद", "स्वतः सुधार पहले जैसा")
    TextPredictionsOff = @("पाठ पूर्वानुमान बंद", "पाठ पूर्वानुमान पहले जैसा")
    HighlightMisspelledOff = @("वर्तनी हाइलाइट बंद", "वर्तनी हाइलाइट पहले जैसा")
    InsertSpaceAfterPredictionOff = @("पूर्वानुमान के बाद स्पेस नहीं", "पूर्वानुमान के बाद स्पेस पहले जैसा")
    ContentViewSnippetsOff = @("सामग्री दृश्य स्निपेट बंद", "सामग्री दृश्य स्निपेट पहले जैसे")
    RemoteJumpListItemsOff = @("जंप सूची दूरस्थ आइटम बंद", "जंप सूची दूरस्थ आइटम पहले जैसे")
    RemoteIndexQueriesOff = @("इंडेक्स दूरस्थ क्वेरी अवरुद्ध", "इंडेक्स दूरस्थ क्वेरी पहले जैसी")
    LocalSecurityQuestionsOff = @("स्थानीय सुरक्षा प्रश्न बंद", "स्थानीय सुरक्षा प्रश्न पहले जैसे")
    DefenderScanLowCpu = @("निर्धारित स्कैन कम CPU प्राथमिकता पर", "निर्धारित स्कैन प्राथमिकता पहले जैसी")
    RestartAutoSignOnOff = @("पुनरारंभ के बाद स्वचालित साइन-इन बंद", "पुनरारंभ के बाद स्वचालित साइन-इन पहले जैसा")
    DefenderEnhancedNotifyOff = @("Defender उन्नत सूचनाएँ बंद", "Defender उन्नत सूचनाएँ पहले जैसी")
    DefenderRestorePointOn = @("Defender दैनिक पुनर्स्थापना बिंदु चालू", "Defender पुनर्स्थापना बिंदु पहले जैसा")
    StartRunAsOtherUserOn = @("'किसी अन्य उपयोगकर्ता के रूप में चलाएँ' Start में दिखता है", "'किसी अन्य उपयोगकर्ता के रूप में चलाएँ' पहले जैसा")
    MeetNowIconOff = @("'अभी मिलें' आइकन छिपा", "'अभी मिलें' आइकन पहले जैसा")
    HibernateMenuOn = @("हाइबरनेट पावर मेनू में दिखता है", "पावर मेनू में हाइबरनेट पहले जैसा")
    WmpMusicMetadataOff = @("Media Player संगीत जानकारी खोज बंद", "संगीत जानकारी खोज पहले जैसी")
    WmpDiscMetadataOff = @("Media Player CD और DVD जानकारी खोज बंद", "CD और DVD जानकारी खोज पहले जैसी")
    DeviceMetadataAppsOff = @("डिवाइस मेटाडेटा ऐप डाउनलोड बंद", "डिवाइस मेटाडेटा ऐप डाउनलोड पहले जैसा")
    PerfTrackOff = @("PerfTrack ट्रैकिंग बंद", "PerfTrack ट्रैकिंग पहले जैसी")
    LegacyShutdownPipeOff = @("पुराना रिमोट शटडाउन इंटरफ़ेस बंद", "पुराना रिमोट शटडाउन इंटरफ़ेस पहले जैसा")
    WmpMediaSharingOff = @("Media Player मीडिया साझाकरण अवरुद्ध", "मीडिया साझाकरण पहले जैसा")
    ScheduledDiagnosticsOff = @("निर्धारित निदान बंद", "निर्धारित निदान पहले जैसा")
    LocationScriptingOff = @("स्थान स्क्रिप्टिंग बंद", "स्थान स्क्रिप्टिंग पहले जैसा")
    WmpCodecDownloadOff = @("कोडेक डाउनलोड अवरुद्ध", "कोडेक डाउनलोड पहले जैसा")
    ActiveHelpLinksOff = @("सहायता सक्रिय लिंक बंद", "सहायता सक्रिय लिंक पहले जैसा")
    AppsUserInfoAccessOff = @("उपयोगकर्ता जानकारी ऐप से छिपी", "उपयोगकर्ता जानकारी साझा करना पहले जैसा")
    RecommendedTroubleshootingAsk = @("अनुशंसित समस्या निवारण पहले पूछे", "अनुशंसित समस्या निवारण पहले जैसा")
    EdgeBackgroundOff = @("Edge साइन-इन पर शुरू नहीं होता और बैकग्राउंड में नहीं रहता", "Edge साइन-इन पर शुरू होकर बैकग्राउंड में रह सकता है")
}

if ($script:SITweakTableCache) { Set-SITweakLanguage -Tweaks $script:SITweakTableCache }
