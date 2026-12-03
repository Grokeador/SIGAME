# ---------------------------------------------------------------------------
#  SIGAME - module 02: the table of the tweaks
#
#  Every tweak is one entry of this table. The table is the single source of
#  truth: the UI, the state reader, the apply engine and the undo engine all
#  work from the same definition.
# ---------------------------------------------------------------------------
# ============================ 6. THE TWEAK TABLE ===========================
#
#  Every tweak is one entry of this table. The table is the single source of
#  truth: the UI, the state reader, the apply engine and the undo engine all
#  work from the same definition, which is why Apply and Undo can never
#  disagree about what a tweak touches.
#
#  Keys of a tweak entry:
#    Id            unique name, also the key used in the JSON backup
#    Name          text shown in the UI
#    Description   one line explanation, also used as the tool tip
#    Source        where the tweak comes from (WinUtil id or "new for 2026")
#    Group         UI group heading
#    Gaming        $true when the tweak belongs to the GAMING preset
#    Registry      wanted registry values (Value) or wanted ABSENCE (Remove)
#    RegistryScript  optional; returns the wanted values for the chosen option
#    Services      wanted startup types of services
#    Options       optional; choices shown in the row's combo box
#    StateScript   optional; returns @{Status;Text} for the real current state
#    SnapshotScript optional; runs before the change, result stored in the backup
#    ApplyScript   optional; extra work that is not a registry value
#    UndoScript    optional; undoes what ApplyScript did
#    OnText / OffText / PartialText   wording of the state column
#    ShowOnly      $true when the tweak is read-only (never switched by SIGAME)
#
#  Path note: "HKCU:\" is remapped by Get-SIUserRegistryPath when the person
#  running SIGAME is not the person logged on to the machine.

function Test-SILaptop {
    <#
    .SYNOPSIS
        Best effort "is this a laptop" test. Used to skip the Ultimate
        Performance power plan, which is not meant for laptops.
    #>
    try {
        if (Get-CimInstance -ClassName Win32_Battery -ErrorAction SilentlyContinue) { return $true }
        $system = Get-CimInstance -ClassName Win32_ComputerSystem -ErrorAction SilentlyContinue
        if ($system -and $system.PCSystemType -eq 2) { return $true }   # 2 = Mobile
    } catch { }
    return $false
}

function Get-SIGameBarCapturePackages {
    return @('MicrosoftWindows.Client.WebExperience', 'Microsoft.WidgetsPlatformRuntime')
}

function Get-SIRecallState {
    <#
    .SYNOPSIS
        The state of the Recall optional feature, read only once.

    .DESCRIPTION
        Get-WindowsOptionalFeature talks to DISM and takes seconds. Recall only
        exists on Windows 11 24H2 (build 26100) and newer, so on Windows 10 the
        question is not even asked.
    #>
    return Get-SICachedValue -Key 'Recall' -Producer {
        if ((Get-SIWindowsBuild) -lt 26100) {
            return 'not available on this Windows version'
        }
        try {
            $feature = Get-WindowsOptionalFeature -Online -FeatureName 'Recall' -ErrorAction Stop
            return [string]$feature.State
        } catch {
            return 'not installed'
        }
    }
}

function Get-SIWidgetsInstalled {
    <#
    .SYNOPSIS
        $true when the Widgets package is still on the machine.
    #>
    return Get-SICachedValue -Key 'WidgetsAppx' -Producer {
        foreach ($package in (Get-SIGameBarCapturePackages)) {
            # The package of the user that is logged on is the quick check, the
            # one of every user on the machine is the slow one.
            $found = Get-AppxPackage -Name $package -ErrorAction SilentlyContinue
            if (-not $found) { $found = Get-AppxPackage -AllUsers -Name $package -ErrorAction SilentlyContinue }
            if ($found) { return $true }
        }
        return $false
    }
}

function Get-SIPowerSchemeInfo {
    <#
    .SYNOPSIS
        Which power plans exist and which one is active.

    .DESCRIPTION
        "powercfg /list" prints every plan and marks the active one with a
        star, so one call is enough and no second process has to be started.
    #>
    return Get-SICachedValue -Key 'PowerSchemes' -Producer {
        $ultimateTemplate = 'e9a42b02-d5df-448d-aa00-03f14749eb61'
        $savedUltimate = ''
        try {
            $b = $script:SIBackup
            # Kept in memory, like the engine does: reading and converting the
            # JSON backup costs about a second on a slow PC.
            if (-not $b) { $b = Get-SIBackup; $script:SIBackup = $b }
            if ($b -and $b.Contains('Tweaks') -and $b.Tweaks.Contains('UltimatePerformance')) {
                $ex = $b.Tweaks['UltimatePerformance']['Extra']
                if ($ex -and $ex.Contains('NewScheme') -and $ex['NewScheme']) {
                    $savedUltimate = [string]$ex['NewScheme']
                }
            }
        } catch { }

        $active = ''
        $ultimateFound = $false
        $ultimateGuid = ''
        $text = ''
        try { $text = (powercfg /list 2>$null) -join "`n" } catch { $text = '' }
        foreach ($line in ($text -split "`r?`n")) {
            $match = [regex]::Match($line, '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')
            if (-not $match.Success) { continue }
            $guid = $match.Value
            if ($line -match '\*\s*$') { $active = $guid }
            if ($guid -ieq $ultimateTemplate -or ($savedUltimate -and $guid -ieq $savedUltimate) -or ($line -match '(?i)Ultimate Performance|Prestazioni eccellenti|Desempenho M|Maximo desempenho|M.ximo rendimiento|Ultimative Leistung|Performances optimales')) {
                $ultimateFound = $true
                if (-not $ultimateGuid -or ($line -match '\*\s*$')) { $ultimateGuid = $guid }
            }
        }
        return @{ Active = $active; UltimatePresent = $ultimateFound; UltimateGuid = $ultimateGuid }
    }
}

function Get-SIDeviceGuardState {
    <#
    .SYNOPSIS
        The virtualisation based security state, read only once.

    .DESCRIPTION
        -1 means "not known", 0 is off, 1 is enabled but not running and 2 is
        running. The WMI class is only asked when the registry says there is
        something to ask about.
    #>
    return Get-SICachedValue -Key 'DeviceGuard' -Producer {
        $vbsValue = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard' -Name 'EnableVirtualizationBasedSecurity'
        $vbsOn = ($vbsValue.Exists -and [int]$vbsValue.Value -eq 1)
        if (-not $vbsOn) { return 0 }
        try {
            $guard = Get-CimInstance -Namespace 'root\Microsoft\Windows\DeviceGuard' -ClassName Win32_DeviceGuard -ErrorAction Stop
            return [int]$guard.VirtualizationBasedSecurityStatus
        } catch {
            return -1
        }
    }
}

function Get-SIAccessHotkeyFlags {
    <#
    .SYNOPSIS
        The flags of StickyKeys, FilterKeys and ToggleKeys as Windows saves
        them for this user (-1 when a value is missing). Bit 4 is the
        shortcut (HOTKEYACTIVE). Only the registry is read: fast at start.
    #>
    $out = [ordered]@{}
    foreach ($pair in @(@('Sticky', 'StickyKeys'), @('Filter', 'Keyboard Response'), @('Toggle', 'ToggleKeys'))) {
        $value = Get-SIRegistryValue -Path ('HKCU:\Control Panel\Accessibility\' + $pair[1]) -Name 'Flags'
        $flags = -1
        $number = 0
        if ($value.Exists -and [int]::TryParse([string]$value.Value, [ref]$number)) { $flags = $number }
        $out[$pair[0]] = $flags
    }
    return $out
}

function Set-SIAccessHotkey {
    <#
    .SYNOPSIS
        Switches the shortcut of StickyKeys (SHIFT five times), FilterKeys
        (RIGHT SHIFT eight seconds) or ToggleKeys (NUM LOCK held) on or off
        with SystemParametersInfo, the way the Settings app does. Only the
        HOTKEYACTIVE bit changes, the feature itself is left as it is.
    #>
    param(
        [Parameter(Mandatory = $true)][ValidateSet('Sticky', 'Filter', 'Toggle')][string]$Which,
        [Parameter(Mandatory = $true)][bool]$On
    )
    if (-not ('SIAccessKeys' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class SIAccessKeys {
    [StructLayout(LayoutKind.Sequential)] public struct SK { public uint cbSize; public uint dwFlags; }
    [StructLayout(LayoutKind.Sequential)] public struct FK { public uint cbSize; public uint dwFlags; public uint iWaitMSec; public uint iDelayMSec; public uint iRepeatMSec; public uint iBounceMSec; }
    [DllImport("user32.dll", SetLastError = true)] static extern bool SystemParametersInfo(uint action, uint param, ref SK value, uint winIni);
    [DllImport("user32.dll", SetLastError = true)] static extern bool SystemParametersInfo(uint action, uint param, ref FK value, uint winIni);
    // SPI_GET/SETSTICKYKEYS 0x3A/0x3B, SPI_GET/SETFILTERKEYS 0x32/0x33, SPI_GET/SETTOGGLEKEYS 0x34/0x35
    // 3 = SPIF_UPDATEINIFILE | SPIF_SENDCHANGE: saved for the user and used at once
    public static bool SetHotkey(int which, bool on) {
        const uint hot = 4;
        if (which == 1) {
            FK f = new FK(); f.cbSize = (uint)Marshal.SizeOf(typeof(FK));
            if (!SystemParametersInfo(0x32, f.cbSize, ref f, 0)) return false;
            f.dwFlags = on ? (f.dwFlags | hot) : (f.dwFlags & ~hot);
            return SystemParametersInfo(0x33, f.cbSize, ref f, 3);
        }
        SK s = new SK(); s.cbSize = (uint)Marshal.SizeOf(typeof(SK));
        uint get = which == 0 ? 0x3Au : 0x34u;
        if (!SystemParametersInfo(get, s.cbSize, ref s, 0)) return false;
        s.dwFlags = on ? (s.dwFlags | hot) : (s.dwFlags & ~hot);
        return SystemParametersInfo(get + 1, s.cbSize, ref s, 3);
    }
}
'@
    }
    $index = @{ Sticky = 0; Filter = 1; Toggle = 2 }[$Which]
    if (-not [SIAccessKeys]::SetHotkey($index, $On)) {
        throw "SystemParametersInfo refused the $Which keys shortcut"
    }
}

function Sync-SIUserParams {
    <#
    .SYNOPSIS
        Tells Windows the mouse acceleration (SPI_SETMOUSE), the keyboard
        delay (SPI_SETKEYBOARDDELAY), the window contents while dragging
        (SPI_SETDRAGFULLWINDOWS), the menu delay (SPI_SETMENUSHOWDELAY) and
        the minimize/maximize animation (SPI_SETANIMATION) that are now in
        the registry, so they work at once instead of after the next sign-in. Only SPIF_SENDCHANGE
        is used: the registry already holds the values with the Windows type.
    #>
    if (-not ('SIInputParams' -as [type])) {
        Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class SIInputParams {
    [DllImport("user32.dll", SetLastError = true)] static extern bool SystemParametersInfo(uint action, uint param, int[] value, uint winIni);
    [DllImport("user32.dll", SetLastError = true)] static extern bool SystemParametersInfo(uint action, uint param, IntPtr value, uint winIni);
    // SPI_SETMOUSE 0x0004: threshold 1, threshold 2, acceleration. SPI_SETKEYBOARDDELAY 0x0017: 0..3. 2 = SPIF_SENDCHANGE
    public static bool SetMouse(int t1, int t2, int speed) { return SystemParametersInfo(0x0004, 0, new int[] { t1, t2, speed }, 2); }
    public static bool SetKeyboardDelay(uint delay) { return SystemParametersInfo(0x0017, delay, IntPtr.Zero, 2); }
    // SPI_SETDRAGFULLWINDOWS 0x0025, SPI_SETMENUSHOWDELAY 0x006B, SPI_SETANIMATION 0x0049 (ANIMATIONINFO: cbSize, iMinAnimate)
    public static bool SetDragFull(bool on) { return SystemParametersInfo(0x0025, on ? 1u : 0u, IntPtr.Zero, 2); }
    public static bool SetMenuDelay(uint ms) { return SystemParametersInfo(0x006B, ms, IntPtr.Zero, 2); }
    public static bool SetMinAnimate(bool on) { return SystemParametersInfo(0x0049, 8, new int[] { 8, on ? 1 : 0 }, 2); }
}
'@
    }
    $m = 'HKCU:\Control Panel\Mouse'
    $v = @('MouseThreshold1', 'MouseThreshold2', 'MouseSpeed' | ForEach-Object { (Get-SIRegistryValue -Path $m -Name $_).Value })
    $n = @($v | Where-Object { "$_" -match '^\d+$' })
    if ($n.Count -eq 3) {
        if (-not [SIInputParams]::SetMouse([int]"$($v[0])", [int]"$($v[1])", [int]"$($v[2])")) { throw 'SystemParametersInfo refused the mouse values' }
    }
    $d = (Get-SIRegistryValue -Path 'HKCU:\Control Panel\Keyboard' -Name 'KeyboardDelay').Value
    if ("$d" -match '^[0-3]$') {
        if (-not [SIInputParams]::SetKeyboardDelay([uint32]"$d")) { throw 'SystemParametersInfo refused the keyboard delay' }
    }
    $desk = 'HKCU:\Control Panel\Desktop'
    $drag = (Get-SIRegistryValue -Path $desk -Name 'DragFullWindows').Value
    if ("$drag" -match '^[01]$') { [void][SIInputParams]::SetDragFull("$drag" -eq '1') }
    $menu = (Get-SIRegistryValue -Path $desk -Name 'MenuShowDelay').Value
    if ("$menu" -match '^\d{1,5}$') { [void][SIInputParams]::SetMenuDelay([uint32]"$menu") }
    $anim = (Get-SIRegistryValue -Path ($desk + '\WindowMetrics') -Name 'MinAnimate').Value
    if ("$anim" -match '^[01]$') { [void][SIInputParams]::SetMinAnimate("$anim" -eq '1') }
}

function Repair-SIControlPanelTypes {
    <#
    .SYNOPSIS
        SIGAME 2026.11.28.14 and older wrote the mouse acceleration values and
        the keyboard delay as DWord. Windows keeps them as text (REG_SZ), so a
        DWord one is written again as text with the same number. Four reads at
        start, nothing is written when the type is already right.
    #>
    foreach ($pair in @(
            @('HKCU:\Control Panel\Mouse', 'MouseSpeed'),
            @('HKCU:\Control Panel\Mouse', 'MouseThreshold1'),
            @('HKCU:\Control Panel\Mouse', 'MouseThreshold2'),
            @('HKCU:\Control Panel\Keyboard', 'KeyboardDelay'))) {
        $read = Get-SIRegistryValue -Path $pair[0] -Name $pair[1]
        if ($read.Exists -and $read.Kind -eq 'DWord') {
            Set-SIRegistryValue -Path $pair[0] -Name $pair[1] -Type 'String' -Value ([string]$read.Value)
            Write-SILog -Component 'Registry' -Message "$($pair[0])\$($pair[1]) written again as text (REG_SZ), value $($read.Value)"
        }
    }
}

function Get-SIPowerIndex {
    <#
    .SYNOPSIS
        One setting of the active power plan: Scheme GUID, AC and DC index
        (-1 when Windows does not have it). /qh also shows hidden settings.
        powercfg prints its labels in the Windows language, so only the GUID
        and the two hex values at the end are read. Cached under -Key.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$PowerSub,
        [Parameter(Mandatory = $true)][string]$PowerSetting,
        [Parameter(Mandatory = $true)][string]$Key
    )
    return Get-SICachedValue -Key $Key -Producer {
        $out = [ordered]@{ Scheme = ''; AC = -1; DC = -1 }
        try {
            $lines = @(powercfg /qh SCHEME_CURRENT $PowerSub $PowerSetting 2>$null)
            $m = [regex]::Match(($lines -join "`n"), '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')
            if ($m.Success) { $out.Scheme = $m.Value }
            $hex = @($lines | ForEach-Object { $x = [regex]::Match([string]$_, ':\s*0x([0-9a-fA-F]{8})\s*$'); if ($x.Success) { [Convert]::ToInt32($x.Groups[1].Value, 16) } })
            if ($hex.Count -ge 2) { $out.AC = $hex[$hex.Count - 2]; $out.DC = $hex[$hex.Count - 1] }
        } catch { }
        return $out
    }
}

function Set-SIPowerIndex {
    <#
    .SYNOPSIS
        Writes one setting of a power plan (AC and DC) and, when that plan is
        the active one, makes Windows use it at once.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Scheme,
        [Parameter(Mandatory = $true)][string]$PowerSub,
        [Parameter(Mandatory = $true)][string]$PowerSetting,
        [Parameter(Mandatory = $true)][int]$AC,
        [Parameter(Mandatory = $true)][int]$DC,
        [string[]]$Keys = @()
    )
    (powercfg /setacvalueindex $Scheme $PowerSub $PowerSetting $AC) | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "powercfg could not set $PowerSetting on mains (exit code $LASTEXITCODE)." }
    (powercfg /setdcvalueindex $Scheme $PowerSub $PowerSetting $DC) | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "powercfg could not set $PowerSetting on battery (exit code $LASTEXITCODE)." }
    $active = [regex]::Match(((powercfg /getactivescheme 2>$null) -join ' '), '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}').Value
    if ($active -and $active -ieq $Scheme) { (powercfg /setactive $Scheme) | Out-Null }
    if ($Keys.Count -gt 0) { Clear-SICache -Keys $Keys }
}

function Get-SIAspmIndex {
    <#
    .SYNOPSIS
        The PCI Express Link State Power Management value (ASPM) of the
        active power plan: Scheme GUID, AC and DC index (-1 when unknown).
        powercfg prints its labels in the Windows language, so only the GUID
        and the two hex values at the end are read. Cached: one call a session.
    #>
    return Get-SICachedValue -Key 'AspmIndex' -Producer {
        $out = [ordered]@{ Scheme = ''; AC = -1; DC = -1 }
        try {
            $lines = @(powercfg /q SCHEME_CURRENT SUB_PCIEXPRESS ASPM 2>$null)
            $m = [regex]::Match(($lines -join "`n"), '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')
            if ($m.Success) { $out.Scheme = $m.Value }
            $hex = @($lines | ForEach-Object { $x = [regex]::Match([string]$_, ':\s*0x([0-9a-fA-F]{8})\s*$'); if ($x.Success) { [Convert]::ToInt32($x.Groups[1].Value, 16) } })
            if ($hex.Count -ge 2) { $out.AC = $hex[$hex.Count - 2]; $out.DC = $hex[$hex.Count - 1] }
        } catch { }
        return $out
    }
}

function Set-SIAspmIndex {
    <#
    .SYNOPSIS
        Writes the ASPM value of a power plan (AC and DC) and, when that plan
        is the active one, makes Windows use it at once.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$Scheme,
        [Parameter(Mandatory = $true)][int]$AC,
        [Parameter(Mandatory = $true)][int]$DC
    )
    (powercfg /setacvalueindex $Scheme SUB_PCIEXPRESS ASPM $AC) | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "powercfg could not set the PCIe AC value (exit code $LASTEXITCODE)." }
    (powercfg /setdcvalueindex $Scheme SUB_PCIEXPRESS ASPM $DC) | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "powercfg could not set the PCIe DC value (exit code $LASTEXITCODE)." }
    $active = [regex]::Match(((powercfg /getactivescheme 2>$null) -join ' '), '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}').Value
    if ($active -and $active -ieq $Scheme) { (powercfg /setactive $Scheme) | Out-Null }
    Clear-SICache -Keys @('AspmIndex')
}

function Get-SITweakTable {
    if ($script:SITweakTableCache) { return $script:SITweakTableCache }

    $tweaks = @()

    # ---------------------------------------------------------------- Game Mode
    $tweaks += @{
        Id          = 'GameMode'
        Name        = 'Game Mode'
        Description = 'Windows prioritises the running game and frees resources for it.'
        Source      = 'WinUtil: WPFToggleGameMode'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Game Mode is ON'
        OffText     = 'Game Mode is OFF'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\GameBar'; Name = 'AllowAutoGameMode';   Type = 'DWord'; Value = 1 }
            @{ Path = 'HKCU:\Software\Microsoft\GameBar'; Name = 'AutoGameModeEnabled'; Type = 'DWord'; Value = 1 }
        )
    }

    # ------------------------------------------------------- Mouse acceleration
    $tweaks += @{
        Id          = 'MouseAcceleration'
        Name        = 'Mouse acceleration'
        Description = 'Turns mouse acceleration OFF, so the pointer never overshoots the target.'
        Source      = 'WinUtil: WPFToggleMouseAcceleration (inverted: we switch acceleration off)'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Acceleration is OFF'
        OffText     = 'Acceleration is ON'
        Registry    = @(
            @{ Path = 'HKCU:\Control Panel\Mouse'; Name = 'MouseSpeed';      Type = 'String'; Value = '0' }
            @{ Path = 'HKCU:\Control Panel\Mouse'; Name = 'MouseThreshold1'; Type = 'String'; Value = '0' }
            @{ Path = 'HKCU:\Control Panel\Mouse'; Name = 'MouseThreshold2'; Type = 'String'; Value = '0' }
        )
        ApplyScript = { Sync-SIUserParams }
        UndoScript  = { param($Extra) Sync-SIUserParams }
    }

    # ---------------------------------------------------------- Background apps
    $tweaks += @{
        Id          = 'BackgroundApps'
        Name        = 'Background apps'
        Description = 'Stops Microsoft Store apps from running in the background.'
        Source      = 'WinUtil: WPFTweaksDisableBGapps'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Background apps are OFF'
        OffText     = 'Background apps are allowed'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications'; Name = 'GlobalUserDisabled'; Type = 'DWord'; Value = 1 }
        )
    }

    # ------------------------------------------------------------ Visual effects
    $tweaks += @{
        Id          = 'VisualEffects'
        Name        = 'Visual effects'
        Description = 'Sets the visual effects to the best performance profile.'
        Source      = 'WinUtil: WPFTweaksDisplay'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Best performance is set'
        OffText     = 'Not set to best performance'
        Registry    = @(
            @{ Path = 'HKCU:\Control Panel\Desktop'; Name = 'DragFullWindows'; Type = 'String'; Value = '0' }
            @{ Path = 'HKCU:\Control Panel\Desktop'; Name = 'MenuShowDelay';  Type = 'String'; Value = '200' }
            @{ Path = 'HKCU:\Control Panel\Desktop\WindowMetrics'; Name = 'MinAnimate'; Type = 'String'; Value = '0' }
            @{ Path = 'HKCU:\Control Panel\Keyboard'; Name = 'KeyboardDelay'; Type = 'String'; Value = '0' }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; Name = 'ListviewAlphaSelect'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; Name = 'ListviewShadow';      Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; Name = 'TaskbarAnimations';   Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects'; Name = 'VisualFXSetting'; Type = 'DWord'; Value = 3 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\DWM'; Name = 'EnableAeroPeek'; Type = 'DWord'; Value = 0 }
            # The taskbar icons (TaskbarMn) and the task view button
            # (ShowTaskViewButton) are NOT part of SIGAME: they are not
            # written and they are not undone.
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Search'; Name = 'SearchboxTaskbarMode'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Control Panel\Desktop'; Name = 'UserPreferencesMask'; Type = 'Binary'; Value = [byte[]](144, 18, 3, 128, 16, 0, 0, 0) }
        )
        ApplyScript = { Sync-SIUserParams }
        UndoScript  = { param($Extra) Sync-SIUserParams }
    }

    # ------------------------------------------------------ Delivery optimization
    $tweaks += @{
        Id          = 'DeliveryOptimization'
        Name        = 'Delivery Optimization'
        Description = 'Stops Windows from using your bandwidth to send updates to other PCs.'
        Source      = 'WinUtil: WPFTweaksDeliveryOptimization'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Delivery Optimization is OFF'
        OffText     = 'Delivery Optimization is allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization'; Name = 'DODownloadMode'; Type = 'DWord'; Value = 0 }
        )
        # DoSvc is a protected service: since Windows 10 1709 Windows itself
        # owns its start type and says "access denied" when somebody tries to
        # change it. The policy above is what really switches Delivery
        # Optimization off, so the service is optional: it is skipped when
        # Windows refuses it and it is not counted in the state.
        Services    = @(
            @{ Name = 'DoSvc'; StartupType = 'Disabled'; Optional = $true }
        )
    }

    # ----------------------------------------------------------------- Telemetry
    $tweaks += @{
        Id          = 'Telemetry'
        Name        = 'Telemetry'
        Description = 'Disables Microsoft telemetry, the error reporting service and the advertising id.'
        Source      = 'WinUtil: WPFTweaksTelemetry'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Telemetry is reduced'
        OffText     = 'Telemetry is not reduced'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo'; Name = 'Enabled'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy'; Name = 'TailoredExperiencesWithDiagnosticDataEnabled'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Speech_OneCore\Settings\OnlineSpeechPrivacy'; Name = 'HasAccepted'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Input\TIPC'; Name = 'Enabled'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\InputPersonalization'; Name = 'RestrictImplicitInkCollection'; Type = 'DWord'; Value = 1 }
            @{ Path = 'HKCU:\Software\Microsoft\InputPersonalization'; Name = 'RestrictImplicitTextCollection'; Type = 'DWord'; Value = 1 }
            @{ Path = 'HKCU:\Software\Microsoft\InputPersonalization\TrainedDataStore'; Name = 'HarvestContacts'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Personalization\Settings'; Name = 'AcceptedPrivacyPolicy'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection'; Name = 'AllowTelemetry'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; Name = 'Start_TrackProgs'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'PublishUserActivities'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKCU:\Software\Microsoft\Siuf\Rules'; Name = 'NumberOfSIUFInPeriod'; Type = 'DWord'; Value = 0 }
        )
        Services    = @(
            @{ Name = 'DiagTrack'; StartupType = 'Disabled' }
            @{ Name = 'WerSvc';    StartupType = 'Disabled' }
        )
    }

    # ------------------------------------------------------------ Activity history
    $tweaks += @{
        Id          = 'ActivityHistory'
        Name        = 'Activity history'
        Description = 'Stops Windows from publishing or uploading your activities.'
        Source      = 'WinUtil: WPFTweaksActivity'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'Activity history is OFF'
        OffText     = 'Activity history is ON'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableActivityFeed';    Type = 'DWord'; Value = 1 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'PublishUserActivities'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'UploadUserActivities';  Type = 'DWord'; Value = 0 }
        )
    }

    # ------------------------------------------------------- Multiplane overlay
    $tweaks += @{
        Id          = 'MultiplaneOverlay'
        Name        = 'Multiplane Overlay'
        Description = 'Some video cards misbehave with the Windows overlay. Pick how MPO should behave.'
        Source      = 'WinUtil: WPFMultiplaneOverlay (SIGAME adds the missing undo)'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        Options     = @('Enabled', 'Disabled (Compatibility)', 'Fully Disabled')
        GamingOption = 'Disabled (Compatibility)'
        OnText      = 'Multiplane Overlay is disabled'
        OffText     = 'Multiplane Overlay is in the default Windows mode'
        DetectOption = {
            $overlay = Get-SIRegistryValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm' -Name 'OverlayTestMode'
            $disable = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'DisableOverlays'
            $overlayValue = if ($overlay.Exists) { [int]$overlay.Value } else { 0 }
            $disableValue = if ($disable.Exists) { [int]$disable.Value } else { 0 }
            if ($overlayValue -eq 5 -and $disableValue -eq 1) { return 'Fully Disabled' }
            if ($overlayValue -eq 5) { return 'Disabled (Compatibility)' }
            return 'Enabled'
        }
        RegistryScript = {
            param($option)
            switch ($option) {
                'Fully Disabled' {
                    return @(
                        @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm'; Name = 'OverlayTestMode'; Type = 'DWord'; Value = 5 }
                        @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; Name = 'DisableOverlays'; Type = 'DWord'; Value = 1 }
                    )
                }
                'Disabled (Compatibility)' {
                    return @(
                        @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm'; Name = 'OverlayTestMode'; Type = 'DWord'; Value = 5 }
                        @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; Name = 'DisableOverlays'; Type = 'DWord'; Remove = $true }
                    )
                }
                default {
                    return @(
                        @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm'; Name = 'OverlayTestMode'; Type = 'DWord'; Remove = $true }
                        @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; Name = 'DisableOverlays'; Type = 'DWord'; Remove = $true }
                    )
                }
            }
        }
        StateScript = {
            param($option)
            $overlay = Get-SIRegistryValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows\Dwm' -Name 'OverlayTestMode'
            $disable = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'DisableOverlays'
            $overlayValue = if ($overlay.Exists) { [int]$overlay.Value } else { 0 }
            $disableValue = if ($disable.Exists) { [int]$disable.Value } else { 0 }

            if ($overlayValue -eq 5 -and $disableValue -eq 1) { $current = 'Fully Disabled' }
            elseif ($overlayValue -eq 5) { $current = 'Disabled (Compatibility)' }
            elseif ($overlayValue -eq 0 -and $disableValue -eq 0) { $current = 'Enabled' }
            else { $current = "custom (OverlayTestMode=$overlayValue, DisableOverlays=$disableValue)" }

            if ($current -eq $option) {
                return @{ Status = 'Applied'; Text = "Multiplane Overlay: $current" }
            }
            return @{ Status = 'NotApplied'; Text = "Multiplane Overlay: $current" }
        }
    }

    # ------------------------------------------------------------------ Widgets
    $tweaks += @{
        Id          = 'Widgets'
        Name        = 'Widgets'
        Description = 'Removes the Widgets panel from the taskbar. Undo puts it back.'
        Source      = 'WinUtil: WPFTweaksWidget (SIGAME adds the missing undo)'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        CacheKeys   = @('WidgetsAppx')
        OnText      = 'Widgets are removed'
        OffText     = 'Widgets are installed'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; Name = 'TaskbarDa'; Type = 'DWord'; Value = 0 }
        )
        # The Widgets panel was introduced with Windows 11. On Windows 10
        # there is nothing to remove and the key that hides the panel is
        # closed to the program, so the whole tweak is "not available" there
        # instead of failing.
        AvailabilityScript = {
            param($option)
            if ((Get-SIWindowsBuild) -lt 22000) {
                return ('not available on ' + (Get-SIWindowsFamily) + ': the Widgets panel only exists on Windows 11')
            }
            return ''
        }
        StateScript = {
            param($option)
            if (Get-SIWidgetsInstalled) {
                return @{ Status = 'NotApplied'; Text = 'Widgets are installed'; Details = 'The Widgets panel is still on the taskbar.' }
            }
            # The panel is not there. Either SIGAME removed it, or it was
            # never installed on this computer.
            $removedBySIGame = $false
            try {
                # The backup that is in memory is the one the engine keeps up
                # to date. The cached copy never expires, so it could show a
                # backup of a start from hours ago, with the Widgets panel
                # still in it, and the row would say "not available" when
                # SIGAME had removed the panel.
                $backup = $script:SIBackup
                if (-not $backup) { $backup = Get-SIBackup; $script:SIBackup = $backup }
                if ($backup -and $backup.Contains('Tweaks') -and $backup.Tweaks.Contains('Widgets')) {
                    $known = $backup.Tweaks['Widgets']
                    if ($known.Contains('Extra')) {
                        $extra = $known['Extra']
                        if ($extra -and $extra.Contains('RemovedPackages') -and (@($extra['RemovedPackages'])).Count -gt 0) {
                            $removedBySIGame = $true
                        }
                    }
                }
            } catch { }
            if ($removedBySIGame) {
                return @{ Status = 'Applied'; Text = 'Widgets are removed'; Details = 'SIGAME removed the Widgets panel.' }
            }
            return @{ Status = 'NotAvailable'; Text = 'Not available: the Widgets panel is not installed on this computer'; Details = 'There is nothing to remove.' }
        }
        ApplyScript = {
            $removed = @()
            Get-Process -ErrorAction SilentlyContinue |
                Where-Object { $_.ProcessName -like '*Widget*' } |
                Stop-Process -Force -ErrorAction SilentlyContinue

            foreach ($package in (Get-SIGameBarCapturePackages)) {
                $installed = Get-AppxPackage -AllUsers -Name $package -ErrorAction SilentlyContinue
                if (-not $installed) { $installed = Get-AppxPackage -Name $package -ErrorAction SilentlyContinue }
                foreach ($pkg in $installed) {
                    try {
                        Remove-AppxPackage -Package $pkg.PackageFullName -AllUsers -ErrorAction Stop
                        $removed += $package
                        Write-SILog -Component 'AppX' -Message "Removed $package."
                    } catch {
                        Write-SILog -Level 'WARN' -Component 'AppX' -Message "Could not remove $package : $($_.Exception.Message)"
                    }
                    # The window is pumped, so that it stays alive while the
                    # packages are removed.
                    Invoke-SIUIPump
                }
            }
            return @{ RemovedPackages = $removed }
        }
        UndoScript = {
            param($Extra)
            $packages = @()
            if ($Extra -and $Extra.Contains('RemovedPackages')) { $packages = @($Extra.RemovedPackages) }
            if ($packages.Count -eq 0) { $packages = Get-SIGameBarCapturePackages }

            foreach ($package in $packages) {
                $registered = $false
                $provisioned = Get-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue |
                    Where-Object { $_.DisplayName -eq $package } | Select-Object -First 1
                if ($provisioned) {
                    $manifest = Join-Path $provisioned.InstallLocation 'AppXManifest.xml'
                    if (Test-Path -LiteralPath $manifest) {
                        try {
                            Add-AppxPackage -DisableDevelopmentMode -Register $manifest -ErrorAction Stop
                            $registered = $true
                            Write-SILog -Component 'AppX' -Message "Re-registered $package from the provisioned package."
                        } catch {
                            Write-SILog -Level 'WARN' -Component 'AppX' -Message "Could not re-register $package : $($_.Exception.Message)"
                        }
                    }
                }
                if (-not $registered) {
                    $installed = Get-AppxPackage -AllUsers -Name $package -ErrorAction SilentlyContinue
                    if (-not $installed) { $installed = Get-AppxPackage -Name $package -ErrorAction SilentlyContinue }
                    foreach ($pkg in $installed) {
                        $manifest = Join-Path $pkg.InstallLocation 'AppXManifest.xml'
                        if (Test-Path -LiteralPath $manifest) {
                            try {
                                Add-AppxPackage -DisableDevelopmentMode -Register $manifest -ErrorAction Stop
                                Write-SILog -Component 'AppX' -Message "Re-registered $package."
                            } catch {
                                Write-SILog -Level 'WARN' -Component 'AppX' -Message "Could not re-register $package : $($_.Exception.Message)"
                            }
                        }
                    }
                }
            }
        }
    }

    # --------------------------------------------------------------- Windows AI
    $tweaks += @{
        Id          = 'WindowsAI'
        Name        = 'Windows AI / Recall'
        Description = 'Hides the AI settings, disables the Recall feature and the AI services.'
        Source      = 'WinUtil: WPFTweaksWindowsAI (SIGAME adds the missing undo)'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'AI features are switched off'
        OffText     = 'AI features are still enabled'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'SettingsPageVisibility'; Type = 'String'; Value = 'hide:aicomponents' }
            @{ Path = 'HKLM:\SOFTWARE\Policies\WindowsNotepad'; Name = 'DisableAIFeatures'; Type = 'DWord'; Value = 1 }
        )
        Services    = @(
            # The AI service only exists on Windows 11 24H2 and newer. It is
            # optional, so that a Windows version without it is not an error.
            @{ Name = 'WSAIFabricSvc'; StartupType = 'Disabled'; Optional = $true }
        )
        # The AI settings page, the Recall feature and the AI service do not
        # exist before Windows 11 24H2 (build 26100). On those Windows
        # versions the tweak is "not available" and nothing is changed.
        AvailabilityScript = {
            param($option)
            $build = Get-SIWindowsBuild
            if ($build -lt 22000) {
                return ('not available on ' + (Get-SIWindowsFamily) + ': there is no AI settings page, no Recall and no AI service')
            }
            if ($build -lt 26100) {
                return ('not available on this Windows version: the AI settings page, Recall and the AI service need Windows 11 24H2 (build 26100) or newer')
            }
            return ''
        }
        StateScript = {
            param($option)
            $hidden = Get-SIRegistryValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer' -Name 'SettingsPageVisibility'
            $hiddenValue = if ($hidden.Exists) { [string]$hidden.Value } else { '' }
            $recall = Get-SIRecallState

            if ($hiddenValue -like '*hide:aicomponents*') {
                return @{ Status = 'Applied'; Text = "AI settings hidden, Recall: $recall" }
            }
            return @{ Status = 'NotApplied'; Text = "AI settings visible, Recall: $recall" }
        }
        SnapshotScript = {
            $recallEnabled = $false
            $recallFound = $false
            if ((Get-SIWindowsBuild) -ge 26100) {
                try {
                    $feature = Get-WindowsOptionalFeature -Online -FeatureName 'Recall' -ErrorAction Stop
                    $recallFound = $true
                    $recallEnabled = ($feature.State -eq 'Enabled')
                } catch { }
            }
            return @{ RecallFound = $recallFound; RecallEnabled = $recallEnabled }
        }
        ApplyScript = {
            if ((Get-SIWindowsBuild) -ge 26100) {
                try {
                    $feature = Get-WindowsOptionalFeature -Online -FeatureName 'Recall' -ErrorAction Stop
                    if ($feature.State -eq 'Enabled') {
                        Disable-WindowsOptionalFeature -Online -FeatureName 'Recall' -NoRestart -ErrorAction Stop | Out-Null
                        Write-SILog -Component 'Feature' -Message 'Disabled the Recall optional feature.'
                    }
                } catch {
                    Write-SILog -Level 'WARN' -Component 'Feature' -Message "Recall feature not changed: $($_.Exception.Message)"
                }
            }

            $removed = @()
            foreach ($pattern in @('MicrosoftWindows.Client.CoreAI', '*Copilot*')) {
                $packages = Get-AppxPackage -AllUsers -Name $pattern -ErrorAction SilentlyContinue
                if (-not $packages) { $packages = Get-AppxPackage -Name $pattern -ErrorAction SilentlyContinue }
                foreach ($pkg in $packages) {
                    try {
                        Remove-AppxPackage -Package $pkg.PackageFullName -AllUsers -ErrorAction Stop
                        $removed += $pkg.PackageFullName
                        Write-SILog -Component 'AppX' -Message "Removed $($pkg.PackageFullName)."
                    } catch {
                        Write-SILog -Level 'WARN' -Component 'AppX' -Message "Could not remove $($pkg.PackageFullName) : $($_.Exception.Message)"
                    }
                    # The window is pumped, so that it stays alive while the
                    # packages are removed.
                    Invoke-SIUIPump
                }
            }
            return @{ RemovedPackages = $removed }
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('RecallFound') -and $Extra.RecallFound -and $Extra.RecallEnabled) {
                try {
                    Enable-WindowsOptionalFeature -Online -FeatureName 'Recall' -NoRestart -ErrorAction Stop | Out-Null
                    Write-SILog -Component 'Feature' -Message 'Re-enabled the Recall optional feature.'
                } catch {
                    Write-SILog -Level 'WARN' -Component 'Feature' -Message "Could not re-enable Recall: $($_.Exception.Message)"
                }
            }
            $packages = @()
            if ($Extra -and $Extra.Contains('RemovedPackages')) { $packages = @($Extra.RemovedPackages) }
            foreach ($fullName in $packages) {
                # The full name carries the version, so the package is looked up by
                # comparing the whole name and not with the -Name filter.
                $installed = Get-AppxPackage -AllUsers -ErrorAction SilentlyContinue |
                    Where-Object { $_.PackageFullName -eq $fullName }
                if (-not $installed) {
                    $installed = Get-AppxPackage -ErrorAction SilentlyContinue |
                        Where-Object { $_.PackageFullName -eq $fullName }
                }
                foreach ($pkg in $installed) {
                    $manifest = Join-Path $pkg.InstallLocation 'AppXManifest.xml'
                    if (Test-Path -LiteralPath $manifest) {
                        try {
                            Add-AppxPackage -DisableDevelopmentMode -Register $manifest -ErrorAction Stop
                            Write-SILog -Component 'AppX' -Message "Re-registered $fullName."
                        } catch {
                            Write-SILog -Level 'WARN' -Component 'AppX' -Message "Could not re-register $fullName : $($_.Exception.Message)"
                        }
                    }
                }
            }
        }
    }

    # ---------------------------------------------------- Ultimate performance
    $tweaks += @{
        Id          = 'UltimatePerformance'
        Name        = 'Ultimate Performance'
        Description = 'Adds and activates the Ultimate Performance power plan. Skipped on laptops.'
        Source      = 'WinUtil: WPFAddUltPerf (SIGAME adds the missing undo)'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        CacheKeys   = @('PowerSchemes', 'AspmIndex')
        OnText      = 'Ultimate Performance is available'
        OffText     = 'Ultimate Performance is not installed'
        StateScript = {
            param($option)
            $info = Get-SIPowerSchemeInfo
            if ($info.UltimatePresent) {
                if ($info.UltimateGuid -and ($info.Active -ieq $info.UltimateGuid)) {
                    return @{ Status = 'Applied'; Text = 'Ultimate Performance is installed and active' }
                }
                return @{ Status = 'NotApplied'; Text = 'Ultimate Performance is installed but not active' }
            }
            return @{ Status = 'NotApplied'; Text = 'Ultimate Performance is not installed' }
        }
        SnapshotScript = {
            $info = Get-SIPowerSchemeInfo
            return @{ PreviousScheme = $info.Active }
        }
        ApplyScript = {
            $info = Get-SIPowerSchemeInfo
            $guid = 'e9a42b02-d5df-448d-aa00-03f14749eb61'
            $created = $false
            if ($info.UltimatePresent -and $info.UltimateGuid) {
                $guid = $info.UltimateGuid
            } else {
                $output = (powercfg /duplicatescheme $guid) -join "`n"
                $new = ([regex]::Match($output, '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}')).Value
                if (-not $new) { throw 'powercfg did not report a new scheme GUID.' }
                $guid = $new
                $created = $true
            }
            (powercfg /setactive $guid) | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "powercfg could not activate the new scheme (exit code $LASTEXITCODE)." }
            Write-SILog -Component 'Power' -Message "Activated the Ultimate Performance plan $guid."
            if ($created) { return @{ NewScheme = $guid } }
            # The plan was already on the machine, so it must not be deleted on undo.
            return @{ NewScheme = '' }
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('NewScheme') -and $Extra.NewScheme) {
                (powercfg /delete $Extra.NewScheme) | Out-Null
            }
            if ($Extra -and $Extra.Contains('PreviousScheme') -and $Extra.PreviousScheme) {
                (powercfg /setactive $Extra.PreviousScheme) | Out-Null
                Write-SILog -Component 'Power' -Message "Restored the previous power plan $($Extra.PreviousScheme)."
            }
        }
    }

    # --------------------------------------------- Game Bar background capture
    $tweaks += @{
        Id          = 'GameDVR'
        Name        = 'Game Bar capture'
        Description = 'Turns the Game Bar background recording off, so the game is not recorded behind the scenes.'
        Source      = 'New for 2026 (not in WinUtil) - Microsoft: support.microsoft.com/windows/record-with-game-bar'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        Options     = @('Background capture OFF', 'Background capture ON')
        GamingOption = 'Background capture OFF'
        OnText      = 'Background capture is OFF'
        OffText     = 'Background capture is ON'
        DetectOption = {
            $capture = Get-SIRegistryValue -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR' -Name 'AppCaptureEnabled'
            if ($capture.Exists -and [int]$capture.Value -eq 0) { return 'Background capture OFF' }
            return 'Background capture ON'
        }
        RegistryScript = {
            param($option)
            if ($option -eq 'Background capture ON') {
                return @(
                    @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Name = 'AppCaptureEnabled'; Type = 'DWord'; Value = 1 }
                    @{ Path = 'HKCU:\System\GameConfigStore'; Name = 'GameDVR_Enabled'; Type = 'DWord'; Value = 1 }
                )
            }
            return @(
                @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Name = 'AppCaptureEnabled'; Type = 'DWord'; Value = 0 }
                @{ Path = 'HKCU:\System\GameConfigStore'; Name = 'GameDVR_Enabled'; Type = 'DWord'; Value = 0 }
            )
        }
    }

    # ------------------------------------------- Hardware accelerated GPU sched
    $tweaks += @{
        Id          = 'HAGS'
        Name        = 'Hardware GPU scheduling'
        Description = 'Hardware accelerated GPU scheduling (HAGS). A restart is needed for it to take effect.'
        Source      = 'New for 2026 (not in WinUtil) - Microsoft: HwSchMode under GraphicsDrivers'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        Options     = @('HAGS ON', 'HAGS OFF')
        GamingOption = 'HAGS ON'
        OnText      = 'Hardware scheduling is ON'
        OffText     = 'Hardware scheduling is OFF'
        DetectOption = {
            $value = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode'
            if ($value.Exists -and [int]$value.Value -eq 1) { return 'HAGS ON' }
            return 'HAGS OFF'
        }
        RegistryScript = {
            param($option)
            $path = 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'
            if ($option -eq 'HAGS ON') {
                return @(@{ Path = $path; Name = 'HwSchMode'; Type = 'DWord'; Value = 1 })
            }
            return @(@{ Path = $path; Name = 'HwSchMode'; Type = 'DWord'; Remove = $true })
        }
        StateScript = {
            param($option)
            $value = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' -Name 'HwSchMode'
            $current = if ($value.Exists) { [int]$value.Value } else { 0 }
            if ($option -eq 'HAGS ON') {
                if ($current -eq 1) { return @{ Status = 'Applied'; Text = 'Hardware scheduling is ON (HwSchMode=1)' } }
                return @{ Status = 'NotApplied'; Text = 'Hardware scheduling is not switched on' }
            }
            if ($current -eq 2) { return @{ Status = 'Applied'; Text = 'Hardware scheduling is OFF (HwSchMode=2)' } }
            if ($current -eq 0) { return @{ Status = 'Applied'; Text = 'Hardware scheduling is not configured, the driver decides' } }
            return @{ Status = 'NotApplied'; Text = "Hardware scheduling is in another state (HwSchMode=$current)" }
        }
    }

    # ---------------------------------------- Optimizations for windowed games
    $tweaks += @{
        Id          = 'WindowedGameOptimizations'
        Name        = 'Windowed game optimizations'
        Description = 'Lets Windows apply the fullscreen optimizations to games that run in a window.'
        Source      = 'New for 2026 (not in WinUtil) - GameDVR_FSEBehaviorMode, see NOTES.md for the reference'
        Group       = 'Gaming'
        Gaming      = $true
        Optimize    = $true
        Options     = @('Optimizations ON', 'Optimizations OFF')
        GamingOption = 'Optimizations ON'
        OnText      = 'Windowed optimizations are ON'
        OffText     = 'Windowed optimizations are OFF'
        DetectOption = {
            $value = Get-SIRegistryValue -Path 'HKCU:\System\GameConfigStore' -Name 'GameDVR_FSEBehaviorMode'
            if ($value.Exists -and [int]$value.Value -eq 2) { return 'Optimizations ON' }
            return 'Optimizations OFF'
        }
        RegistryScript = {
            param($option)
            $path = 'HKCU:\System\GameConfigStore'
            if ($option -eq 'Optimizations ON') {
                return @(@{ Path = $path; Name = 'GameDVR_FSEBehaviorMode'; Type = 'DWord'; Value = 2 })
            }
            return @(@{ Path = $path; Name = 'GameDVR_FSEBehaviorMode'; Type = 'DWord'; Value = 0 })
        }
        StateScript = {
            param($option)
            $value = Get-SIRegistryValue -Path 'HKCU:\System\GameConfigStore' -Name 'GameDVR_FSEBehaviorMode'
            $current = if ($value.Exists) { [int]$value.Value } else { -1 }
            if ($option -eq 'Optimizations ON') {
                if ($current -eq 2) { return @{ Status = 'Applied'; Text = 'Windowed optimizations are ON (mode 2)' } }
                return @{ Status = 'NotApplied'; Text = 'Windowed optimizations are not switched on' }
            }
            if ($current -eq 0) { return @{ Status = 'Applied'; Text = 'Windowed optimizations are OFF (mode 0)' } }
            if ($current -eq -1) { return @{ Status = 'Applied'; Text = 'Windowed optimizations are OFF (not set)' } }
            if ($current -eq 2) { return @{ Status = 'NotApplied'; Text = 'Windowed optimizations are ON (mode 2)' } }
            return @{ Status = 'NotApplied'; Text = 'Not set, Windows default is used' }
        }
    }

    # --------------------------------------------------------- Memory integrity
    $tweaks += @{
        Id          = 'MemoryIntegrity'
        Name        = 'Memory integrity'
        Description = 'Core isolation (HVCI). Shown for information only, SIGAME never switches it.'
        Source      = 'New for 2026 (not in WinUtil) - Microsoft: DeviceGuard / HypervisorEnforcedCodeIntegrity'
        Group       = 'Security'
        Gaming      = $false
        ShowOnly    = $true
        StateScript = {
            param($option)
            $path = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity'
            $value = Get-SIRegistryValue -Path $path -Name 'Enabled'
            $vbsValue = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard' -Name 'EnableVirtualizationBasedSecurity'

            $enabled = $false
            if ($value.Exists -and [int]$value.Value -eq 1) { $enabled = $true }
            $vbs = $false
            if ($vbsValue.Exists -and [int]$vbsValue.Value -eq 1) { $vbs = $true }

            $running = 'unknown'
            $guardState = Get-SIDeviceGuardState
            if ($guardState -eq 2) { $running = 'running' }
            elseif ($guardState -eq 1) { $running = 'enabled, not running' }
            elseif ($guardState -eq 0) { $running = 'off' }

            if ($enabled) {
                return @{ Status = 'Applied'; Text = "Memory integrity is ON (VBS $running) - keep it, it blocks kernel level malware" }
            }
            if ($vbs) {
                return @{ Status = 'Partial'; Text = "Memory integrity is OFF, VBS is $running - turning it on costs a little performance" }
            }
            return @{ Status = 'NotApplied'; Text = 'Memory integrity is OFF and VBS is not enabled' }
        }
    }

    # ------------------------------------------------- Round 5: TCP auto-tuning
    $tweaks += @{
        Id          = 'TCPAutoTuning'
        Name        = 'TCP receive window auto-tuning'
        Description = 'Lets the receive window of TCP grow to suit almost every situation. Windows sets it to "normal" by default.'
        Source      = 'Microsoft: learn.microsoft.com netgeeks - a word about autotuninglevel TCP receive auto tuning level explained'
        Group       = 'Network & downloads'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'TCP auto-tuning is normal'
        OffText     = 'TCP auto-tuning is not normal'
        CacheKeys   = @('TcpAutoTuning')
        AvailabilityScript = {
            param($option)
            # The fast CIM reading answers first; the slow command check runs
            # only when that reading fails.
            if (-not (Get-SICachedValue -Key 'TcpAutoTuning' -Producer { Get-SITcpAutoTuningLevel })) {
                return 'not available on this Windows version: the TCP settings cannot be read'
            }
            return ''
        }
        StateScript = {
            param($option)
            $level = Get-SICachedValue -Key 'TcpAutoTuning' -Producer { Get-SITcpAutoTuningLevel }
            if (-not $level) {
                return @{ Status = 'NotAvailable'; Text = 'not available: the TCP settings cannot be read' }
            }
            if ($level -eq 'Normal') {
                return @{ Status = 'Applied'; Text = 'TCP auto-tuning is normal'; Details = "AutoTuningLevelLocal = $level" }
            }
            return @{ Status = 'NotApplied'; Text = "TCP auto-tuning is $level"; Details = 'Windows recommends Normal' }
        }
        SnapshotScript = {
            return @{ PreviousLevel = (Get-SITcpAutoTuningLevel) }
        }
        ApplyScript = {
            $previous = Get-SITcpAutoTuningLevel
            if ($previous -eq 'Normal') {
                return @{ PreviousLevel = $previous; Changed = $false }
            }
            Set-NetTCPSetting -SettingName Internet -AutoTuningLevelLocal Normal -ErrorAction Stop | Out-Null
            Write-SILog -Component 'Network' -Message 'TCP auto-tuning set to Normal.'
            return @{ PreviousLevel = $previous; Changed = $true }
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('PreviousLevel') -and $Extra.PreviousLevel) {
                Set-NetTCPSetting -SettingName Internet -AutoTuningLevelLocal $Extra.PreviousLevel -ErrorAction Stop | Out-Null
                Write-SILog -Component 'Network' -Message "TCP auto-tuning put back to $($Extra.PreviousLevel)."
            }
        }
    }

    # ---------------------------------------------------- Round 5: DNS server
    $tweaks += @{
        Id          = 'DNSServer'
        Name        = 'DNS server'
        Description = 'Sets the DNS of the network adapter that is used right now. Run the DNS test in the Advanced section first.'
        Source      = 'SIGAME (own feature) - the DNS benchmark measures the answer time of the servers'
        Group       = 'Network & downloads'
        Gaming      = $false
        OnText      = 'The DNS server is set'
        OffText     = 'The DNS server is the one of Windows'
        CacheKeys   = @('DnsState')
        AvailabilityScript = {
            param($option)
            # The fast reading answers first; the slow command check runs only
            # when no adapter was found, to tell the two reasons apart.
            $state = Get-SICachedValue -Key 'DnsState' -Producer { Get-SIDnsState }
            if ($state.Index -le 0 -and -not (Test-SIHasCommand 'Get-DnsClientServerAddress')) {
                return 'not available on this Windows version: the DNS of the adapter cannot be read'
            }
            if ($state.Index -le 0) {
                return 'not available: this computer has no network adapter with a default route'
            }
            return ''
        }
        StateScript = {
            param($option)
            $state = Get-SICachedValue -Key 'DnsState' -Producer { Get-SIDnsState }
            if ($state.Index -le 0) {
                return @{ Status = 'NotAvailable'; Text = 'not available: no network adapter with a default route' }
            }
            $servers = @($state.Servers)
            if ($servers.Count -eq 0) { $servers = @($state.Saved) }
            if ($servers.Count -eq 0) {
                return @{ Status = 'NotApplied'; Text = 'The DNS comes from the network (DHCP)'; Details = $state.Alias }
            }
            return @{ Status = 'Applied'; Text = ('DNS: ' + ($servers -join ', ')); Details = $state.Alias }
        }
        SnapshotScript = {
            $state = Get-SIDnsState
            return @{
                PreviousServers = @($state.Saved)
                WasDhcp         = [bool]$state.Dhcp
                InterfaceIndex  = [int]$state.Index
            }
        }
        ApplyScript = {
            $server = [string]$script:SISelectedDns
            if (-not $server) { throw 'no DNS server was chosen. Run the DNS test in the Advanced section first.' }
            $state = Get-SIDnsState
            if ($state.Index -le 0) { throw 'there is no network adapter with a default route.' }
            Set-DnsClientServerAddress -InterfaceIndex $state.Index -ServerAddresses @($server) -ErrorAction Stop | Out-Null
            Write-SILog -Component 'Network' -Message "The DNS of $($state.Alias) is now $server."
            return @{ UsedServer = $server }
        }
        UndoScript = {
            param($Extra)
            if (-not $Extra) { return }
            $index = 0
            if ($Extra.Contains('InterfaceIndex')) { $index = [int]$Extra['InterfaceIndex'] }
            if ($index -le 0) { return }
            $wasDhcp = $true
            if ($Extra.Contains('WasDhcp')) { $wasDhcp = [bool]$Extra['WasDhcp'] }
            $servers = @()
            if ($Extra.Contains('PreviousServers')) { $servers = @($Extra['PreviousServers']) }
            if ($wasDhcp -or $servers.Count -eq 0) {
                Set-DnsClientServerAddress -InterfaceIndex $index -ResetServerAddresses -ErrorAction Stop | Out-Null
                Write-SILog -Component 'Network' -Message 'The DNS of the adapter goes back to the DHCP server of the network.'
            } else {
                Set-DnsClientServerAddress -InterfaceIndex $index -ServerAddresses $servers -ErrorAction Stop | Out-Null
                Write-SILog -Component 'Network' -Message "The DNS of the adapter goes back to $($servers -join ', ')."
            }
        }
    }

    # ------------------------------------------- Round 5: network throttling
    $tweaks += @{
        Id          = 'NetworkThrottling'
        Name        = 'Network throttling index'
        Description = 'Windows takes 10 % of the network for the background. This takes that away. A restart is needed.'
        Source      = 'Microsoft: learn.microsoft.com multimedia class scheduler service (MMCSS)'
        Group       = 'FPS'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'The network throttling is off (0xFFFFFFFF)'
        OffText     = 'The network throttling is at the Windows default (10)'
        Registry    = @(
            # 0xFFFFFFFF means "no throttling at all". The registry keeps the
            # four bytes, so the signed number -1 is the same value.
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'NetworkThrottlingIndex'; Type = 'DWord'; Value = 4294967295 }
        )
        StateScript = {
            param($option)
            $value = Get-SIRegistryValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile' -Name 'NetworkThrottlingIndex'
            if (-not $value.Exists) {
                return @{ Status = 'NotApplied'; Text = 'The network throttling is at the Windows default (10)'; Details = 'A restart is needed' }
            }
            $number = [int]$value.Value
            if ($number -eq -1) {
                return @{ Status = 'Applied'; Text = 'The network throttling is off (0xFFFFFFFF)'; Details = 'A restart is needed' }
            }
            return @{ Status = 'NotApplied'; Text = "The network throttling index is $number (Windows default 10)"; Details = 'A restart is needed' }
        }
    }

    # ------------------------------------------- Round 5: system responsiveness
    $tweaks += @{
        Id          = 'SystemResponsiveness'
        Name        = 'System responsiveness'
        Description = 'Windows keeps 20 % of the processor for the background. This leaves 10 % for it, so the game gets more. A restart is needed.'
        Source      = 'Microsoft: learn.microsoft.com multimedia class scheduler service (MMCSS)'
        Group       = 'FPS'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'The system responsiveness is 10 (Windows default 20)'
        OffText     = 'The system responsiveness is at the Windows default (20)'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'SystemResponsiveness'; Type = 'DWord'; Value = 10 }
        )
        StateScript = {
            param($option)
            $value = Get-SIRegistryValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile' -Name 'SystemResponsiveness'
            if (-not $value.Exists) {
                return @{ Status = 'NotApplied'; Text = 'The system responsiveness is at the Windows default (20)'; Details = 'A restart is needed' }
            }
            $number = [int]$value.Value
            if ($number -eq 10) {
                return @{ Status = 'Applied'; Text = 'The system responsiveness is 10 (Windows default 20)'; Details = 'A restart is needed' }
            }
            return @{ Status = 'NotApplied'; Text = "The system responsiveness is $number (Windows default 20)"; Details = 'A restart is needed' }
        }
    }

    # ------------------------------------------ Round 5: transparency effects
    $tweaks += @{
        Id          = 'TransparencyEffects'
        Name        = 'Transparency effects'
        Description = 'Switches the transparent windows off. This is the same box as in Settings > Personalization > Colors.'
        Source      = 'Microsoft: Settings > Personalization > Colors (EnableTransparency)'
        Group       = 'Windows speed'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'The transparency effects are OFF'
        OffText     = 'The transparency effects are ON'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize'; Name = 'EnableTransparency'; Type = 'DWord'; Value = 0 }
        )
    }

    # ------------------------------------------------ Round 5: hibernation off
    $tweaks += @{
        Id          = 'HibernationOff'
        Name        = 'Hibernation'
        Description = 'Switches the hibernation off and frees the space of the file hiberfil.sys. Not recommended on a laptop.'
        Source      = 'WinUtil: WPFTweaksHiber (powercfg /hibernate off)'
        Group       = 'Windows speed'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'The hibernation is off'
        OffText     = 'The hibernation is on'
        AvailabilityScript = {
            param($option)
            if (Get-SIIsLaptop) {
                return 'not recommended on a laptop'
            }
            return ''
        }
        StateScript = {
            param($option)
            $value = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' -Name 'HibernateEnabled'
            $enabled = $true
            if ($value.Exists -and [int]$value.Value -eq 0) { $enabled = $false }
            $size = Get-SIHiberFileSize
            $text = ''
            if ($size -gt 0) { $text = ('{0:0.0} GB are used by the hibernation file' -f ($size / 1GB)) }
            if ($enabled) {
                return @{ Status = 'NotApplied'; Text = 'The hibernation is on'; Details = $text }
            }
            return @{ Status = 'Applied'; Text = 'The hibernation is off'; Details = 'The space of the hibernation file is free' }
        }
        SnapshotScript = {
            $value = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' -Name 'HiberFileSizePercent'
            $percent = 0
            if ($value.Exists) { $percent = [int]$value.Value }
            return @{ HiberFileSizePercent = $percent; FileSize = (Get-SIHiberFileSize) }
        }
        ApplyScript = {
            $free = Get-SIHiberFileSize
            (powercfg /hibernate off) | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "powercfg could not switch the hibernation off (exit code $LASTEXITCODE)." }
            Write-SILog -Component 'Power' -Message ('The hibernation is off, {0:0.0} GB are free.' -f ($free / 1GB))
            return @{ FreedBytes = $free }
        }
        UndoScript = {
            param($Extra)
            (powercfg /hibernate on) | Out-Null
            if ($Extra -and $Extra.Contains('HiberFileSizePercent') -and [int]$Extra.HiberFileSizePercent -gt 0) {
                Set-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Power' -Name 'HiberFileSizePercent' -Value ([int]$Extra.HiberFileSizePercent) -Type 'DWord' | Out-Null
            }
            Write-SILog -Component 'Power' -Message 'The hibernation is on again.'
        }
    }

    # --------------------------------------- Round 6: End task on the taskbar
    $tweaks += @{
        Id          = 'TaskbarEndTask'
        Name        = 'End task on the taskbar'
        Description = 'Adds End task to the right-click menu of the taskbar, so a frozen game closes in one click. Windows 11 only.'
        Source      = 'WinUtil: WPFTweaksEndTaskOnTaskbar'
        Group       = 'Windows speed'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'End task is in the taskbar menu'
        OffText     = 'End task is not in the taskbar menu'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings'; Name = 'TaskbarEndTask'; Type = 'DWord'; Value = 1 }
        )
    }

    # ------------------------------------ Round 6: MMCSS Games task profile
    $tweaks += @{
        Id          = 'MmcssGamesTask'
        Name        = 'Games task priority (MMCSS)'
        Description = 'Gives the Windows Games task the High scheduling category, priority 6 and high I/O priority. UNDO puts your old values back. A restart is needed.'
        Source      = 'Microsoft: learn.microsoft.com multimedia class scheduler service (MMCSS) task values'
        Group       = 'FPS'
        Gaming      = $true
        Optimize    = $true
        OnText      = 'The Games task is High, priority 6'
        OffText     = 'The Games task is not at High, priority 6'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Scheduling Category'; Type = 'String'; Value = 'High' }
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Priority'; Type = 'DWord'; Value = 6 }
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'SFIO Priority'; Type = 'String'; Value = 'High' }
        )
    }

    # ------------------------------------ Round 7: PRO pack (Microsoft documented)
    $tweaks += @{
        Id          = 'LongPaths'
        Name        = 'Long file paths (over 260 characters)'
        Description = 'Lets Windows and the apps that support it use file paths longer than 260 characters, so deep mod and game folders stop failing with path too long. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Maximum Path Length Limitation (LongPathsEnabled)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Long file paths are allowed'
        OffText     = 'Paths stop at 260 characters'
        Registry    = @(
            @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem'; Name = 'LongPathsEnabled'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'VerboseStatus'
        Name        = 'Detailed startup and shutdown messages'
        Description = 'Windows shows what it is doing at startup, shutdown, sign in and sign out, so you can see which step is slow or stuck. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com enable verbose startup, shutdown, logon and logoff status messages (VerboseStatus)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Detailed status messages are ON'
        OffText     = 'Detailed status messages are OFF'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'VerboseStatus'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'CrashNoAutoReboot'
        Name        = 'Stay on the blue screen after a crash'
        Description = 'After a system crash the PC stays on the blue screen instead of restarting at once, so you can read the stop code that names the driver behind a game crash. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com memory dump file options, CrashControl AutoReboot'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'The PC stays on the blue screen'
        OffText     = 'The PC restarts at once after a crash'
        Registry    = @(
            @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\CrashControl'; Name = 'AutoReboot'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'AccessHotkeysOff'
        Name        = 'Sticky Keys shortcut off in games'
        Description = 'Switches off the shortcuts that pop up Sticky Keys (SHIFT five times), Filter Keys (RIGHT SHIFT for eight seconds) and Toggle Keys (NUM LOCK held), so a game is never pulled to the desktop. The features themselves stay as they are. UNDO puts the shortcuts back.'
        Source      = 'Microsoft: learn.microsoft.com STICKYKEYS, FILTERKEYS and TOGGLEKEYS structures (HOTKEYACTIVE), SystemParametersInfo'
        Group       = 'Pro'
        Gaming      = $true
        Optimize    = $false
        OnText      = 'The Sticky, Filter and Toggle Keys shortcuts are off'
        OffText     = 'A Sticky, Filter or Toggle Keys shortcut is on'
        StateScript = {
            param($option)
            $flags = Get-SIAccessHotkeyFlags
            $on = @($flags.Keys | Where-Object { $flags[$_] -lt 0 -or ($flags[$_] -band 4) })
            if ($on.Count -eq 0) { return @{ Status = 'Applied'; Text = 'The Sticky, Filter and Toggle Keys shortcuts are off' } }
            return @{ Status = 'NotApplied'; Text = ('Shortcut on: ' + (($on | ForEach-Object { "$_ Keys" }) -join ', ')) }
        }
        SnapshotScript = {
            $flags = Get-SIAccessHotkeyFlags
            $prev = @{}
            foreach ($k in $flags.Keys) { $prev["${k}HotkeyWasOn"] = [bool]($flags[$k] -lt 0 -or ($flags[$k] -band 4)) }
            return $prev
        }
        ApplyScript = {
            foreach ($k in @('Sticky', 'Filter', 'Toggle')) { Set-SIAccessHotkey -Which $k -On $false }
            Write-SILog -Component 'Tweak' -Message 'Sticky, Filter and Toggle Keys shortcuts switched off.'
        }
        UndoScript = {
            param($Extra)
            foreach ($k in @('Sticky', 'Filter', 'Toggle')) {
                $key = "${k}HotkeyWasOn"
                if ($Extra -and $Extra.Contains($key) -and $Extra[$key]) { Set-SIAccessHotkey -Which $k -On $true }
            }
            Write-SILog -Component 'Tweak' -Message 'Sticky, Filter and Toggle Keys shortcuts put back.'
        }
    }

    $tweaks += @{
        Id          = 'NtfsLastAccessOff'
        Name        = 'NTFS last access time off'
        Description = 'Windows stops updating the Last Access Time stamp on each folder when folders are listed on an NTFS drive, so listing big game and mod folders writes less to the disk. UNDO puts your old value back. A restart is needed.'
        Source      = 'Microsoft: learn.microsoft.com fsutil behavior disablelastaccess'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Last access updates are off'
        OffText     = 'Last access updates are on'
        StateScript = {
            param($option)
            $v = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem' -Name 'NtfsDisableLastAccessUpdate'
            if ($v.Exists -and ([int64]$v.Value -band 1)) { return @{ Status = 'Applied'; Text = 'Last access updates are off' } }
            return @{ Status = 'NotApplied'; Text = 'Last access updates are on' }
        }
        SnapshotScript = {
            $v = Get-SIRegistryValue -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem' -Name 'NtfsDisableLastAccessUpdate'
            $old = 0
            if ($v.Exists) { $old = [int]$v.Value }
            return @{ LastAccessExisted = [bool]$v.Exists; LastAccessValue = $old }
        }
        ApplyScript = {
            $output = & fsutil.exe behavior set disablelastaccess 1 2>&1
            if ($LASTEXITCODE -ne 0) { throw "fsutil failed: $output" }
            Write-SILog -Component 'Tweak' -Message 'NTFS last access updates switched off (restart needed).'
        }
        UndoScript = {
            param($Extra)
            $path = 'HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem'
            if ($Extra -and $Extra.Contains('LastAccessExisted') -and $Extra.LastAccessExisted) {
                Set-ItemProperty -Path $path -Name 'NtfsDisableLastAccessUpdate' -Type DWord -Value ([int]$Extra.LastAccessValue) -ErrorAction Stop
            } elseif ($Extra -and $Extra.Contains('LastAccessExisted')) {
                Remove-ItemProperty -Path $path -Name 'NtfsDisableLastAccessUpdate' -ErrorAction SilentlyContinue
            }
            Write-SILog -Component 'Tweak' -Message 'NTFS last access value put back (restart needed).'
        }
    }

    $tweaks += @{
        Id          = 'PcieAspmOff'
        Name        = 'PCIe link power saving off'
        Description = 'Sets PCI Express Link State Power Management of the active power plan to Off on mains and battery, so idle PCIe links (graphics card, NVMe drive) do not drop into low power states. More power used, mostly on laptops. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, Link state power management (PCIExpress ASPM)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('AspmIndex')
        OnText      = 'PCIe link power saving is off'
        OffText     = 'PCIe link power saving is on'
        StateScript = {
            param($option)
            $i = Get-SIAspmIndex
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The PCIe power setting could not be read' } }
            if ($i.AC -eq 0 -and $i.DC -eq 0) { return @{ Status = 'Applied'; Text = 'PCIe link power saving is off' } }
            return @{ Status = 'NotApplied'; Text = ('PCIe link power saving: AC ' + $i.AC + ', DC ' + $i.DC) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('AspmIndex')
            $i = Get-SIAspmIndex
            return @{ AspmScheme = [string]$i.Scheme; AspmAC = [int]$i.AC; AspmDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIAspmIndex
            if (-not $i.Scheme) { throw 'The active power plan could not be read.' }
            Set-SIAspmIndex -Scheme $i.Scheme -AC 0 -DC 0
            Write-SILog -Component 'Tweak' -Message 'PCIe link power saving switched off in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('AspmScheme') -and $Extra.AspmScheme -and [int]$Extra.AspmAC -ge 0) {
                Set-SIAspmIndex -Scheme $Extra.AspmScheme -AC ([int]$Extra.AspmAC) -DC ([int]$Extra.AspmDC)
            }
            Write-SILog -Component 'Tweak' -Message 'PCIe link power saving values put back.'
        }
    }

    $tweaks += @{
        Id          = 'DiskIdleOff'
        Name        = 'Hard disk never powers down'
        Description = 'Sets Turn off hard disk after (Disk idle timeout) of the active power plan to 0 = never, on mains and battery, so a hard disk does not stop and spin up again while a game loads from it. More power used, mostly on laptops. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, Disk idle timeout (DISKIDLE)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('DiskIdleIndex')
        OnText      = 'The hard disk never powers down'
        OffText     = 'The hard disk powers down when idle'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting 'DISKIDLE' -Key 'DiskIdleIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The disk power setting could not be read' } }
            if ($i.AC -eq 0 -and $i.DC -eq 0) { return @{ Status = 'Applied'; Text = 'The hard disk never powers down' } }
            return @{ Status = 'NotApplied'; Text = ('Hard disk off after: AC ' + $i.AC + ' s, DC ' + $i.DC + ' s') }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('DiskIdleIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting 'DISKIDLE' -Key 'DiskIdleIndex'
            return @{ DiskScheme = [string]$i.Scheme; DiskAC = [int]$i.AC; DiskDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting 'DISKIDLE' -Key 'DiskIdleIndex'
            if (-not $i.Scheme) { throw 'The active power plan could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_DISK' -PowerSetting 'DISKIDLE' -AC 0 -DC 0 -Keys @('DiskIdleIndex')
            Write-SILog -Component 'Tweak' -Message 'Hard disk idle timeout set to never in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('DiskScheme') -and $Extra.DiskScheme -and [int]$Extra.DiskAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.DiskScheme -PowerSub 'SUB_DISK' -PowerSetting 'DISKIDLE' -AC ([int]$Extra.DiskAC) -DC ([int]$Extra.DiskDC) -Keys @('DiskIdleIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'Hard disk idle timeout put back.'
        }
    }

    $tweaks += @{
        Id          = 'CoreParkingOff'
        Name        = 'CPU core parking off'
        Description = 'Sets Processor performance core parking min cores (CPMinCores) of the active power plan to 100%, on mains and battery: Microsoft documents that the core parking algorithm is disabled at 100%, so every logical processor stays unparked. On CPUs with two core classes the same is done for the second class. More power used. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, CPMinCores (core parking)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('CoreParkIndex', 'CoreParkIndex1')
        OnText      = 'CPU core parking is off'
        OffText     = 'CPU core parking is on'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES' -Key 'CoreParkIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The core parking setting could not be read' } }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES1' -Key 'CoreParkIndex1'
            $off = ($i.AC -eq 100 -and $i.DC -eq 100) -and ($j.AC -lt 0 -or ($j.AC -eq 100 -and $j.DC -eq 100))
            if ($off) { return @{ Status = 'Applied'; Text = 'CPU core parking is off' } }
            if ($i.AC -eq 100 -and $i.DC -eq 100) { return @{ Status = 'NotApplied'; Text = ('Minimum unparked cores of the second core class: AC ' + $j.AC + '%, DC ' + $j.DC + '%') } }
            return @{ Status = 'NotApplied'; Text = ('Minimum unparked cores: AC ' + $i.AC + '%, DC ' + $i.DC + '%') }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('CoreParkIndex', 'CoreParkIndex1')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES' -Key 'CoreParkIndex'
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES1' -Key 'CoreParkIndex1'
            return @{ ParkScheme = [string]$i.Scheme; ParkAC = [int]$i.AC; ParkDC = [int]$i.DC; Park1AC = [int]$j.AC; Park1DC = [int]$j.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES' -Key 'CoreParkIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The core parking setting of the active power plan could not be read.' }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES1' -Key 'CoreParkIndex1'
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES' -AC 100 -DC 100 -Keys @('CoreParkIndex')
            if ($j.AC -ge 0) { Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES1' -AC 100 -DC 100 -Keys @('CoreParkIndex1') }
            Write-SILog -Component 'Tweak' -Message 'CPU core parking switched off in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('ParkScheme') -and $Extra.ParkScheme -and [int]$Extra.ParkAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.ParkScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES' -AC ([int]$Extra.ParkAC) -DC ([int]$Extra.ParkDC) -Keys @('CoreParkIndex')
                if ($Extra.Contains('Park1AC') -and [int]$Extra.Park1AC -ge 0) {
                    Set-SIPowerIndex -Scheme $Extra.ParkScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'CPMINCORES1' -AC ([int]$Extra.Park1AC) -DC ([int]$Extra.Park1DC) -Keys @('CoreParkIndex1')
                }
            }
            Write-SILog -Component 'Tweak' -Message 'CPU core parking values put back.'
        }
    }

    $tweaks += @{
        Id          = 'MinProcessorState100'
        Name        = 'Minimum processor state 100% on mains'
        Description = 'Sets Minimum processor state (MinPerformance) of the active power plan to 100% when the PC is on mains power, so the CPU does not drop below its full performance state while you play. On CPUs with two core classes the same is done for the second class. Battery values stay as they are. More power and heat. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, MinPerformance (PROCTHROTTLEMIN)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('ProcMinIndex', 'ProcMinIndex1')
        OnText      = 'Minimum processor state is 100% on mains'
        OffText     = 'Minimum processor state is below 100% on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN' -Key 'ProcMinIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The minimum processor state could not be read' } }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN1' -Key 'ProcMinIndex1'
            if ($i.AC -eq 100 -and ($j.AC -lt 0 -or $j.AC -eq 100)) { return @{ Status = 'Applied'; Text = 'Minimum processor state is 100% on mains' } }
            if ($i.AC -eq 100) { return @{ Status = 'NotApplied'; Text = ('Minimum processor state of the second core class on mains: ' + $j.AC + '%') } }
            return @{ Status = 'NotApplied'; Text = ('Minimum processor state on mains: ' + $i.AC + '%') }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('ProcMinIndex', 'ProcMinIndex1')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN' -Key 'ProcMinIndex'
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN1' -Key 'ProcMinIndex1'
            return @{ PminScheme = [string]$i.Scheme; PminAC = [int]$i.AC; PminDC = [int]$i.DC; Pmin1AC = [int]$j.AC; Pmin1DC = [int]$j.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN' -Key 'ProcMinIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The minimum processor state of the active power plan could not be read.' }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN1' -Key 'ProcMinIndex1'
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN' -AC 100 -DC ([int]$i.DC) -Keys @('ProcMinIndex')
            if ($j.AC -ge 0) { Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN1' -AC 100 -DC ([int]$j.DC) -Keys @('ProcMinIndex1') }
            Write-SILog -Component 'Tweak' -Message 'Minimum processor state set to 100% on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('PminScheme') -and $Extra.PminScheme -and [int]$Extra.PminAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.PminScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN' -AC ([int]$Extra.PminAC) -DC ([int]$Extra.PminDC) -Keys @('ProcMinIndex')
                if ($Extra.Contains('Pmin1AC') -and [int]$Extra.Pmin1AC -ge 0) {
                    Set-SIPowerIndex -Scheme $Extra.PminScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PROCTHROTTLEMIN1' -AC ([int]$Extra.Pmin1AC) -DC ([int]$Extra.Pmin1DC) -Keys @('ProcMinIndex1')
                }
            }
            Write-SILog -Component 'Tweak' -Message 'Minimum processor state values put back.'
        }
    }

    $tweaks += @{
        Id          = 'BoostAggressive'
        Name        = 'Processor boost mode Aggressive on mains'
        Description = 'Sets Processor performance boost mode (PERFBOOSTMODE) of the active power plan to Aggressive when the PC is on mains power. Microsoft documents that with Aggressive the OS selects the maximum boost performance on CPPC processors (with Enabled it selects a target boost). Battery values stay as they are. More power and heat. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, PERFBOOSTMODE'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('BoostIndex')
        OnText      = 'Processor boost mode is Aggressive on mains'
        OffText     = 'Processor boost mode is not Aggressive on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFBOOSTMODE' -Key 'BoostIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The processor boost mode could not be read' } }
            if ($i.AC -eq 2 -or $i.AC -eq 4) { return @{ Status = 'Applied'; Text = 'Processor boost mode is Aggressive on mains' } }
            $names = @{ 0 = 'Disabled'; 1 = 'Enabled'; 3 = 'Enabled' }
            $name = if ($names.ContainsKey([int]$i.AC)) { $names[[int]$i.AC] } else { [string]$i.AC }
            return @{ Status = 'NotApplied'; Text = ('Processor boost mode on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('BoostIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFBOOSTMODE' -Key 'BoostIndex'
            return @{ BoostScheme = [string]$i.Scheme; BoostAC = [int]$i.AC; BoostDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFBOOSTMODE' -Key 'BoostIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The processor boost mode of the active power plan could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFBOOSTMODE' -AC 2 -DC ([int]$i.DC) -Keys @('BoostIndex')
            Write-SILog -Component 'Tweak' -Message 'Processor boost mode set to Aggressive on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('BoostScheme') -and $Extra.BoostScheme -and [int]$Extra.BoostAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.BoostScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFBOOSTMODE' -AC ([int]$Extra.BoostAC) -DC ([int]$Extra.BoostDC) -Keys @('BoostIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'Processor boost mode put back.'
        }
    }

    $tweaks += @{
        Id          = 'AhciLinkActive'
        Name        = 'SATA link power saving off on mains'
        Description = 'Sets AHCI Link Power Management - HIPM/DIPM of the active power plan to Active when the PC is on mains power: Microsoft documents that with Active link power management is not used for disks and SSDs attached through AHCI (SATA). Battery value stays as it is. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, Link power management mode - HIPM/DIPM'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('AhciLinkIndex')
        OnText      = 'SATA link power saving is off on mains'
        OffText     = 'SATA link power saving is on on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting '0b2d69d7-a2a1-449c-9680-f91c70521c60' -Key 'AhciLinkIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The SATA link power setting could not be read' } }
            if ($i.AC -eq 0) { return @{ Status = 'Applied'; Text = 'SATA link power saving is off on mains' } }
            $names = @{ 1 = 'HIPM'; 2 = 'HIPM and DIPM' }
            $name = if ($names.ContainsKey([int]$i.AC)) { $names[[int]$i.AC] } else { [string]$i.AC }
            return @{ Status = 'NotApplied'; Text = ('SATA link power mode on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('AhciLinkIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting '0b2d69d7-a2a1-449c-9680-f91c70521c60' -Key 'AhciLinkIndex'
            return @{ AhciScheme = [string]$i.Scheme; AhciAC = [int]$i.AC; AhciDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_DISK' -PowerSetting '0b2d69d7-a2a1-449c-9680-f91c70521c60' -Key 'AhciLinkIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The SATA link power setting could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_DISK' -PowerSetting '0b2d69d7-a2a1-449c-9680-f91c70521c60' -AC 0 -DC ([int]$i.DC) -Keys @('AhciLinkIndex')
            Write-SILog -Component 'Tweak' -Message 'SATA link power management set to Active on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('AhciScheme') -and $Extra.AhciScheme -and [int]$Extra.AhciAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.AhciScheme -PowerSub 'SUB_DISK' -PowerSetting '0b2d69d7-a2a1-449c-9680-f91c70521c60' -AC ([int]$Extra.AhciAC) -DC ([int]$Extra.AhciDC) -Keys @('AhciLinkIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'SATA link power management put back.'
        }
    }

    $tweaks += @{
        Id          = 'DeviceIdlePerformance'
        Name        = 'Device idle policy Performance on mains'
        Description = 'Sets Device idle policy of the active power plan to Performance when the PC is on mains power: Microsoft documents that Performance uses the performance idle timeouts instead of the conservation ones for devices watched by the Windows kernel power manager. Battery value stays as it is. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, Device idle policy'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('DeviceIdleIndex')
        OnText      = 'Device idle policy is Performance on mains'
        OffText     = 'Device idle policy is Power Savings on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_NONE' -PowerSetting '4faab71a-92e5-4726-b531-224559672d19' -Key 'DeviceIdleIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The device idle policy could not be read' } }
            if ($i.AC -eq 0) { return @{ Status = 'Applied'; Text = 'Device idle policy is Performance on mains' } }
            $names = @{ 1 = 'Power Savings' }
            $name = if ($names.ContainsKey([int]$i.AC)) { $names[[int]$i.AC] } else { [string]$i.AC }
            return @{ Status = 'NotApplied'; Text = ('Device idle policy on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('DeviceIdleIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_NONE' -PowerSetting '4faab71a-92e5-4726-b531-224559672d19' -Key 'DeviceIdleIndex'
            return @{ DidleScheme = [string]$i.Scheme; DidleAC = [int]$i.AC; DidleDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_NONE' -PowerSetting '4faab71a-92e5-4726-b531-224559672d19' -Key 'DeviceIdleIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The device idle policy could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_NONE' -PowerSetting '4faab71a-92e5-4726-b531-224559672d19' -AC 0 -DC ([int]$i.DC) -Keys @('DeviceIdleIndex')
            Write-SILog -Component 'Tweak' -Message 'Device idle policy set to Performance on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('DidleScheme') -and $Extra.DidleScheme -and [int]$Extra.DidleAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.DidleScheme -PowerSub 'SUB_NONE' -PowerSetting '4faab71a-92e5-4726-b531-224559672d19' -AC ([int]$Extra.DidleAC) -DC ([int]$Extra.DidleDC) -Keys @('DeviceIdleIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'Device idle policy put back.'
        }
    }

    $tweaks += @{
        Id          = 'EnergyPreferencePerformance'
        Name        = 'CPU energy preference to performance on mains'
        Description = 'Sets PerfEnergyPreference (energy performance preference) of the active power plan to 0 when the PC is on mains power, for every processor class: Microsoft documents that 0 programs the energy performance preference register to favor performance. It acts on systems that implement version 2 of the CPPC interface with autonomous mode enabled. Battery value stays as it is. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, PerfEnergyPreference'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('EppIndex', 'EppIndex1')
        OnText      = 'CPU energy preference favors performance on mains'
        OffText     = 'CPU energy preference is not set to performance on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP' -Key 'EppIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The CPU energy preference setting could not be read' } }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP1' -Key 'EppIndex1'
            if ($i.AC -eq 0 -and ($j.AC -lt 0 -or $j.AC -eq 0)) { return @{ Status = 'Applied'; Text = 'CPU energy preference favors performance on mains' } }
            $v = if ($i.AC -ne 0) { [int]$i.AC } else { [int]$j.AC }
            $name = [string]$v + '%'
            return @{ Status = 'NotApplied'; Text = ('CPU energy preference on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('EppIndex', 'EppIndex1')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP' -Key 'EppIndex'
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP1' -Key 'EppIndex1'
            return @{ EppScheme = [string]$i.Scheme; EppAC = [int]$i.AC; EppDC = [int]$i.DC; EppAC1 = [int]$j.AC; EppDC1 = [int]$j.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP' -Key 'EppIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The CPU energy preference setting could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP' -AC 0 -DC ([int]$i.DC) -Keys @('EppIndex')
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP1' -Key 'EppIndex1'
            if ($j.AC -ge 0) { Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP1' -AC 0 -DC ([int]$j.DC) -Keys @('EppIndex1') }
            Write-SILog -Component 'Tweak' -Message 'CPU energy performance preference set to 0 on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('EppScheme') -and $Extra.EppScheme -and [int]$Extra.EppAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.EppScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP' -AC ([int]$Extra.EppAC) -DC ([int]$Extra.EppDC) -Keys @('EppIndex')
                if ($Extra.Contains('EppAC1') -and [int]$Extra.EppAC1 -ge 0) {
                    Set-SIPowerIndex -Scheme $Extra.EppScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFEPP1' -AC ([int]$Extra.EppAC1) -DC ([int]$Extra.EppDC1) -Keys @('EppIndex1')
                }
            }
            Write-SILog -Component 'Tweak' -Message 'CPU energy performance preference put back.'
        }
    }

    $tweaks += @{
        Id          = 'IncreasePolicyRocket'
        Name        = 'CPU speed increase straight to the highest state on mains'
        Description = 'Sets PerfIncreasePolicy of the active power plan to Rocket when the PC is on mains power, for every processor class: Microsoft documents that this value selects the highest speed/power processor performance state when the CPU needs more performance, instead of stepping up. Microsoft notes it does not apply to systems with autonomous performance states enabled. Battery value stays as it is. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, PerfIncreasePolicy'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('IncPolIndex', 'IncPolIndex1')
        OnText      = 'CPU speed goes straight to the highest state on mains'
        OffText     = 'CPU speed steps up gradually on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL' -Key 'IncPolIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The CPU performance increase policy could not be read' } }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL1' -Key 'IncPolIndex1'
            if ($i.AC -eq 2 -and ($j.AC -lt 0 -or $j.AC -eq 2)) { return @{ Status = 'Applied'; Text = 'CPU speed goes straight to the highest state on mains' } }
            $v = if ($i.AC -ne 2) { [int]$i.AC } else { [int]$j.AC }
            $names = @{ 0 = 'Ideal'; 1 = 'Single'; 3 = 'Ideal for responsiveness' }; $name = if ($names.ContainsKey($v)) { $names[$v] } else { [string]$v }
            return @{ Status = 'NotApplied'; Text = ('CPU performance increase policy on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('IncPolIndex', 'IncPolIndex1')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL' -Key 'IncPolIndex'
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL1' -Key 'IncPolIndex1'
            return @{ IncpScheme = [string]$i.Scheme; IncpAC = [int]$i.AC; IncpDC = [int]$i.DC; IncpAC1 = [int]$j.AC; IncpDC1 = [int]$j.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL' -Key 'IncPolIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The CPU performance increase policy could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL' -AC 2 -DC ([int]$i.DC) -Keys @('IncPolIndex')
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL1' -Key 'IncPolIndex1'
            if ($j.AC -ge 0) { Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL1' -AC 2 -DC ([int]$j.DC) -Keys @('IncPolIndex1') }
            Write-SILog -Component 'Tweak' -Message 'CPU performance increase policy set to Rocket on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('IncpScheme') -and $Extra.IncpScheme -and [int]$Extra.IncpAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.IncpScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL' -AC ([int]$Extra.IncpAC) -DC ([int]$Extra.IncpDC) -Keys @('IncPolIndex')
                if ($Extra.Contains('IncpAC1') -and [int]$Extra.IncpAC1 -ge 0) {
                    Set-SIPowerIndex -Scheme $Extra.IncpScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFINCPOL1' -AC ([int]$Extra.IncpAC1) -DC ([int]$Extra.IncpDC1) -Keys @('IncPolIndex1')
                }
            }
            Write-SILog -Component 'Tweak' -Message 'CPU performance increase policy put back.'
        }
    }

    $tweaks += @{
        Id          = 'LatencyHintMax'
        Name        = 'Full CPU speed on click and touch on mains'
        Description = 'Sets PerfLatencyHint of the active power plan to 100% when the PC is on mains power, for every processor class: Microsoft documents that latency sensitivity hints are generated by events such as mouse button up and touch gestures, and that the performance is then raised system-wide to the level you set. Battery value stays as it is. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, PerfLatencyHint'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('LatHintIndex', 'LatHintIndex1')
        OnText      = 'CPU goes to full speed on click and touch on mains'
        OffText     = 'CPU does not go to full speed on click and touch on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF' -Key 'LatHintIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The latency hint setting could not be read' } }
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF1' -Key 'LatHintIndex1'
            if ($i.AC -eq 100 -and ($j.AC -lt 0 -or $j.AC -eq 100)) { return @{ Status = 'Applied'; Text = 'CPU goes to full speed on click and touch on mains' } }
            $v = if ($i.AC -ne 100) { [int]$i.AC } else { [int]$j.AC }
            $name = [string]$v + '%'
            return @{ Status = 'NotApplied'; Text = ('CPU speed on click and touch on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('LatHintIndex', 'LatHintIndex1')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF' -Key 'LatHintIndex'
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF1' -Key 'LatHintIndex1'
            return @{ LathScheme = [string]$i.Scheme; LathAC = [int]$i.AC; LathDC = [int]$i.DC; LathAC1 = [int]$j.AC; LathDC1 = [int]$j.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF' -Key 'LatHintIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The latency hint setting could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF' -AC 100 -DC ([int]$i.DC) -Keys @('LatHintIndex')
            $j = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF1' -Key 'LatHintIndex1'
            if ($j.AC -ge 0) { Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF1' -AC 100 -DC ([int]$j.DC) -Keys @('LatHintIndex1') }
            Write-SILog -Component 'Tweak' -Message 'Latency hint performance set to 100% on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('LathScheme') -and $Extra.LathScheme -and [int]$Extra.LathAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.LathScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF' -AC ([int]$Extra.LathAC) -DC ([int]$Extra.LathDC) -Keys @('LatHintIndex')
                if ($Extra.Contains('LathAC1') -and [int]$Extra.LathAC1 -ge 0) {
                    Set-SIPowerIndex -Scheme $Extra.LathScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'LATENCYHINTPERF1' -AC ([int]$Extra.LathAC1) -DC ([int]$Extra.LathDC1) -Keys @('LatHintIndex1')
                }
            }
            Write-SILog -Component 'Tweak' -Message 'Latency hint performance put back.'
        }
    }

    $tweaks += @{
        Id          = 'DutyCyclingOff'
        Name        = 'CPU duty cycling off on mains'
        Description = 'Sets DutyCycling of the active power plan to Disabled when the PC is on mains power: Microsoft documents that with Disabled processor duty cycling is not allowed, on systems that support processor duty cycling. Battery value stays as it is. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Power settings, DutyCycling'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('DutyCycleIndex')
        OnText      = 'CPU duty cycling is off on mains'
        OffText     = 'CPU duty cycling is allowed on mains'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFDUTYCYCLING' -Key 'DutyCycleIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The CPU duty cycling setting could not be read' } }
            if ($i.AC -eq 0) { return @{ Status = 'Applied'; Text = 'CPU duty cycling is off on mains' } }
            $names = @{ 1 = 'Enabled' }
            $name = if ($names.ContainsKey([int]$i.AC)) { $names[[int]$i.AC] } else { [string]$i.AC }
            return @{ Status = 'NotApplied'; Text = ('CPU duty cycling on mains: ' + $name) }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('DutyCycleIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFDUTYCYCLING' -Key 'DutyCycleIndex'
            return @{ DutyScheme = [string]$i.Scheme; DutyAC = [int]$i.AC; DutyDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFDUTYCYCLING' -Key 'DutyCycleIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The CPU duty cycling setting could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFDUTYCYCLING' -AC 0 -DC ([int]$i.DC) -Keys @('DutyCycleIndex')
            Write-SILog -Component 'Tweak' -Message 'CPU duty cycling set to Disabled on mains in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('DutyScheme') -and $Extra.DutyScheme -and [int]$Extra.DutyAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.DutyScheme -PowerSub 'SUB_PROCESSOR' -PowerSetting 'PERFDUTYCYCLING' -AC ([int]$Extra.DutyAC) -DC ([int]$Extra.DutyDC) -Keys @('DutyCycleIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'CPU duty cycling put back.'
        }
    }

    $tweaks += @{
        Id          = 'WakeTimersOff'
        Name        = 'Wake timers off (power plan)'
        Description = 'Sets Allow wake timers (RTCWAKE) of the active power plan to Disable on mains and on battery, so scheduled tasks can no longer wake the PC from sleep. Windows lists the values 0 = Disable, 1 = Enable, 2 = Important wake timers only; Microsoft documents in msched.admx that when the operating system wake policy is explicitly disabled, the Automatic Maintenance wake policy has no effect. UNDO puts your old values back.'
        Source      = 'Microsoft: Windows power setting RTCWAKE (powercfg /qh SUB_SLEEP RTCWAKE: 0 Disable, 1 Enable, 2 Important wake timers only); Group Policy msched.admx (Windows PolicyDefinitions), WakeUp help'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        CacheKeys   = @('WakeTimerIndex')
        OnText      = 'Wake timers are off'
        OffText     = 'Wake timers as before'
        StateScript = {
            param($option)
            $i = Get-SIPowerIndex -PowerSub 'SUB_SLEEP' -PowerSetting 'RTCWAKE' -Key 'WakeTimerIndex'
            if ($i.AC -lt 0) { return @{ Status = 'NotAvailable'; Text = 'The wake timers setting could not be read' } }
            if ($i.AC -eq 0 -and $i.DC -eq 0) { return @{ Status = 'Applied'; Text = 'Wake timers are off' } }
            $names = @{ 0 = 'Disable'; 1 = 'Enable'; 2 = 'Important wake timers only' }
            $ac = if ($names.ContainsKey([int]$i.AC)) { $names[[int]$i.AC] } else { [string]$i.AC }
            $dc = if ($names.ContainsKey([int]$i.DC)) { $names[[int]$i.DC] } else { [string]$i.DC }
            return @{ Status = 'NotApplied'; Text = ('Wake timers: ' + $ac + ' on mains, ' + $dc + ' on battery') }
        }
        SnapshotScript = {
            Clear-SICache -Keys @('WakeTimerIndex')
            $i = Get-SIPowerIndex -PowerSub 'SUB_SLEEP' -PowerSetting 'RTCWAKE' -Key 'WakeTimerIndex'
            return @{ WakeScheme = [string]$i.Scheme; WakeAC = [int]$i.AC; WakeDC = [int]$i.DC }
        }
        ApplyScript = {
            $i = Get-SIPowerIndex -PowerSub 'SUB_SLEEP' -PowerSetting 'RTCWAKE' -Key 'WakeTimerIndex'
            if (-not $i.Scheme -or $i.AC -lt 0) { throw 'The wake timers setting could not be read.' }
            Set-SIPowerIndex -Scheme $i.Scheme -PowerSub 'SUB_SLEEP' -PowerSetting 'RTCWAKE' -AC 0 -DC 0 -Keys @('WakeTimerIndex')
            Write-SILog -Component 'Tweak' -Message 'Wake timers set to Disable on mains and on battery in the active power plan.'
        }
        UndoScript = {
            param($Extra)
            if ($Extra -and $Extra.Contains('WakeScheme') -and $Extra.WakeScheme -and [int]$Extra.WakeAC -ge 0) {
                Set-SIPowerIndex -Scheme $Extra.WakeScheme -PowerSub 'SUB_SLEEP' -PowerSetting 'RTCWAKE' -AC ([int]$Extra.WakeAC) -DC ([int]$Extra.WakeDC) -Keys @('WakeTimerIndex')
            }
            Write-SILog -Component 'Tweak' -Message 'Wake timers put back.'
        }
    }

    $tweaks += @{
        Id          = 'FastStartupOff'
        Name        = 'Fast startup off'
        Description = 'Sets HiberbootEnabled to 0, the value Microsoft documents to disable fast startup, so Shut down no longer uses fast startup. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Hibernate Once/Resume Many (HORM), How to disable fast startup'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Fast startup is off'
        OffText     = 'Fast startup is on'
        Registry    = @(
            @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Power'; Name = 'HiberbootEnabled'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'EdgeBackgroundOff'
        Name        = 'Edge does not run in the background'
        Description = 'Sets the Microsoft Edge policies StartupBoostEnabled and BackgroundModeEnabled to disabled. Microsoft documents that these policies let Edge processes start at Windows sign-in and keep running after the last browser window is closed; disabled turns startup boost and background mode off. While the policy is set, the two switches in Edge settings follow it. UNDO puts your old values back.'
        Source      = 'Microsoft: learn.microsoft.com Microsoft Edge policies StartupBoostEnabled, BackgroundModeEnabled'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Edge does not start at sign-in or stay in the background'
        OffText     = 'Edge may start at sign-in and stay in the background'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'; Name = 'StartupBoostEnabled'; Type = 'DWord'; Value = 0 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Edge'; Name = 'BackgroundModeEnabled'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'PowerThrottlingOff'
        Name        = 'Power Throttling off'
        Description = 'Sets the Microsoft policy Turn off Power Throttling to enabled. Microsoft documents: if you enable this policy setting, Power Throttling will be turned off; if you disable or do not configure it, users control this setting. Microsoft lists this policy for the Pro, Enterprise and Education editions. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com ADMX_Power Policy CSP, PowerThrottlingTurnOff (Turn off Power Throttling)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Power Throttling is turned off by policy'
        OffText     = 'Users control Power Throttling'
        Registry    = @(
            @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling'; Name = 'PowerThrottlingOff'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'FeedbackNotificationsOff'
        Name        = 'No feedback notifications'
        Description = 'Sets the Microsoft policy Do not show feedback notifications to enabled. Microsoft documents: if you enable this policy setting, users will no longer see feedback notifications through the Windows Feedback app. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, DoNotShowFeedbackNotifications'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Windows does not ask for feedback'
        OffText     = 'Windows may ask for feedback'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DoNotShowFeedbackNotifications'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'TailoredExperiencesOff'
        Name        = 'No tailored experiences from diagnostic data'
        Description = 'Sets the Microsoft policy Do not use diagnostic data for tailored experiences to enabled for your user. Microsoft documents: if you enable this policy setting, Windows will not use diagnostic data from this device to customize content shown on the lock screen, Windows tips, Microsoft consumer features, or other related features; tips and offers still appear but may be less relevant. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, AllowTailoredExperiencesWithDiagnosticData (DisableTailoredExperiencesWithDiagnosticData)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Diagnostic data is not used for tailored experiences'
        OffText     = 'Diagnostic data may be used for tailored experiences'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableTailoredExperiencesWithDiagnosticData'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ThirdPartySuggestionsOff'
        Name        = 'No third-party suggestions in Windows spotlight'
        Description = 'Sets the Microsoft policy Do not suggest third-party content in Windows spotlight to enabled for your user. Microsoft documents that this policy controls app and content suggestions from third-party software publishers in Windows spotlight features like lock screen spotlight, suggested apps in the Start menu and Windows tips; suggestions for Microsoft features, apps and services may still appear. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, AllowThirdPartySuggestionsInWindowsSpotlight (DisableThirdPartySuggestions)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Third-party suggestions are off'
        OffText     = 'Third-party suggestions may appear'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableThirdPartySuggestions'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'SearchLocationOff'
        Name        = 'Search does not use location'
        Description = 'Sets the Microsoft policy Allow search and Cortana to use location to not allowed (0). Microsoft documents that this policy controls whether search and Cortana can provide location aware results, and that 0 is the most restrictive value: search does not use location. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Search Policy CSP, AllowSearchToUseLocation'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Search does not use location'
        OffText     = 'Search may use location'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowSearchToUseLocation'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'RemovableDriveIndexingOff'
        Name        = 'No indexing of removable drives'
        Description = 'Sets the Microsoft policy Do not allow locations on removable drives to be added to libraries to enabled. Microsoft documents: if you enable this policy setting, locations on removable drives cannot be added to libraries and cannot be indexed. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Search Policy CSP, DisableRemovableDriveIndexing'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Removable drives are not indexed'
        OffText     = 'Removable drives can be indexed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'DisableRemovableDriveIndexing'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ClipboardHistoryOff'
        Name        = 'Clipboard history off'
        Description = 'Sets the Microsoft policy Allow Clipboard History to not allowed (0). Microsoft documents that this policy determines whether history of Clipboard contents can be stored in memory, and that if you disable it, history of Clipboard contents is not allowed to be stored; the change takes effect immediately. Win+V then shows no history. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, AllowClipboardHistory'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Clipboard history is not stored'
        OffText     = 'Clipboard history can be stored'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowClipboardHistory'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'CrossDeviceClipboardOff'
        Name        = 'No clipboard sync across devices'
        Description = 'Sets the Microsoft policy Allow Clipboard synchronization across devices to not allowed (0). Microsoft documents that if you disable this policy setting, devices cannot share Clipboard contents with each other; 0 is the most restrictive value and the change takes effect immediately. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Privacy Policy CSP, AllowCrossDeviceClipboard'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Clipboard is not synced across devices'
        OffText     = 'Clipboard can sync across devices'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowCrossDeviceClipboard'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'CortanaOff'
        Name        = 'Cortana off'
        Description = 'Sets the Microsoft policy Allow Cortana to not allowed (0). Microsoft documents that if you disable this setting, Cortana will be turned off, and users will still be able to use search to find things on the device. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, AllowCortana'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Cortana is off'
        OffText     = 'Cortana is allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCortana'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'FindMyDeviceOff'
        Name        = 'Find My Device off'
        Description = 'Sets the Microsoft policy Turn On/Off Find My Device to not allowed (0). Microsoft documents that when Find My Device is on, the device and its location are registered in the cloud; when it is off, the device and its location are not registered and the Find My Device feature will not work. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, AllowFindMyDevice'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Find My Device is off'
        OffText     = 'Find My Device is allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\FindMyDevice'; Name = 'AllowFindMyDevice'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'BrowserSyncOff'
        Name        = 'No browser settings sync'
        Description = 'Sets the Microsoft policy Do not sync browser settings to Disable Syncing (2). Microsoft documents that this prevents the browser group from syncing to and from this PC: the browser group, including info like history and favorites, will not be synced, and it is turned off on the Sync your settings page. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Experience Policy CSP, DoNotSyncBrowserSettings (DisableWebBrowserSettingSync)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Browser settings are not synced'
        OffText     = 'Browser settings can sync'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableWebBrowserSettingSync'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'OnlineSpeechOff'
        Name        = 'Online speech recognition off'
        Description = 'Sets the Microsoft policy Allow users to enable online speech recognition services to not allowed (0). Microsoft documents that if you disable this policy, speech services are disabled and users cannot enable them through settings; 0 is the most restrictive value. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Privacy Policy CSP, AllowInputPersonalization'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Online speech recognition is off'
        OffText     = 'Online speech recognition is the user choice'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\InputPersonalization'; Name = 'AllowInputPersonalization'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'AdvertisingIdPolicyOff'
        Name        = 'Advertising ID off for all users (policy)'
        Description = 'Sets the Microsoft policy Turn off the advertising ID to enabled (1) for the whole PC. Microsoft documents that if you enable this policy setting, the advertising ID is turned off and apps cannot use the ID for experiences across apps. The normal Advertising ID tweak changes only your user; this one is the device policy. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Privacy Policy CSP, DisableAdvertisingId (DisabledByGroupPolicy)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Advertising ID is off by policy'
        OffText     = 'Advertising ID is the user choice'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo'; Name = 'DisabledByGroupPolicy'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'SearchHighlightsOff'
        Name        = 'Search highlights off'
        Description = 'Sets the Microsoft policy Allow search highlights to off (0). Microsoft documents that disabling this setting turns off search highlights in search home and in the taskbar search box (Windows 10) or the Start menu search box (Windows 11). UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Search Policy CSP, AllowSearchHighlights (EnableDynamicContentInWSB)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Search highlights are off'
        OffText     = 'Search highlights are on'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'EnableDynamicContentInWSB'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'WebSearchResultsOff'
        Name        = 'No web results in Windows Search'
        Description = 'Sets the Microsoft policy Do not search the web or display web results in Search to not allowed (0). Microsoft documents that queries will not be performed on the web and web results will not be displayed when a user performs a query in Search. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Search Policy CSP, DoNotUseWebResults (ConnectedSearchUseWeb)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Search shows no web results'
        OffText     = 'Search can show web results'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'ConnectedSearchUseWeb'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'MapsAutoUpdateOff'
        Name        = 'No automatic map downloads'
        Description = 'Sets the Microsoft policy Turn off Automatic Download and Update of Map Data to force off (0). Microsoft documents that it disables the automatic download and update of map data; you can verify it in System > Offline Maps. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Maps Policy CSP, EnableOfflineMapsAutoUpdate (AutoDownloadAndUpdateMapData)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Maps do not auto-update'
        OffText     = 'Maps auto-update is the user choice'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Maps'; Name = 'AutoDownloadAndUpdateMapData'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'WerPolicyOff'
        Name        = 'Windows Error Reporting off (policy)'
        Description = 'Sets the Microsoft policy Disable Windows Error Reporting to enabled (1). Microsoft documents that reports are not collected or sent to Microsoft when software stops working or fails, and solution information is not available in Security and Maintenance in Control Panel. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com ErrorReporting Policy CSP, DisableWindowsErrorReporting (Disabled)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Windows Error Reporting is off'
        OffText     = 'Windows Error Reporting follows Control Panel'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting'; Name = 'Disabled'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WerAdditionalDataOff'
        Name        = 'No additional error report data'
        Description = 'Sets the Microsoft policy Do not send additional data to enabled (1). Microsoft documents that any additional data requests from Microsoft in response to a Windows Error Reporting report are automatically declined, without notification to the user. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com ErrorReporting Policy CSP, DoNotSendAdditionalData (DontSendAdditionalData)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Additional error data is declined'
        OffText     = 'Additional error data follows consent settings'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting'; Name = 'DontSendAdditionalData'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'TileNotificationsOff'
        Name        = 'Live tile notifications off'
        Description = 'Sets the Microsoft policy Turn off tile notifications to enabled (1) for your user. Microsoft documents that applications and system features will not be able to update their tiles and tile badges in the Start screen; no reboot or service restart is needed. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Notifications Policy CSP, DisallowTileNotification (NoTileApplicationNotification)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Tiles do not update'
        OffText     = 'Tiles can update'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoTileApplicationNotification'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'LinguisticDataOff'
        Name        = 'No inking and typing data to Microsoft'
        Description = 'Sets the Microsoft policy Improve inking and typing recognition to not allowed (0). Microsoft documents that this policy controls the ability to send inking and typing data to Microsoft to improve the language recognition and suggestion capabilities of apps and services running on Windows. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com TextInput Policy CSP, AllowLinguisticDataCollection'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Inking and typing data is not sent'
        OffText     = 'Inking and typing data can be sent'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\TextInput'; Name = 'AllowLinguisticDataCollection'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'GameDvrPolicyOff'
        Name        = 'Game recording off for all users (policy)'
        Description = 'Sets the Microsoft policy Enables or disables Windows Game Recording and Broadcasting to not allowed (0) for the whole PC. Microsoft documents that if you disable this setting, Windows Game Recording will not be allowed. The normal Game DVR tweak changes only your user; this one is the device policy. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com ApplicationManagement Policy CSP, AllowGameDVR'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Game recording is not allowed'
        OffText     = 'Game recording is allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR'; Name = 'AllowGameDVR'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'FontProvidersOff'
        Name        = 'No online font downloads'
        Description = 'Sets the Microsoft policy Enable Font Providers to not allowed (0). Microsoft documents: no traffic to fs.microsoft.com and only locally installed fonts are available. Takes effect after a reboot (or a restart of the FontCache service). UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com System Policy CSP, AllowFontProviders (EnableFontProviders)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Only local fonts, no font traffic'
        OffText     = 'Windows can download fonts'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableFontProviders'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'PhoneLinkOff'
        Name        = 'Phone-PC linking off'
        Description = 'Sets the Microsoft policy Phone-PC linking on this device to do not link (0). Microsoft documents that the device is not allowed to be linked to phones, removes itself from the device list of any linked phones and cannot take part in Continue on PC experiences. Takes effect after a reboot. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Connectivity Policy CSP, AllowPhonePCLinking (EnableMmx)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'This PC cannot be linked to a phone'
        OffText     = 'Phone-PC linking is allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableMmx'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'SpeechModelUpdateOff'
        Name        = 'No background speech model downloads'
        Description = 'Sets the Microsoft policy Allow automatic update of Speech Data to not allowed (0). Microsoft documents that when enabled (default) the device periodically checks for updated speech recognition and synthesis models and downloads them from a Microsoft service using BITS; 0 stops these updates. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Speech Policy CSP, AllowSpeechModelUpdate'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Speech models are not updated'
        OffText     = 'Speech models can update'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Speech'; Name = 'AllowSpeechModelUpdate'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'NotificationMirroringOff'
        Name        = 'Notification mirroring off'
        Description = 'Sets the Microsoft policy Turn off notification mirroring to enabled (1) for your user. Microsoft documents that notifications from applications and system will not be mirrored to your other devices; no reboot or service restart is needed. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Notifications Policy CSP, DisallowNotificationMirroring'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Notifications are not mirrored'
        OffText     = 'Notifications can be mirrored'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'DisallowNotificationMirroring'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WiFiSenseOff'
        Name        = 'No auto-connect to suggested open hotspots'
        Description = 'Sets the Microsoft policy Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services to not allowed (0). Microsoft documents that Connect to suggested open hotspots, Connect to networks shared by my contacts and Enable paid services are turned off and users cannot enable them. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Wifi Policy CSP, AllowAutoConnectToWiFiSenseHotspots (AutoConnectAllowedOEM)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No auto-connect to suggested hotspots'
        OffText     = 'Auto-connect to suggested hotspots allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\wcmsvc\wifinetworkmanager\config'; Name = 'AutoConnectAllowedOEM'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'InkSuggestedAppsOff'
        Name        = 'No suggested apps in Windows Ink Workspace'
        Description = 'Sets the Microsoft policy Allow suggested apps in Windows Ink Workspace to not allowed (0). Microsoft documents the values 0 Not allowed and 1 (default) Allowed. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com WindowsInkWorkspace Policy CSP, AllowSuggestedAppsInWindowsInkWorkspace'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No suggested apps in Ink Workspace'
        OffText     = 'Suggested apps allowed in Ink Workspace'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace'; Name = 'AllowSuggestedAppsInWindowsInkWorkspace'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'CortanaAboveLockOff'
        Name        = 'No Cortana voice on the lock screen'
        Description = 'Sets the Microsoft policy Allow Cortana above lock screen to not allowed (0). Microsoft documents that if you disable this setting, the system will need to be unlocked for the user to interact with Cortana using speech. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com AboveLock Policy CSP, AllowCortanaAboveLock'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Cortana needs an unlocked PC'
        OffText     = 'Cortana works on the lock screen'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCortanaAboveLock'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'PeopleBarOff'
        Name        = 'People Bar off'
        Description = 'Sets the Microsoft policy Remove the People Bar from the taskbar to enabled (1) for your user. Microsoft documents that the people icon is removed from the taskbar, the matching taskbar settings toggle is removed and users cannot pin people to the taskbar. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Start Policy CSP, HidePeopleBar'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'People Bar is hidden'
        OffText     = 'People Bar can show'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'HidePeopleBar'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DriverUpdatesOff'
        Name        = 'No drivers from Windows Update (policy)'
        Description = 'Sets the Microsoft policy Do not include drivers with Windows Updates to enabled (1) for the whole PC. Microsoft documents that when it is enabled, drivers are not included with Windows quality updates. Microsoft lists it for Pro, Enterprise and Education (not Home). Useful when you install your graphics driver yourself from the maker. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Update Policy CSP, ExcludeWUDriversInQualityUpdate'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Windows Update does not install drivers'
        OffText     = 'Windows Update can install drivers'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'ExcludeWUDriversInQualityUpdate'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RecallSnapshotsOff'
        Name        = 'No Recall snapshots (policy)'
        Description = 'Sets the Microsoft policy Turn off saving snapshots for use with Recall to 1 for the whole PC. Microsoft documents that with 1 snapshots for Recall are not saved. Microsoft lists it for Pro, Enterprise and Education (not Home) on Windows 11 24H2 with KB5055627 and later. The Windows AI / Recall tweak hides the AI settings; this one is the documented device policy. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com WindowsAI Policy CSP, DisableAIDataAnalysis'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Recall does not save snapshots'
        OffText     = 'Recall can save snapshots'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'; Name = 'DisableAIDataAnalysis'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WidgetsPolicyOff'
        Name        = 'Widgets off for the whole PC (policy)'
        Description = 'Sets the Microsoft policy Allow widgets to 0 (not allowed) for the whole PC. Microsoft documents that it applies to the entire widgets experience, including the content on the taskbar. Microsoft lists it for Pro, Enterprise and Education (not Home) on Windows 11. The Widgets tweak only hides the taskbar button for your user; this one is the documented device policy. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com NewsAndInterests Policy CSP, AllowNewsAndInterests'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Widgets are not allowed'
        OffText     = 'Widgets are allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Dsh'; Name = 'AllowNewsAndInterests'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'SearchBoxHistoryOff'
        Name        = 'No File Explorer search history (policy)'
        Description = 'Sets the Microsoft policy Turn off display of recent search entries in the File Explorer search box to enabled (1) for your user. Microsoft documents that File Explorer then does not show suggestion pop-ups as you type in the search box and does not store search box entries in the registry. Microsoft lists it for Pro, Enterprise and Education (not Home). UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com ADMX_WindowsExplorer Policy CSP + WindowsExplorer.admx, DisableSearchBoxSuggestions'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Explorer search keeps no history'
        OffText     = 'Explorer search keeps history'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'DisableSearchBoxSuggestions'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'BackgroundAppsPolicyOff'
        Name        = 'Windows apps cannot run in background (policy)'
        Description = 'Sets the Microsoft policy Let Windows apps run in the background to Force Deny (2) for the whole PC. Microsoft documents 2 as the most restrictive value and warns that it can stop text, email and voicemail notifications in Windows apps. Microsoft lists it for Pro, Enterprise and Education (not Home). The Background apps tweak changes only your user setting; this one is the documented device policy. UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Privacy Policy CSP + AppPrivacy.admx, LetAppsRunInBackground'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Windows apps blocked in background'
        OffText     = 'Windows apps can run in background'
        Registry    = @(
            @{ Path = 'HKLM:\Software\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsRunInBackground'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'CloudSearchOff'
        Name        = 'No cloud sources in Windows search (policy)'
        Description = 'Sets the Microsoft policy Allow Cloud Search to 0 (not allowed) for the whole PC. Microsoft documents that this policy controls whether search can search cloud sources like OneDrive and SharePoint. Microsoft lists it for Pro, Enterprise and Education (not Home). UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Search Policy CSP + Search.admx, AllowCloudSearch'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Search does not use cloud sources'
        OffText     = 'Search can use cloud sources'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCloudSearch'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'IndexerBatteryPause'
        Name        = 'Search indexer pauses on battery (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent indexing when running on battery power to conserve energy to enabled (1) for the whole PC. Microsoft documents in Search.admx that when it is enabled, the indexer pauses whenever the computer runs on battery power; the default is disabled. For laptops. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Search.admx (Windows PolicyDefinitions), PreventIndexOnBattery'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Indexer pauses on battery'
        OffText     = 'Indexer runs on battery'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'PreventIndexOnBattery'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'NoAutoRebootLoggedOn'
        Name        = 'No automatic update restart while signed in (policy)'
        Description = 'Sets the Microsoft Group Policy NoAutoRebootWithLoggedOnUsers to enabled (1) for the whole PC. Microsoft documents in WindowsUpdate.admx that, when it is enabled, Automatic Updates does not restart the computer automatically during a scheduled installation while a user is signed in, and tells the user to restart instead. Microsoft says it applies only when Automatic Updates is set to schedule installations (Configure Automatic Updates); otherwise it has no effect. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsUpdate.admx (Windows PolicyDefinitions), NoAutoRebootWithLoggedOnUsers'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No auto restart while signed in'
        OffText     = 'Updates may restart while signed in'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'; Name = 'NoAutoRebootWithLoggedOnUsers'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AccountNotifStartOff'
        Name        = 'No account notifications in Start (policy)'
        Description = 'Sets the Microsoft policy Turn off account notifications in Start (DisableAccountNotifications) to 1 for your user. Microsoft documents that when it is enabled, Windows does not send account related notifications to the user tile in Start, for Microsoft accounts and local users. Microsoft lists it for Windows 11 24H2 and later, Pro, Enterprise and Education (not Home). UNDO puts your old value back.'
        Source      = 'Microsoft: learn.microsoft.com Notifications Policy CSP, DisableAccountNotifications (AccountNotifications.admx)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No account notifications in Start'
        OffText     = 'Account notifications in Start'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AccountNotifications'; Name = 'DisableAccountNotifications'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'SettingsOnlineTipsOff'
        Name        = 'No online tips in Settings (policy)'
        Description = 'Sets the Microsoft Group Policy Allow Online Tips (AllowOnlineTips) to disabled (0) for the whole PC. Microsoft documents in ControlPanel.admx that when it is disabled, the Settings app does not contact Microsoft content services to get tips and help content. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ControlPanel.admx (Windows PolicyDefinitions), AllowOnlineTips'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Settings gets no online tips'
        OffText     = 'Settings can get online tips'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'AllowOnlineTips'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'NewsFeedsPolicyOff'
        Name        = 'News and interests off on the taskbar (Windows 10 policy)'
        Description = 'Sets the Microsoft Group Policy EnableFeeds (news and interests on the taskbar) to disabled (0) for the whole PC. Microsoft documents in Feeds.admx that this policy decides whether news and interests are allowed on the device. This is the Windows 10 taskbar feed; the Widgets policy tweak covers Windows 11. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Feeds.admx (Windows PolicyDefinitions), EnableFeeds'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'News and interests not allowed'
        OffText     = 'News and interests allowed'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds'; Name = 'EnableFeeds'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'LockScreenToastsOff'
        Name        = 'No toast notifications on the lock screen (policy)'
        Description = 'Sets the Microsoft Group Policy NoToastApplicationNotificationOnLockScreen to enabled (1) for your user. Microsoft documents in WPN.admx that when it is enabled, applications cannot raise toast notifications on the lock screen, and that no restart of the computer or services is needed. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WPN.admx (Windows PolicyDefinitions), NoToastApplicationNotificationOnLockScreen'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No toasts on the lock screen'
        OffText     = 'Toasts allowed on the lock screen'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoToastApplicationNotificationOnLockScreen'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'CloudNotificationsOff'
        Name        = 'No network use for notifications (WNS, policy)'
        Description = 'Sets the Microsoft Group Policy NoCloudApplicationNotification to enabled (1) for the whole PC. Microsoft documents in WPN.admx that it turns off the connection between Windows and the Windows Push Notification Services (WNS): apps and system features cannot receive notifications from the network through WNS or the notification polling APIs, and apps cannot poll their services to update tiles. Notifications that apps running on the PC raise through local API calls still work. Microsoft says no restart is needed. Warning: push notifications of Store apps stop. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WPN.admx (Windows PolicyDefinitions), NoCloudApplicationNotification'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No WNS network notifications'
        OffText     = 'WNS network notifications on'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoCloudApplicationNotification'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppTelemetryOff'
        Name        = 'Application Telemetry off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Application Telemetry (AITEnable = 0) for the whole PC. Microsoft documents in AppCompat.admx that Application Telemetry is a mechanism that tracks anonymous usage of specific Windows system components by applications, and that this policy stops the collection of that usage data. It applies to newly launched apps; Microsoft says to restart the PC to stop it for all apps. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppCompat.admx (Windows PolicyDefinitions), AppCompatTurnOffApplicationImpactTelemetry'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Application Telemetry off'
        OffText     = 'Application Telemetry on'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'AITEnable'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'StepsRecorderOff'
        Name        = 'Steps Recorder off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Steps Recorder (DisableUAR = 1) for the whole PC. Microsoft documents in AppCompat.admx that Steps Recorder keeps a record of the steps the user takes, including keyboard input, mouse input, user interface data and screenshots, data that feedback systems such as Windows Error Reporting can use; when this policy is enabled, Steps Recorder is disabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppCompat.admx (Windows PolicyDefinitions), AppCompatTurnOffUserActionRecord'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Steps Recorder off'
        OffText     = 'Steps Recorder on'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableUAR'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'CeipOff'
        Name        = 'Customer Experience Improvement Program off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Windows Customer Experience Improvement Program (CEIPEnable = 0) for the whole PC. Microsoft documents in ICM.admx that the program collects information about the hardware configuration and how the software and services are used to find trends and usage patterns, and that with this policy enabled all users are opted out. Microsoft also documents in AppCompat.admx that when the program is off, Application Telemetry is off too. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), CEIPEnable'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'CEIP off for all users'
        OffText     = 'CEIP as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'AutoPlayOffAllDrives'
        Name        = 'AutoPlay off on all drives (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off AutoPlay to All drives (NoDriveTypeAutoRun = 255) for the whole PC. Microsoft documents in AutoPlay.admx that AutoPlay starts reading from a drive as soon as you insert media, so setup files of programs and music or audio media start immediately, and that this policy turns AutoPlay off on removable and CD-ROM drives or on all drives; this tweak uses All drives. It cannot turn AutoPlay on where it is off by default. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AutoPlay.admx (Windows PolicyDefinitions), Autorun (NoDriveTypeAutoRun, All drives = 255)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'AutoPlay off on all drives'
        OffText     = 'AutoPlay as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoDriveTypeAutoRun'; Type = 'DWord'; Value = 255 }
        )
    }

    $tweaks += @{
        Id          = 'AutorunCommandsOff'
        Name        = 'Never run AutoRun commands (policy)'
        Description = 'Sets the Microsoft Group Policy Set the default behavior for AutoRun to Do not execute any autorun commands (NoAutorun = 1) for the whole PC. Microsoft documents in AutoPlay.admx that AutoRun commands are usually stored in autorun.inf files and start setup programs or other routines, that running them without the user knowing is a security problem, and that since Windows Vista the default is to ask the user; with this choice, autorun commands are turned off completely. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AutoPlay.admx (Windows PolicyDefinitions), NoAutorun (Do not execute any autorun commands = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'AutoRun commands never run'
        OffText     = 'AutoRun commands as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoAutorun'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HandwritingSharingOff'
        Name        = 'Handwriting samples never shared (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off handwriting personalization data sharing (PreventHandwritingDataSharing = 1) for the whole PC. Microsoft documents in ShapeCollector.admx that the handwriting recognition personalization tool lets Tablet PC users adapt recognition to their own writing style by providing handwriting samples, that the tool can optionally share those samples with Microsoft and sends reports to Microsoft over a secure connection, and that with this policy enabled users cannot choose to share their samples with Microsoft. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ShapeCollector.admx (Windows PolicyDefinitions), PreventHandwritingDataSharing (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Handwriting samples never shared'
        OffText     = 'Handwriting sharing as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\TabletPC'; Name = 'PreventHandwritingDataSharing'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HandwritingErrorReportsOff'
        Name        = 'Handwriting error reports off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off handwriting recognition error reporting (PreventHandwritingErrorReports = 1) for the whole PC. Microsoft documents in InkWatson.admx that this tool lets users report errors found in the Tablet PC Input Panel, generates error reports and sends them to Microsoft over a secure connection, and that with this policy enabled users cannot start the tool or send error reports to Microsoft. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy InkWatson.admx (Windows PolicyDefinitions), PreventHandwritingErrorReports (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Handwriting error reports off'
        OffText     = 'Handwriting error reports as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports'; Name = 'PreventHandwritingErrorReports'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WebWizardDownloadOff'
        Name        = 'No provider download for web wizards (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Internet download for Web publishing and online ordering wizards (NoWebServices = 1) for the whole PC. Microsoft documents in ICM.admx that these wizards let users pick service companies such as online storage and photo printing, that by default Windows shows providers downloaded from a Windows website plus providers in the registry, and that with this policy enabled Windows does not download providers and only the service providers cached in the local registry are shown. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), ShellPreventWPWDownload NoWebServices (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Web wizard providers not downloaded'
        OffText     = 'Web wizard providers as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoWebServices'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WebWizardTasksOff'
        Name        = 'Order prints and Publish to Web tasks off (policy)'
        Description = 'Sets two Microsoft Group Policies for the whole PC: Turn off the Order Prints picture task (NoOnlinePrintsWizard = 1) and Turn off the Publish to Web task for files and folders (NoPublishingWizard = 1). Microsoft documents in ICM.admx that the Online Print Ordering Wizard and the Web Publishing Wizard download a list of providers so users can order prints or publish content online, and that with these policies enabled the Order Prints Online task and the Publish this file, folder or selected items to the Web tasks are removed from Windows folders. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), ShellRemoveOrderPrints NoOnlinePrintsWizard and ShellRemovePublishToWeb NoPublishingWizard (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Order prints and Publish to Web tasks off'
        OffText     = 'Order prints and Publish to Web as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoOnlinePrintsWizard'; Type = 'DWord'; Value = 1 }
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoPublishingWizard'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'LockScreenCameraOff'
        Name        = 'No camera on the lock screen (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent enabling lock screen camera (NoLockScreenCamera = 1) for the whole PC. Microsoft documents in ControlPanelDisplay.admx that by default users can enable invoking an available camera on the lock screen, and that with this policy enabled the lock screen camera toggle in PC settings is disabled and the camera cannot be invoked on the lock screen. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ControlPanelDisplay.admx (Windows PolicyDefinitions), CPL_Personalization_NoLockScreenCamera (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Lock screen camera off'
        OffText     = 'Lock screen camera as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenCamera'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'LockScreenSlideshowOff'
        Name        = 'No slideshow on the lock screen (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent enabling lock screen slide show (NoLockScreenSlideshow = 1) for the whole PC. Microsoft documents in ControlPanelDisplay.admx that by default users can enable a slide show that runs after they lock the machine, and that with this policy enabled users cannot change the lock screen slide show settings in PC settings and no slide show will ever start. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ControlPanelDisplay.admx (Windows PolicyDefinitions), CPL_Personalization_NoLockScreenSlideshow (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Lock screen slideshow off'
        OffText     = 'Lock screen slideshow as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenSlideshow'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'StoreOpenWithOff'
        Name        = 'No Store lookup in the Open With dialog (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off access to the Store (NoUseStoreOpenWith = 1) for the whole PC. Microsoft documents in ICM.admx that when a user opens a file type or protocol not associated with any app on the computer, the user can pick a local app or use the Store service to find one, and that with this policy enabled the Look for an app in the Store item in the Open With dialog is removed. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), ShellNoUseStoreOpenWith_2 (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Store lookup in Open With off'
        OffText     = 'Store lookup in Open With as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoUseStoreOpenWith'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HttpPrintingOff'
        Name        = 'No printing over HTTP (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off printing over HTTP (DisableHTTPPrinting = 1) for the whole PC. Microsoft documents in ICM.admx that printing over HTTP lets a client print to printers on the intranet and the Internet, that this policy only affects the client side, and that with it enabled the client cannot print to Internet printers over HTTP. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), DisableHTTPPrinting_2 (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Printing over HTTP off'
        OffText     = 'Printing over HTTP as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableHTTPPrinting'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WebPnPDownloadOff'
        Name        = 'No print driver downloads over HTTP (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off downloading of print drivers over HTTP (DisableWebPnPDownload = 1) for the whole PC. Microsoft documents in ICM.admx that this policy decides whether the client can download print driver packages over HTTP, that it only blocks downloading drivers that are not already installed locally and does not stop printing over HTTP, and that with it enabled print drivers cannot be downloaded over HTTP. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), DisableWebPnPDownload_2 (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Print driver downloads over HTTP off'
        OffText     = 'Print driver downloads over HTTP as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableWebPnPDownload'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'EventViewerLinksOff'
        Name        = 'No Events.asp links in Event Viewer (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Event Viewer Events.asp links (MicrosoftEventVwrDisableLinks = 1) for the whole PC. Microsoft documents in ICM.admx that Event Viewer normally turns HTTP(S) URLs into hyperlinks and adds a More Information link to events created by Microsoft components, a link that sends information about the event to Microsoft, and that with this policy the event description hyperlinks are not activated and the More Information text is not shown. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ICM.admx (Windows PolicyDefinitions), EventViewer_DisableLinks (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Event Viewer links off'
        OffText     = 'Event Viewer links as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\EventViewer'; Name = 'MicrosoftEventVwrDisableLinks'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'StartRecentlyAddedOff'
        Name        = 'No Recently added list in Start (policy)'
        Description = 'Sets the Microsoft Group Policy Remove Recently added list from Start Menu (HideRecentlyAddedApps = 1) for the whole PC. Microsoft documents in StartMenu.admx that with this policy Start does not show the Recently added list of recently installed apps, and the matching setting in Settings is also disabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy StartMenu.admx (Windows PolicyDefinitions), HideRecentlyAddedApps (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Recently added list hidden'
        OffText     = 'Recently added list as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'HideRecentlyAddedApps'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'StartMostUsedOff'
        Name        = 'No Most used list in Start (policy)'
        Description = 'Sets the Microsoft Group Policy Show or hide Most used list from Start menu to Hide (ShowOrHideMostUsedApps = 2) for the whole PC. Microsoft documents in StartMenu.admx that Hide forces the Most used list of Start to be hidden, whatever the user settings, and the user cannot turn it back on in the Settings app. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy StartMenu.admx (Windows PolicyDefinitions), ShowOrHideMostUsedApps (Enabled, Hide = 2)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Most used list hidden'
        OffText     = 'Most used list as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'ShowOrHideMostUsedApps'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'NewAppAlertOff'
        Name        = 'No new app installed notification (policy)'
        Description = 'Sets the Microsoft Group Policy Do not show the new application installed notification (NoNewAppAlert = 1) for the whole PC. Microsoft documents in WindowsExplorer.admx that this policy removes the notification about new app associations for file types (for example *.txt) or protocols (for example http:), and that with it enabled no notification is shown when a newly installed app can handle the file type or protocol that was opened. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsExplorer.admx (Windows PolicyDefinitions), NoNewAppAlert (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'New app notification off'
        OffText     = 'New app notification as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoNewAppAlert'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RecentDocsHistoryOff'
        Name        = 'No recent documents history (policy)'
        Description = 'Sets the Microsoft Group Policy Do not keep history of recently opened documents (NoRecentDocsHistory = 1) for the whole PC. Microsoft documents in StartMenu.admx that Windows and Windows programs then do not create shortcuts to opened documents, keep existing ones but do not show them, the Recent Items menu is emptied, Windows programs do not show the shortcuts at the bottom of the File menu, and the Jump Lists of Start and the taskbar do not show recently or frequently used files, folders or sites. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy StartMenu.admx (Windows PolicyDefinitions), NoRecentDocsHistory (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Recent documents history off'
        OffText     = 'Recent documents history as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoRecentDocsHistory'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'CrossDeviceOff'
        Name        = 'No cross-device experiences (policy)'
        Description = 'Sets the Microsoft Group Policy Continue experiences on this device to Disabled (EnableCdp = 0) for the whole PC. Microsoft documents in GroupPolicy.admx that with this policy disabled the Windows device cannot be discovered by other devices and cannot take part in cross-device experiences, and that changes to this policy take effect after a restart. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy GroupPolicy.admx (Windows PolicyDefinitions), EnableCDP (Disabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Cross-device experiences off'
        OffText     = 'Cross-device experiences as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableCdp'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'LogonClearBackground'
        Name        = 'Clear sign-in background (policy)'
        Description = 'Sets the Microsoft Group Policy Show clear logon background (DisableAcrylicBackgroundOnLogon = 1) for the whole PC. Microsoft documents in Logon.admx that this policy turns off the frosted-glass (acrylic) blur effect on the sign-in background image, so the image is shown without the blur. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Logon.admx (Windows PolicyDefinitions), DisableAcrylicBackgroundOnLogon (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Sign-in background clear'
        OffText     = 'Sign-in background as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DisableAcrylicBackgroundOnLogon'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'InventoryCollectorOff'
        Name        = 'No Inventory Collector (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Inventory Collector (DisableInventory = 1) for the whole PC. Microsoft documents in AppCompat.admx that the Inventory Collector inventories apps, files, devices and drivers on the system and sends the information to Microsoft to help diagnose compatibility problems; with this policy enabled it is turned off, no data is sent, and installation data collection through the Program Compatibility Assistant is also off. Microsoft notes the policy has no effect if the Customer Experience Improvement Program is already turned off. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppCompat.admx (Windows PolicyDefinitions), AppCompatTurnOffProgramInventory (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Inventory Collector off'
        OffText     = 'Inventory Collector as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableInventory'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ProgramCompatAssistantOff'
        Name        = 'No Program Compatibility Assistant (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Program Compatibility Assistant (DisablePCA = 1) for the whole PC. Microsoft documents in AppCompat.admx that the PCA monitors the apps you run and offers recommended fixes when it detects a possible compatibility problem; with this policy enabled the PCA is turned off and you no longer get those fixes for known compatibility problems. Microsoft writes that turning it off can be useful for administrators who need better performance and already know the compatibility problems of their apps. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppCompat.admx (Windows PolicyDefinitions), AppCompatTurnOffProgramCompatibilityAssistant_2 (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Program Compatibility Assistant off'
        OffText     = 'Program Compatibility Assistant as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisablePCA'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'SettingSyncOff'
        Name        = 'No settings sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync to Enabled (DisableSettingSync = 2) for the whole PC, with the option Allow users to turn syncing on left unchecked (DisableSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that this prevents syncing to and from this PC: sync your settings is turned off and disabled, and none of the sync your settings groups are synced on the PC. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Settings sync off'
        OffText     = 'Settings sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'OneSettingsOff'
        Name        = 'No OneSettings downloads (policy)'
        Description = 'Sets the Microsoft Group Policy Disable OneSettings Downloads (DisableOneSettingsDownloads = 1) for the whole PC. Microsoft documents in DataCollection.admx that with this policy enabled Windows does not try to connect to the OneSettings service; when it is disabled or not configured, Windows periodically connects to the OneSettings service to download configuration settings. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DataCollection.admx (Windows PolicyDefinitions), DisableOneSettingsDownloads (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'OneSettings downloads off'
        OffText     = 'OneSettings downloads as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableOneSettingsDownloads'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WerLoggingOff'
        Name        = 'No Windows Error Reporting log entries (policy)'
        Description = 'Sets the Microsoft Group Policy Disable logging (LoggingDisabled = 1) for the whole PC. Microsoft documents in ErrorReporting.admx that with this policy enabled Windows Error Reporting events are not logged to the system event log; when it is disabled or not configured, Windows Error Reporting events and errors are logged to the system event log, like other Windows programs. Note: WER crash entries then no longer show up in Event Viewer. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ErrorReporting.admx (Windows PolicyDefinitions), WerNoLogging_2 / LoggingDisabled (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'WER event log entries off'
        OffText     = 'WER event log entries as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting'; Name = 'LoggingDisabled'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'PcLocationOff'
        Name        = 'Location off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off location (DisableLocation = 1) for the whole PC. Microsoft documents in Sensors.admx that with this policy enabled the location feature is turned off and all programs on this computer are prevented from using location information from it; when it is disabled or not configured, no program is prevented from using location information. Note: apps that need your location (maps, weather by position, Find my device) stop getting it. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Sensors.admx (Windows PolicyDefinitions), DisableLocation_2 / DisableLocation (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Location off'
        OffText     = 'Location as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors'; Name = 'DisableLocation'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HelpFeedbackOff'
        Name        = 'No Help feedback programs (policy)'
        Description = 'Sets two Microsoft Group Policies for your user: Turn off Help Experience Improvement Program (NoImplicitFeedback = 1) and Turn off Help Ratings (NoExplicitFeedback = 1). Microsoft documents in HelpAndSupport.admx that the Help Experience Improvement Program collects information about how customers use Windows Help so Microsoft can improve it, and with the policy enabled users cannot participate; with Help Ratings turned off, ratings controls are not added to Help content. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy HelpAndSupport.admx (Windows PolicyDefinitions), HPImplicitFeedback / NoImplicitFeedback (Enabled = 1) and HPExplicitFeedback / NoExplicitFeedback (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Help feedback programs off'
        OffText     = 'Help feedback programs as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Assistance\Client\1.0'; Name = 'NoImplicitFeedback'; Type = 'DWord'; Value = 1 }
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Assistance\Client\1.0'; Name = 'NoExplicitFeedback'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'BalloonAdsOff'
        Name        = 'No feature advertisement balloons (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off feature advertisement balloon notifications (NoBalloonFeatureAdvertisements = 1) for your user. Microsoft documents in Taskbar.admx that with this policy enabled certain notification balloons that are marked as feature advertisements are not shown; when it is disabled or not configured, feature advertisement balloons are shown. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), NoBalloonFeatureAdvertisements (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Feature advertisement balloons off'
        OffText     = 'Feature advertisement balloons as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoBalloonFeatureAdvertisements'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'NewHardwareBalloonsOff'
        Name        = 'No Found New Hardware balloons (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Found New Hardware balloons during device installation (DisableBalloonTips = 1) for the whole PC. Microsoft documents in DeviceSetup.admx that with this policy enabled Found New Hardware balloons do not appear while a device is being installed; when it is disabled or not configured, they appear while a device is being installed, unless the driver for the device suppresses them. Devices still install as before. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DeviceSetup.admx (Windows PolicyDefinitions), DeviceInstall_BalloonTips / DisableBalloonTips (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Found New Hardware balloons off'
        OffText     = 'Found New Hardware balloons as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Settings'; Name = 'DisableBalloonTips'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'TelemetryNoticeOff'
        Name        = 'No telemetry change notifications (policy)'
        Description = 'Sets the Microsoft Group Policy Configure telemetry opt-in change notifications to Disable telemetry change notifications (DisableTelemetryOptInChangeNotification = 1) for the whole PC. Microsoft documents in DataCollection.admx that this policy controls whether a device shows notifications about telemetry levels to people on first logon or when changes occur in Settings; set to Disable, the telemetry level notifications stop appearing; set to Enable or not configured, they are shown on first logon and when changes occur in Settings. It changes only the notifications, not the telemetry level. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DataCollection.admx (Windows PolicyDefinitions), ConfigureTelemetryOptInChangeNotification / DisableTelemetryOptInChangeNotification (Disable telemetry change notifications = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Telemetry change notifications off'
        OffText     = 'Telemetry change notifications as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableTelemetryOptInChangeNotification'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppDiagnosticInfoOff'
        Name        = 'Apps cannot read diagnostic info of other apps (policy)'
        Description = 'Sets the Microsoft Group Policy Let Windows apps access diagnostic information about other apps to Force Deny (LetAppsGetDiagnosticInfo = 2) for the whole PC. Microsoft documents in AppPrivacy.admx that this policy says whether Windows apps can get diagnostic information about other Windows apps, including the user name; with Force Deny, Windows apps cannot get it and the user cannot change it in Settings > Privacy; disabled or not configured, the user decides in Settings > Privacy. Apps already open take the change after you restart them or the PC. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppPrivacy.admx (Windows PolicyDefinitions), LetAppsGetDiagnosticInfo (Force Deny = 2)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Apps blocked from other apps diagnostic info'
        OffText     = 'App diagnostic info access as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsGetDiagnosticInfo'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'AppNotificationAccessOff'
        Name        = 'Apps cannot access your notifications (policy)'
        Description = 'Sets the Microsoft Group Policy Let Windows apps access notifications to Force Deny (LetAppsAccessNotifications = 2) for the whole PC. Microsoft documents in AppPrivacy.admx that this policy says whether Windows apps can access notifications; with Force Deny, Windows apps cannot access notifications and the user cannot change it in Settings > Privacy; disabled or not configured, the user decides in Settings > Privacy. Apps already open take the change after you restart them or the PC. Apps that read your notifications lose that access. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppPrivacy.admx (Windows PolicyDefinitions), LetAppsAccessNotifications (Force Deny = 2)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Apps blocked from your notifications'
        OffText     = 'App access to notifications as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsAccessNotifications'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'CopilotPolicyOff'
        Name        = 'No Windows Copilot (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Windows Copilot (TurnOffWindowsCopilot = 1) for your user. Microsoft documents in WindowsCopilot.admx that with this policy enabled users cannot use Copilot and the Copilot icon does not appear on the taskbar; when it is disabled or not configured, users can use Copilot when it is available to them. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsCopilot.admx (Windows PolicyDefinitions), TurnOffWindowsCopilot (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Windows Copilot off'
        OffText     = 'Windows Copilot as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot'; Name = 'TurnOffWindowsCopilot'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppUnpairedDevicesOff'
        Name        = 'Apps cannot talk to unpaired devices (policy)'
        Description = 'Sets the Microsoft Group Policy Let Windows apps communicate with unpaired devices to Force Deny (LetAppsSyncWithDevices = 2) for the whole PC. Microsoft documents in AppPrivacy.admx that this policy says whether Windows apps can communicate with unpaired wireless devices; with Force Deny, Windows apps cannot communicate with unpaired wireless devices and the user cannot change it in Settings > Privacy; disabled or not configured, the user decides in Settings > Privacy. Apps already open take the change after you restart them or the PC. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppPrivacy.admx (Windows PolicyDefinitions), LetAppsSyncWithDevices (Force Deny = 2)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Apps blocked from unpaired devices'
        OffText     = 'App access to unpaired devices as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsSyncWithDevices'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'MtpAutoplayOff'
        Name        = 'No AutoPlay for phones and cameras (policy)'
        Description = 'Sets the Microsoft Group Policy Disallow Autoplay for non-volume devices (NoAutoplayfornonVolume = 1) for the whole PC. Microsoft documents in AutoPlay.admx that with this policy enabled AutoPlay is not allowed for MTP devices like cameras or phones; when it is disabled or not configured, AutoPlay is enabled for non-volume devices. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AutoPlay.admx (Windows PolicyDefinitions), NoAutoplayfornonVolume (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'AutoPlay off for phones and cameras'
        OffText     = 'AutoPlay for phones and cameras as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoAutoplayfornonVolume'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'StorePinOff'
        Name        = 'No Store app pinned on the taskbar (policy)'
        Description = 'Sets the Microsoft Group Policy Do not allow pinning Store app to the Taskbar (NoPinningStoreToTaskbar = 1) for your user. Microsoft documents in Taskbar.admx that with this policy enabled users cannot pin the Store app to the taskbar, and if the Store app is already pinned it is removed from the taskbar at the next sign-in; when it is disabled or not configured, users can pin the Store app to the taskbar. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), NoPinningStoreToTaskbar (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Store not pinned on the taskbar'
        OffText     = 'Store pinning as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoPinningStoreToTaskbar'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AllBalloonsOff'
        Name        = 'No balloon notifications (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off all balloon notifications (TaskbarNoNotification = 1) for your user. Microsoft documents in Taskbar.admx that with this policy enabled no notification balloons are shown to the user; when it is disabled or not configured, notification balloons are shown to the user. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), TaskbarNoNotification (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Balloon notifications off'
        OffText     = 'Balloon notifications as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'TaskbarNoNotification'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'SpiAnimationsOff'
        Name        = 'No window and control animations (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off common control and window animations (TurnOffSPIAnimations = 1) for your user. Microsoft documents in Explorer.admx that this policy is similar to settings directly available to computer users, and that disabling animations can improve usability for users with some visual disabilities and improve performance and battery life in some scenarios. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Explorer.admx (Windows PolicyDefinitions), TurnOffSPIAnimations (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Window and control animations off'
        OffText     = 'Animations as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'TurnOffSPIAnimations'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'BgMotionAppsOff'
        Name        = 'Background apps cannot read your movements (policy)'
        Description = 'Sets the Microsoft Group Policy Let Windows apps access user movements while running in the background to Force Deny (LetAppsAccessBackgroundSpatialPerception = 2) for the whole PC. Microsoft documents in AppPrivacy.admx that this policy says whether Windows apps can access the movement of the user head, hands, motion controllers and other tracked objects while the apps are running in the background. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy AppPrivacy.admx (Windows PolicyDefinitions), LetAppsAccessBackgroundSpatialPerception (Force Deny = 2)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Background apps blocked from your movements'
        OffText     = 'Background movement access as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsAccessBackgroundSpatialPerception'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'MeteredSyncOff'
        Name        = 'No settings sync on metered connections (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync on metered connections (DisableSyncOnPaidNetwork = 1) for the whole PC. Microsoft documents in SettingSync.admx that it prevents syncing to and from this PC when on metered Internet connections, and that this turns off and disables sync your settings on metered connections on the sync your settings page in PC settings. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableSyncOnPaidNetwork (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No sync on metered connections'
        OffText     = 'Metered sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableSyncOnPaidNetwork'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'PasswordSyncOff'
        Name        = 'No password sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync passwords to Enabled (DisableCredentialsSettingSync = 2) for the whole PC, with the option Allow users to turn passwords syncing on left unchecked (DisableCredentialsSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that it prevents the passwords group from syncing to and from this PC, and that this turns off and disables the passwords group on the sync your settings page in PC settings. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableCredentialsSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Password sync off'
        OffText     = 'Password sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableCredentialsSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableCredentialsSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WinSettingsSyncOff'
        Name        = 'No other Windows settings sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync other Windows settings to Enabled (DisableWindowsSettingSync = 2) for the whole PC, with the option Allow users to turn other Windows settings syncing on left unchecked (DisableWindowsSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that it prevents the other Windows settings group from syncing to and from this PC, and that this turns off and disables the other Windows settings group on the sync your settings page in PC settings. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableWindowsSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Other Windows settings sync off'
        OffText     = 'Other Windows settings sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableWindowsSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableWindowsSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppSettingsSyncOff'
        Name        = 'No app settings sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync app settings to Enabled (DisableApplicationSettingSync = 2) for the whole PC, with the option Allow users to turn app settings syncing on left unchecked (DisableApplicationSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that it prevents the app settings group from syncing to and from this PC, and that this turns off and disables the app settings group on the sync your settings page in PC settings. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableApplicationSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'App settings sync off'
        OffText     = 'App settings sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableApplicationSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableApplicationSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ThemeSyncOff'
        Name        = 'No desktop personalization sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync desktop personalization to Enabled (DisableDesktopThemeSettingSync = 2) for the whole PC, with the option Allow users to turn desktop personalization syncing on left unchecked (DisableDesktopThemeSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that it prevents the desktop personalization group from syncing to and from this PC, and that this turns off and disables the desktop personalization group on the sync your settings page in PC settings. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisableDesktopThemeSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Desktop personalization sync off'
        OffText     = 'Desktop personalization sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableDesktopThemeSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisableDesktopThemeSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'PersonalizeSyncOff'
        Name        = 'No personalization sync (policy)'
        Description = 'Sets the Microsoft Group Policy Do not sync personalize to Enabled (DisablePersonalizationSettingSync = 2) for the whole PC, with the option Allow users to turn personalization syncing on left unchecked (DisablePersonalizationSettingSyncUserOverride = 1). Microsoft documents in SettingSync.admx that it prevents the personalize group from syncing to and from this PC, and that this turns off and disables the personalize group on the sync your settings page in PC settings. UNDO puts your old values back.'
        Source      = 'Microsoft: Group Policy SettingSync.admx (Windows PolicyDefinitions), DisablePersonalizationSettingSync (Enabled = 2, user override off = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Personalization sync off'
        OffText     = 'Personalization sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisablePersonalizationSettingSync'; Type = 'DWord'; Value = 2 }
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\SettingSync'; Name = 'DisablePersonalizationSettingSyncUserOverride'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RestartNotifOff'
        Name        = 'No auto-restart notifications for updates (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off auto-restart notifications for update installations (SetAutoRestartNotificationDisable = 1) for the whole PC. Microsoft documents in WindowsUpdate.admx that this policy controls whether users receive auto-restart notifications for update installations, including reminder and warning notifications, and that enabling it disables all auto-restart notifications. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsUpdate.admx (Windows PolicyDefinitions), AutoRestartNotificationDisable (SetAutoRestartNotificationDisable, Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Auto-restart notifications off'
        OffText     = 'Auto-restart notifications as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'SetAutoRestartNotificationDisable'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppUsageTrackOff'
        Name        = 'No app usage tracking (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off tracking of app usage (DisableMFUTracking = 1) for your user. Microsoft documents in EdgeUI.admx that this policy prevents Windows from keeping track of the apps that are used and searched most frequently; if you enable it, apps are sorted alphabetically in search results, the Search and Share panes and the drop-down app list in the Picker. If you disable it or do not configure it, Windows keeps track of the most used apps and they appear at the top. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy EdgeUI.admx (Windows PolicyDefinitions), DisableMFUTracking (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'App usage tracking off'
        OffText     = 'App usage tracking as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\EdgeUI'; Name = 'DisableMFUTracking'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'NotifCenterOff'
        Name        = 'No Action Center and notifications in the taskbar (policy)'
        Description = 'Sets the Microsoft Group Policy Remove Notifications and Action Center (DisableNotificationCenter = 1) for your user. Microsoft documents in Taskbar.admx that this policy removes Notifications and Action Center from the notification area on the taskbar; if you enable it, Notifications and Action Center are not displayed in the notification area, the user can read notifications when they appear but cannot review any notifications they miss. If you disable it or do not configure it, Notifications and Security and Maintenance are displayed on the taskbar. A reboot is required for this policy to take effect. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), DisableNotificationCenter (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Action Center removed'
        OffText     = 'Action Center as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'DisableNotificationCenter'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DiagViewerOff'
        Name        = 'No Diagnostic Data Viewer (policy)'
        Description = 'Sets the Microsoft Group Policy Disable diagnostic data viewer (DisableDiagnosticDataViewer = 1) for the whole PC. Microsoft documents in DataCollection.admx that this policy controls whether users can enable and launch the Diagnostic Data Viewer from the Diagnostic and Feedback Settings page; if you enable it, the Diagnostic Data Viewer is not enabled in the Settings page and the viewer is prevented from showing diagnostic data collected by Microsoft from the device. If you disable it or do not configure it, the Diagnostic Data Viewer is enabled in the Settings page. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DataCollection.admx (Windows PolicyDefinitions), DisableDiagnosticDataViewer (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Diagnostic Data Viewer off'
        OffText     = 'Diagnostic Data Viewer as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableDiagnosticDataViewer'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DwmAnimOff'
        Name        = 'No window animations (DWM policy)'
        Description = 'Sets the Microsoft Group Policy Do not allow window animations (DisallowAnimations = 1) for your user. Microsoft documents in DWM.admx that this policy controls the appearance of window animations such as those found when restoring, minimizing and maximizing windows; if you enable it, window animations are turned off. If you disable it or do not configure it, window animations are turned on. Changing this policy requires a log off for it to be applied. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DWM.admx (Windows PolicyDefinitions), DisallowAnimations (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Window animations off (policy)'
        OffText     = 'Window animations as before'
        Registry    = @(
            @{ Path = 'HKCU:\SOFTWARE\Policies\Microsoft\Windows\DWM'; Name = 'DisallowAnimations'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'LockAppNotifOff'
        Name        = 'No app notifications on the lock screen (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Turn off app notifications on the lock screen (DisableLockScreenAppNotifications = 1). Microsoft documents in Logon.admx that this policy lets you prevent app notifications from appearing on the lock screen; if you enable it, no app notifications are displayed on the lock screen. If you disable it or do not configure it, users can choose which apps display notifications on the lock screen. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Logon.admx (Windows PolicyDefinitions), DisableLockScreenAppNotifications (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Lock screen app notifications off'
        OffText     = 'Lock screen app notifications as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DisableLockScreenAppNotifications'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'CloudContentOff'
        Name        = 'No cloud optimized content (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Turn off cloud optimized content (DisableCloudOptimizedContent = 1). Microsoft documents in CloudContent.admx that this policy lets you turn off cloud optimized content in all Windows experiences; if you enable it, Windows experiences that use the cloud optimized content client component will present the default fallback content instead. If you disable it or do not configure it, Windows experiences will be able to use cloud optimized content. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy CloudContent.admx (Windows PolicyDefinitions), DisableCloudOptimizedContent (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Cloud optimized content off'
        OffText     = 'Cloud optimized content as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableCloudOptimizedContent'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AcctStateContentOff'
        Name        = 'No cloud consumer account state content (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Turn off cloud consumer account state content (DisableConsumerAccountStateContent = 1). Microsoft documents in CloudContent.admx that this policy lets you turn off cloud consumer account state content in all Windows experiences; if you enable it, Windows experiences that use the cloud consumer account state content client component will present the default fallback content instead. If you disable it or do not configure it, Windows experiences will be able to use cloud consumer account state content. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy CloudContent.admx (Windows PolicyDefinitions), DisableConsumerAccountStateContent (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Account state content off'
        OffText     = 'Account state content as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableConsumerAccountStateContent'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'FirstLogonAnimOff'
        Name        = 'No first sign-in animation (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Show first sign-in animation to Disabled (EnableFirstLogonAnimation = 0). Microsoft documents in Logon.admx that this policy controls whether users see the first sign-in animation when signing in to the computer for the first time, for the first user who completes the initial setup and for users added to the computer later, and whether Microsoft account users are offered the opt-in prompt for services during their first sign-in. If you disable it, users will not see the animation and Microsoft account users will not see the opt-in prompt for services. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Logon.admx (Windows PolicyDefinitions), EnableFirstLogonAnimation (Disabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'First sign-in animation off'
        OffText     = 'First sign-in animation as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableFirstLogonAnimation'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'MsgCloudSyncOff'
        Name        = 'No message cloud sync (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Allow Message Service Cloud Sync to Disabled (AllowMessageSync = 0). Microsoft documents in Messaging.admx that this policy setting allows backup and restore of cellular text messages to Microsoft cloud services. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Messaging.admx (Windows PolicyDefinitions), AllowMessageSync (Disabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Message cloud sync off'
        OffText     = 'Message cloud sync as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Messaging'; Name = 'AllowMessageSync'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'PrivacyOobeOff'
        Name        = 'No privacy settings screens at sign-in (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Do not launch privacy settings experience on user logon (DisablePrivacyExperience = 1). Microsoft documents in OOBE.admx that when signing in to a new user account for the first time, or after an upgrade in some scenarios, the user may see a screen or a series of screens asking to choose privacy settings for the account, and that if this policy is enabled the privacy experience will not launch for newly created user accounts or for accounts that would be prompted to choose their privacy settings after an upgrade. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy OOBE.admx (Windows PolicyDefinitions), DisablePrivacyExperience (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Privacy settings screens at sign-in off'
        OffText     = 'Privacy settings screens as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\OOBE'; Name = 'DisablePrivacyExperience'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'StandbyNetBattOff'
        Name        = 'No guaranteed network in standby on battery (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Allow network connectivity during connected-standby (on battery) to Disabled (DCSettingIndex = 0). Microsoft documents in Power.admx that this policy setting allows you to control the network connectivity state in standby on modern standby-capable systems, that if you disable it network connectivity in standby is not guaranteed, and that this connectivity restriction currently only applies to WLAN networks and is subject to change. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Power.admx (Windows PolicyDefinitions), DCConnectivityInStandby_2 (Disabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Network in standby on battery not guaranteed'
        OffText     = 'Network in standby as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'StandbyNetACOff'
        Name        = 'No guaranteed network in standby when plugged in (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Allow network connectivity during connected-standby (plugged in) to Disabled (ACSettingIndex = 0). Microsoft documents in Power.admx that this policy setting allows you to control the network connectivity state in standby on modern standby-capable systems, that if you disable it network connectivity in standby is not guaranteed, and that this connectivity restriction currently only applies to WLAN networks and is subject to change. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Power.admx (Windows PolicyDefinitions), ACConnectivityInStandby_2 (Disabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Network in standby when plugged in not guaranteed'
        OffText     = 'Network in standby as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'MapsSettingsTrafficOff'
        Name        = 'No unsolicited network traffic on the Offline Maps settings page (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Turn off unsolicited network traffic on the Offline Maps settings page (AllowUntriggeredNetworkTrafficOnSettingsPage = 0). Microsoft documents in WinMaps.admx that this policy setting allows you to turn on or off unsolicited network traffic on the Offline Maps page in Settings > System > Offline Maps. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WinMaps.admx (Windows PolicyDefinitions), DisallowUntriggeredNetworkOnSettingsPage (Enabled = 0)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Offline Maps settings page traffic off'
        OffText     = 'Offline Maps settings page traffic as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Maps'; Name = 'AllowUntriggeredNetworkTrafficOnSettingsPage'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'SigninAccountDetailsOff'
        Name        = 'No account details on the sign-in screen (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Block user from showing account details on sign-in (BlockUserFromShowingAccountDetailsOnSignin = 1). Microsoft documents in Logon.admx that this policy prevents the user from showing account details (email address or user name) on the sign-in screen; if you enable it, the user cannot choose to show account details on the sign-in screen; if you disable or do not configure it, the user can choose to show them. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Logon.admx (Windows PolicyDefinitions), BlockUserFromShowingAccountDetailsOnSignin (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Account details on sign-in screen blocked'
        OffText     = 'Account details on sign-in screen as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'BlockUserFromShowingAccountDetailsOnSignin'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ExplorerMenuBarOn'
        Name        = 'Always show the menu bar in File Explorer (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Display the menu bar in File Explorer (AlwaysShowClassicMenu = 1). Microsoft documents in Explorer.admx that this policy setting configures File Explorer to always display the menu bar; by default the menu bar is not displayed in File Explorer; if you enable it, the menu bar is displayed in File Explorer; if you disable or do not configure it, the menu bar is not displayed; when the menu bar is not displayed, users can access it by pressing the ALT key. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Explorer.admx (Windows PolicyDefinitions), AlwaysShowClassicMenu (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'File Explorer menu bar always shown'
        OffText     = 'File Explorer menu bar as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'AlwaysShowClassicMenu'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'FastUserSwitchHide'
        Name        = 'Hide Switch user entry points (policy)'
        Description = 'Sets for the whole PC the Microsoft Group Policy Hide entry points for Fast User Switching (HideFastUserSwitching = 1). Microsoft documents in Logon.admx that this policy setting lets you hide the Switch user interface in the Logon UI, the Start menu and the Task Manager; if you enable it, the Switch user interface is hidden from the user who is attempting to log on or is logged on to the computer that has this policy applied; if you disable or do not configure it, the Switch user interface is accessible to the user in the three locations. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Logon.admx (Windows PolicyDefinitions), HideFastUserSwitching (Enabled = 1)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Switch user entry points hidden'
        OffText     = 'Switch user entry points as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'HideFastUserSwitching'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'BalloonNotificationsOn'
        Name        = 'Classic balloon notifications instead of toasts (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Disable showing balloon notifications as toasts (EnableLegacyBalloonNotifications = 1). Microsoft documents in Taskbar.admx that this policy turns off the feature that converts balloons to toast notifications; if you enable it, system and application notifications render as balloons instead of toast notifications; Microsoft says to enable it if a specific app or system component that uses balloon notifications has compatibility issues with toast notifications; if you disable or do not configure it, all notifications appear as toast notifications. A restart is required for this policy to take effect. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), EnableLegacyBalloonNotifications (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Notifications shown as balloons (after restart)'
        OffText     = 'Notifications as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'EnableLegacyBalloonNotifications'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'TrayIconPromotionOff'
        Name        = 'No automatic promotion of new tray icons (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off automatic promotion of notification icons to the taskbar (NoSystraySystemPromotion = 1). Microsoft documents in Taskbar.admx that this policy setting lets you turn off automatic promotion of notification icons to the taskbar; if you enable it, newly added notification icons are not temporarily promoted to the taskbar; users can still configure icons to be shown or hidden in the Notification Control Panel; if you disable or do not configure it, newly added notification icons are temporarily promoted to the taskbar. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), NoSystraySystemPromotion (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'New tray icons stay hidden'
        OffText     = 'Tray icon promotion as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'NoSystraySystemPromotion'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AeroShakeOff'
        Name        = 'Turn off Aero Shake window minimizing (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off Aero Shake window minimizing mouse gesture (NoWindowMinimizingShortcuts = 1). Microsoft documents in Desktop.admx that this policy prevents windows from being minimized or restored when the active window is shaken back and forth with the mouse; if you enable it, application windows are not minimized or restored when the active window is shaken back and forth with the mouse; if you disable or do not configure it, this window minimizing and restoring gesture applies. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Desktop.admx (Windows PolicyDefinitions), NoWindowMinimizingShortcuts (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Aero Shake off'
        OffText     = 'Aero Shake as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'NoWindowMinimizingShortcuts'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ControlPanelIconView'
        Name        = 'Always open All Control Panel Items (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Always open All Control Panel Items when opening Control Panel (ForceClassicControlPanel = 1). Microsoft documents in ControlPanel.admx that this policy controls the default Control Panel view, by category or icons; if you enable it, Control Panel opens to the icon view; if you disable it, Control Panel opens to the category view; if you do not configure it, Control Panel opens to the view used in the last Control Panel session. Note: icon size depends on what the user set in the previous session. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy ControlPanel.admx (Windows PolicyDefinitions), ForceClassicControlPanel (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Control Panel opens in icon view'
        OffText     = 'Control Panel view as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'ForceClassicControlPanel'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AutocorrectOff'
        Name        = 'Turn off autocorrect misspelled words (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off autocorrect misspelled words (TurnOffAutocorrectMisspelledWords = 1). Microsoft documents in Globalization.admx that this policy turns off the autocorrect misspelled words option, which controls whether errors in typed text are corrected automatically; if you enable it, the option is locked to not autocorrect misspelled words; if you disable or do not configure it, the user is free to change the setting. It does not prevent the user or an application from changing the setting programmatically, and its availability and function depend on supported languages being enabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Globalization.admx (Windows PolicyDefinitions), TurnOffAutocorrectMisspelledWords (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Autocorrect off'
        OffText     = 'Autocorrect as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Control Panel\International'; Name = 'TurnOffAutocorrectMisspelledWords'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'TextPredictionsOff'
        Name        = 'Turn off offer text predictions as I type (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off offer text predictions as I type (TurnOffOfferTextPredictions = 1). Microsoft documents in Globalization.admx that this policy turns off the offer text predictions as I type option, which controls whether text prediction suggestions are presented to the user on the on-screen keyboard; if you enable it, the option is locked to not offer text predictions; if you disable or do not configure it, the user is free to change the setting. It does not prevent the user or an application from changing the setting programmatically, and its availability and function depend on supported languages being enabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Globalization.admx (Windows PolicyDefinitions), TurnOffOfferTextPredictions (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Text predictions off'
        OffText     = 'Text predictions as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Control Panel\International'; Name = 'TurnOffOfferTextPredictions'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HighlightMisspelledOff'
        Name        = 'Turn off highlight misspelled words (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off highlight misspelled words (TurnOffHighlightMisspelledWords = 1). Microsoft documents in Globalization.admx that this policy turns off the highlight misspelled words option, which controls whether spelling errors in typed text are highlighted; if you enable it, the option is locked to not highlight misspelled words; if you disable or do not configure it, the user is free to change the setting. It does not prevent the user or an application from changing the setting programmatically, and its availability and function depend on supported languages being enabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Globalization.admx (Windows PolicyDefinitions), TurnOffHighlightMisspelledWords (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Misspelling highlight off'
        OffText     = 'Misspelling highlight as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Control Panel\International'; Name = 'TurnOffHighlightMisspelledWords'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'InsertSpaceAfterPredictionOff'
        Name        = 'Turn off insert a space after selecting a text prediction (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off insert a space after selecting a text prediction (TurnOffInsertSpace = 1). Microsoft documents in Globalization.admx that this policy turns off the insertion of a space after selecting a text prediction, an option that controls whether a space is inserted after the user selects a text prediction candidate when using the on-screen keyboard; if you enable it, the option is locked to not insert a space after selecting a text prediction; if you disable or do not configure it, the user is free to change the setting. It does not prevent the user or an application from changing the setting programmatically, and its availability and function depend on supported languages being enabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Globalization.admx (Windows PolicyDefinitions), TurnOffInsertSpace (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No space after text prediction'
        OffText     = 'Space after text prediction as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Control Panel\International'; Name = 'TurnOffInsertSpace'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ContentViewSnippetsOff'
        Name        = 'Turn off the display of snippets in Content view mode (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Turn off the display of snippets in Content view mode (HideContentViewModeSnippets = 1). Microsoft documents in WindowsExplorer.admx that this policy setting allows you to turn off the display of snippets in Content view mode; if you enable it, File Explorer will not display snippets in Content view mode; if you disable or do not configure it, File Explorer shows snippets in Content view mode by default. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsExplorer.admx (Windows PolicyDefinitions), HideContentViewModeSnippets (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No snippets in Content view'
        OffText     = 'Content view snippets as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'HideContentViewModeSnippets'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RemoteJumpListItemsOff'
        Name        = 'Do not display or track items in Jump Lists from remote locations (policy)'
        Description = 'Sets for your user the Microsoft Group Policy Do not display or track items in Jump Lists from remote locations (NoRemoteDestinations = 1). Microsoft documents in Taskbar.admx that if you enable it, the Start menu and taskbar only track the files that the user opens locally on this computer; files that the user opens over the network from remote computers are not tracked or shown in the Jump Lists. Microsoft says to use this setting to reduce network traffic, particularly over slow network connections. It does not prevent Windows from displaying remote files that the user has explicitly pinned to the Jump Lists. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), NoRemoteDestinations (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'No remote items in Jump Lists'
        OffText     = 'Remote Jump List items as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'NoRemoteDestinations'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RemoteIndexQueriesOff'
        Name        = 'Prevent clients from querying the index remotely (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent clients from querying the index remotely (PreventRemoteQueries = 1) for the whole PC. Microsoft documents in Search.admx that if enabled, clients will be unable to query this computer index remotely, so when they are browsing network shares stored on this computer, they will not be able to search them using the index; if disabled, client search requests will use this computer index, and the default is disabled. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Search.admx (Windows PolicyDefinitions), PreventRemoteQueries (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Remote index queries blocked'
        OffText     = 'Remote index queries as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'PreventRemoteQueries'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'LocalSecurityQuestionsOff'
        Name        = 'Prevent the use of security questions for local accounts (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent the use of security questions for local accounts (NoLocalPasswordResetQuestions = 1) for the whole PC. Microsoft documents in CredUI.admx that if you turn on this policy setting, local users will not be able to set up and use security questions to reset their passwords. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy CredUI.admx (Windows PolicyDefinitions), NoLocalPasswordResetQuestions (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Local security questions off'
        OffText     = 'Local security questions as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'NoLocalPasswordResetQuestions'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DefenderScanLowCpu'
        Name        = 'Configure low CPU priority for scheduled scans (policy)'
        Description = 'Sets the Microsoft Group Policy Configure low CPU priority for scheduled scans (LowCpuPriority = 1) for the whole PC. Microsoft documents in WindowsDefender.admx that this policy setting allows you to enable or disable low CPU priority for scheduled scans; if you enable this setting, low CPU priority will be used during scheduled scans, and if you disable or do not configure it, no changes will be made to CPU priority for scheduled scans. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsDefender.admx (Windows PolicyDefinitions), Scan_LowCpuPriority / LowCpuPriority (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Scheduled scans at low CPU priority'
        OffText     = 'Scheduled scan priority as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Scan'; Name = 'LowCpuPriority'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'RestartAutoSignOnOff'
        Name        = 'No automatic sign-in and lock of the last user after a restart (policy)'
        Description = 'Sets the Microsoft Group Policy Sign-in and lock last interactive user automatically after a restart to Disabled (DisableAutomaticRestartSignOn = 1) for the whole PC. Microsoft documents in WinLogon.admx that this policy setting controls whether a device will automatically sign in and lock the last interactive user after the system restarts or after a shutdown and cold boot; if you do not configure it, it is enabled by default; if you disable it, the device does not configure automatic sign in and the user lock screen apps are not restarted after the system restarts. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WinLogon.admx (Windows PolicyDefinitions), AutomaticRestartSignOn / DisableAutomaticRestartSignOn (Disabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Automatic sign-in after restart off'
        OffText     = 'Automatic sign-in after restart as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableAutomaticRestartSignOn'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DefenderEnhancedNotifyOff'
        Name        = 'Turn off Microsoft Defender Antivirus enhanced notifications (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off enhanced notifications (DisableEnhancedNotifications = 1) for the whole PC. Microsoft documents in WindowsDefender.admx that this policy setting specifies whether Microsoft Defender Antivirus enhanced notifications display on clients; if you disable or do not configure it, they display; if you enable it, they do not display. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsDefender.admx (Windows PolicyDefinitions), Reporting_DisableEnhancedNotifications / DisableEnhancedNotifications (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Defender enhanced notifications off'
        OffText     = 'Defender enhanced notifications as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Reporting'; Name = 'DisableEnhancedNotifications'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DefenderRestorePointOn'
        Name        = 'Microsoft Defender Antivirus creates a daily system restore point before cleaning (policy)'
        Description = 'Sets the Microsoft Group Policy Create a system restore point to Enabled (DisableRestorePoint = 0) for the whole PC. Microsoft documents in WindowsDefender.admx that this policy setting allows you to create a system restore point on the computer on a daily basis prior to cleaning; if you enable this setting, a system restore point will be created; if you disable or do not configure it, a system restore point will not be created. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsDefender.admx (Windows PolicyDefinitions), Scan_DisableRestorePoint / DisableRestorePoint (Enabled = 0, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Defender daily restore point on'
        OffText     = 'Defender restore point as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender\Scan'; Name = 'DisableRestorePoint'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'StartRunAsOtherUserOn'
        Name        = 'Run as different user command shown in Start (policy)'
        Description = 'Sets the Microsoft Group Policy Show Run as different user command on Start (ShowRunAsDifferentUserInStart = 1) for your user. Microsoft documents in StartMenu.admx that this policy setting shows or hides the Run as different user command on the Start application bar; if you enable this setting, users can access the Run as different user command from Start for applications which support this functionality; if you disable or do not configure it, users cannot access the Run as different user command from Start for any applications. This setting does not prevent users from using other methods, such as the shift right-click menu on application jumplists in the taskbar, to issue the Run as different user command. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy StartMenu.admx (Windows PolicyDefinitions), ShowRunAsDifferentUserInStart / ShowRunAsDifferentUserInStart (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Run as different user shown in Start'
        OffText     = 'Run as different user as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'; Name = 'ShowRunAsDifferentUserInStart'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'MeetNowIconOff'
        Name        = 'No Meet Now icon in the notification area (policy)'
        Description = 'Sets the Microsoft Group Policy Remove the Meet Now icon (HideSCAMeetNow = 1) for your user. Microsoft documents in Taskbar.admx that this policy setting allows you to remove the Meet Now icon from the system control area; if you enable this policy setting, the Meet Now icon is not displayed in the system notification area; if you disable or do not configure this policy setting, the Meet Now icon is displayed in the system notification area. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Taskbar.admx (Windows PolicyDefinitions), HideSCAMeetNow / HideSCAMeetNow (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Meet Now icon hidden'
        OffText     = 'Meet Now icon as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'HideSCAMeetNow'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'HibernateMenuOn'
        Name        = 'Hibernate shown in the power options menu (policy)'
        Description = 'Sets the Microsoft Group Policy Show hibernate in the power options menu (ShowHibernateOption = 1) for the whole PC. Microsoft documents in WindowsExplorer.admx that this policy shows or hides hibernate from the power options menu; if you enable this policy setting, the hibernate option will be shown in the Power Options menu (as long as it is supported by the machine hardware); if you disable this policy setting, the hibernate option will never be shown in the Power Options menu; if you do not configure this policy setting, users will be able to choose if they want hibernate to show through the Power Options Control Panel. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsExplorer.admx (Windows PolicyDefinitions), ShowHibernateOption / ShowHibernateOption (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Hibernate shown in power menu'
        OffText     = 'Hibernate in power menu as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'ShowHibernateOption'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WmpMusicMetadataOff'
        Name        = 'Windows Media Player does not fetch music file media info from the Internet (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent Music File Media Information Retrieval (PreventMusicFileMetadataRetrieval = 1) for your user. Microsoft documents in WindowsMediaPlayer.admx that this policy setting allows you to prevent media information for music files from being retrieved from the Internet; if you enable this policy setting, the Player cannot automatically obtain media information from the Internet for music files such as Windows Media Audio (WMA) and MP3 files, and the Update my music files (WMA and MP3 files) by retrieving missing media info from the Internet check box in the first use dialog box and on the Privacy and Media Library tabs of the Player is not selected and is not available; if you disable or do not configure this policy setting, users can change the setting of that check box. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsMediaPlayer.admx (Windows PolicyDefinitions), PreventMusicFileMetadataRetrieval / PreventMusicFileMetadataRetrieval (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Media Player music info lookup off'
        OffText     = 'Media Player music info lookup as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventMusicFileMetadataRetrieval'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WmpDiscMetadataOff'
        Name        = 'Windows Media Player does not fetch CD and DVD media info from the Internet (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent CD and DVD Media Information Retrieval (PreventCDDVDMetadataRetrieval = 1) for your user. Microsoft documents in WindowsMediaPlayer.admx that this policy setting allows you to prevent media information for CDs and DVDs from being retrieved from the Internet; if you enable this policy setting, the Player cannot automatically obtain media information from the Internet for CDs and DVDs played by users, and the Retrieve media information for CDs and DVDs from the Internet check box on the Privacy Options tab of the first use dialog box and on the Privacy tab of the Player is not selected and is not available; if you disable or do not configure this policy setting, users can change the setting of that check box. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsMediaPlayer.admx (Windows PolicyDefinitions), PreventCDDVDMetadataRetrieval / PreventCDDVDMetadataRetrieval (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Media Player CD and DVD info lookup off'
        OffText     = 'Media Player CD and DVD info lookup as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventCDDVDMetadataRetrieval'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'DeviceMetadataAppsOff'
        Name        = 'Windows does not download apps tied to device metadata (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent automatic download of applications associated with device metadata (PreventDeviceMetadataFromNetwork = 1) for the whole PC. Microsoft documents in DeviceSetup.admx that this policy setting allows you to prevent Windows from downloading apps associated with device metadata; if you enable this policy setting, Windows does not download apps associated with device metadata for installed devices, and this policy setting overrides the setting in the Device Installation Settings dialog box (Control Panel, System and Security, System, Advanced System Settings, Hardware tab); if you disable or do not configure this policy setting, the setting in the Device Installation Settings dialog box controls whether Windows downloads apps associated with device metadata. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy DeviceSetup.admx (Windows PolicyDefinitions), DeviceMetadata_PreventDeviceMetadataFromNetwork / PreventDeviceMetadataFromNetwork (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Device metadata app downloads off'
        OffText     = 'Device metadata app downloads as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Device Metadata'; Name = 'PreventDeviceMetadataFromNetwork'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'PerfTrackOff'
        Name        = 'Windows PerfTrack responsiveness tracking off (policy)'
        Description = 'Sets the Microsoft Group Policy Enable/Disable PerfTrack to Disabled (ScenarioExecutionEnabled = 0) for the whole PC. Microsoft documents in PerformancePerftrack.admx that this policy setting specifies whether to enable or disable tracking of responsiveness events; if you enable this policy setting, responsiveness events are processed and aggregated, and the aggregated data will be transmitted to Microsoft through SQM; if you disable this policy setting, responsiveness events are not processed; if you do not configure this policy setting, the DPS will enable Windows Performance PerfTrack by default. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy PerformancePerftrack.admx (Windows PolicyDefinitions), WdiScenarioExecutionPolicy / ScenarioExecutionEnabled (Disabled = 0, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'PerfTrack responsiveness tracking off'
        OffText     = 'PerfTrack responsiveness tracking as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}'; Name = 'ScenarioExecutionEnabled'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'LegacyShutdownPipeOff'
        Name        = 'Legacy remote shutdown interface (named pipe) off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off legacy remote shutdown interface (DisableShutdownNamedPipe = 1) for the whole PC. Microsoft documents in WinInit.admx that this policy setting controls the legacy remote shutdown interface (named pipe), and that the named pipe remote shutdown interface is needed in order to shut down this system from a remote Windows XP or Windows Server 2003 system; if you enable this policy setting, the system does not create the named pipe remote shutdown interface; if you disable or do not configure this policy setting, the system creates the named pipe remote shutdown interface. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WinInit.admx (Windows PolicyDefinitions), DisableNamedPipeShutdownPolicyDescription / DisableShutdownNamedPipe (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Legacy remote shutdown interface off'
        OffText     = 'Legacy remote shutdown interface as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableShutdownNamedPipe'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WmpMediaSharingOff'
        Name        = 'Windows Media Player media sharing blocked (policy)'
        Description = 'Sets the Microsoft Group Policy Prevent Media Sharing (PreventLibrarySharing = 1) for the whole PC. Microsoft documents in WindowsMediaPlayer.admx that this policy setting allows you to prevent media sharing from Windows Media Player; if you enable this policy setting, any user on this computer is prevented from sharing digital media content from Windows Media Player with other computers and devices that are on the same network, and media sharing is disabled from Windows Media Player or from programs that depend on the Player media sharing feature; if you disable or do not configure this policy setting, anyone using Windows Media Player can turn media sharing on or off. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsMediaPlayer.admx (Windows PolicyDefinitions), PreventLibrarySharing / PreventLibrarySharing (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Media Player media sharing blocked'
        OffText     = 'Media Player media sharing as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventLibrarySharing'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ScheduledDiagnosticsOff'
        Name        = 'Windows scheduled diagnostics (maintenance troubleshooting) off (policy)'
        Description = 'Sets the Microsoft Group Policy Configure Scheduled Maintenance Behavior to Disabled (EnabledExecution = 0) for the whole PC. Microsoft documents in sdiagschd.admx that this policy determines whether scheduled diagnostics will run to proactively detect and resolve system problems; if you enable it you must choose an execution level: with detection and troubleshooting only, Windows periodically detects and troubleshoots problems and the user is notified for interactive resolution, and with detection, troubleshooting and resolution, Windows resolves some of these problems silently without user interaction; if you disable this policy setting, Windows cannot detect, troubleshoot or resolve problems on a schedule; if you do not configure it, local troubleshooting preferences take precedence, as configured in the control panel, and if none are configured, scheduled diagnostics are enabled for detection, troubleshooting and resolution by default; no reboots or service restarts are required, changes take effect immediately; the policy only takes effect when the Task Scheduler service is running. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy sdiagschd.admx (Windows PolicyDefinitions), ScheduledDiagnosticsExecutionPolicy / EnabledExecution (Disabled = 0, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Scheduled diagnostics off'
        OffText     = 'Scheduled diagnostics as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\ScheduledDiagnostics'; Name = 'EnabledExecution'; Type = 'DWord'; Value = 0 }
        )
    }

    $tweaks += @{
        Id          = 'LocationScriptingOff'
        Name        = 'Windows location scripting off (policy, your user)'
        Description = 'Sets the Microsoft Group Policy Turn off location scripting to Enabled (DisableLocationScripting = 1) for your user. Microsoft documents in Sensors.admx that this policy setting turns off scripting for the location feature; if you enable it, scripts for the location feature will not run; if you disable or do not configure it, all location scripts will run. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy Sensors.admx (Windows PolicyDefinitions), DisableLocationScripting_1 / DisableLocationScripting (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Location scripting off'
        OffText     = 'Location scripting as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\Windows\LocationAndSensors'; Name = 'DisableLocationScripting'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'WmpCodecDownloadOff'
        Name        = 'Windows Media Player automatic codec download blocked (policy, your user)'
        Description = 'Sets the Microsoft Group Policy Prevent Codec Download to Enabled (PreventCodecDownload = 1) for your user. Microsoft documents in WindowsMediaPlayer.admx that this policy setting allows you to prevent Windows Media Player from downloading codecs; if you enable it, the Player is prevented from automatically downloading codecs to your computer, and the Download codecs automatically check box on the Player tab is not available; if you disable it, codecs are automatically downloaded and the check box is not available; if you do not configure it, users can change the setting of the Download codecs automatically check box. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy WindowsMediaPlayer.admx (Windows PolicyDefinitions), PolicyCodecUpdate / PreventCodecDownload (Enabled = 1, User)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Codec download blocked'
        OffText     = 'Codec download as before'
        Registry    = @(
            @{ Path = 'HKCU:\Software\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventCodecDownload'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'ActiveHelpLinksOff'
        Name        = 'Windows Help active links (ShellExecute, Guided Help) off (policy)'
        Description = 'Sets the Microsoft Group Policy Turn off Active Help to Enabled (NoActiveHelp = 1) for the whole PC. Microsoft documents in HelpAndSupport.admx that this policy setting specifies whether active content links in trusted assistance content are rendered; by default the Help viewer renders trusted assistance content with active elements such as ShellExecute links and Guided Help links; if you enable this policy setting, active content links are not rendered: the text is displayed, but there are no clickable links for these elements; if you disable or do not configure it, the default behavior applies. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy HelpAndSupport.admx (Windows PolicyDefinitions), ActiveHelp / NoActiveHelp (Enabled = 1, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Active Help links off'
        OffText     = 'Active Help links as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Assistance\Client\1.0'; Name = 'NoActiveHelp'; Type = 'DWord'; Value = 1 }
        )
    }

    $tweaks += @{
        Id          = 'AppsUserInfoAccessOff'
        Name        = 'Apps (not desktop apps) cannot read your user name, account picture and domain (policy)'
        Description = 'Sets the Microsoft Group Policy User management of sharing user name, account picture, and domain information with apps (not desktop apps) to Enabled with Always off (AllowUserInfoAccess = 2) for the whole PC. Microsoft documents in UserProfiles.admx that with Always off users will not be able to change this setting and the user name and account picture will not be shared with apps (not desktop apps); in addition apps (not desktop apps) that have the enterprise authentication capability will not be able to retrieve the user UPN, SIP/URI and DNS; selecting this option may have a negative impact on certain enterprise software and/or line of business apps that depend on the domain information protected by this setting to connect with network resources; if you do not configure or disable this policy, the user has full control over this setting and can turn it off and on. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy UserProfiles.admx (Windows PolicyDefinitions), UserInfoAccessAction / AllowUserInfoAccess (Enabled, Always off = 2, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'User info hidden from apps'
        OffText     = 'User info sharing as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowUserInfoAccess'; Type = 'DWord'; Value = 2 }
        )
    }

    $tweaks += @{
        Id          = 'RecommendedTroubleshootingAsk'
        Name        = 'Windows recommended troubleshooting asks before it runs (policy)'
        Description = 'Sets the Microsoft Group Policy Troubleshooting: Allow users to access recommended troubleshooting for known problems to Enabled with value 2 (TroubleshootingAllowRecommendations = 2) for the whole PC. Microsoft documents in MSDT.admx that this policy setting applies recommended troubleshooting for known problems on the device; not configuring it allows the user to configure if and how recommended troubleshooting is applied; enabling it allows you to configure how recommended troubleshooting is applied on the user device, with the values 0 = turn this feature off, 1 = turn this feature off but still apply critical troubleshooting, 2 = notify users when recommended troubleshooting is available, then allow the user to run or ignore it, 3 = run recommended troubleshooting automatically and notify the user after it ran successfully, 4 = run recommended troubleshooting automatically without notifying the user, 5 = allow the user to choose their own recommended troubleshooting settings. UNDO puts your old value back.'
        Source      = 'Microsoft: Group Policy MSDT.admx (Windows PolicyDefinitions), TroubleshootingAllowRecommendations (Enabled, 2 = notify and let the user run or ignore it, Machine)'
        Group       = 'Pro'
        Gaming      = $false
        Optimize    = $false
        OnText      = 'Recommended troubleshooting asks first'
        OffText     = 'Recommended troubleshooting as before'
        Registry    = @(
            @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Troubleshooting\AllowRecommendations'; Name = 'TroubleshootingAllowRecommendations'; Type = 'DWord'; Value = 2 }
        )
    }

    if (Get-Command Set-SITweakLanguage -ErrorAction SilentlyContinue) { Set-SITweakLanguage -Tweaks $tweaks }
    $script:SITweakTableCache = $tweaks
    return $tweaks
}

