# ============================================================
#  Windows God Mode
# ============================================================

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()
[System.Windows.Forms.Application]::SetCompatibleTextRenderingDefault($false)

# -- UI Styling --------------------------------------------
$clrBg         = [System.Drawing.Color]::FromArgb(15, 15, 20)
$clrPanel      = [System.Drawing.Color]::FromArgb(24, 24, 32)
$clrCard       = [System.Drawing.Color]::FromArgb(32, 32, 44)
$clrCardHov    = [System.Drawing.Color]::FromArgb(45, 45, 60)
$clrAccent     = [System.Drawing.Color]::FromArgb(99, 102, 241)
$clrText       = [System.Drawing.Color]::FromArgb(235, 235, 245)
$clrMuted      = [System.Drawing.Color]::FromArgb(140, 140, 160)
$clrBorder     = [System.Drawing.Color]::FromArgb(55, 55, 75)

function Get-Icon([int]$hex) { return [char]::ConvertFromUtf32($hex) }

# -- Data Structure: Expanded Categories & Unique Colors ----
$settingGroups = [ordered]@{
    "System & Security" = @{
        Color = [System.Drawing.Color]::FromArgb(60, 30, 30) # Deep Red
        Items = @(
            @{ Name="System Info"; Icon=0x1F4BB; Action="shell:::{BB06C0E4-D293-4f75-8A90-CB05B6477EEE}" }
            @{ Name="Security & Maintenance"; Icon=0x1F6E1; Action="shell:::{BB64F8A7-BEE7-4E1A-AB8D-7D8273F7FDB6}" }
            @{ Name="Windows Firewall"; Icon=0x1F525; Action="shell:::{4026492F-2F69-46B8-B9BF-5654FC07E423}" }
            @{ Name="BitLocker"; Icon=0x1F512; Action="shell:::{D9EF8727-CAC2-4e60-809E-86F80A666C91}" }
            @{ Name="Power Options"; Icon=0x26A1; Action="shell:::{025A5937-A6BE-4686-A844-36FE4BEC8B6D}" }
            @{ Name="Backup & Restore"; Icon=0x1F4BE; Action="shell:::{B98A2BEA-7D42-4558-8BD1-832F41BAC6FD}" }
            @{ Name="File History"; Icon=0x1F5DA; Action="shell:::{F6B6E965-E9B2-444B-9286-10C9152EDBC5}" }
            @{ Name="Storage Spaces"; Icon=0x1F4BD; Action="control.exe /name Microsoft.StorageSpaces" }
            @{ Name="Windows Update"; Icon=0x1F504; Action="ms-settings:windowsupdate" }
        )
    }
    "Hardware & Sound" = @{
        Color = [System.Drawing.Color]::FromArgb(30, 50, 60) # Slate Blue
        Items = @(
            @{ Name="Device Manager"; Icon=0x1F5A5; Action="devmgmt.msc" }
            @{ Name="Devices & Printers"; Icon=0x1F5A8; Action="shell:::{A8A91A66-3A7D-4424-8D24-04E180695C7A}" }
            @{ Name="Sound Settings"; Icon=0x1F50A; Action="shell:::{F2DDFC82-8F12-4CDD-B7DC-D4FE1425AA4D}" }
            @{ Name="Mouse Config"; Icon=0x1F5B1; Action="control.exe main.cpl @0" }
            @{ Name="Keyboard Settings"; Icon=0x2328; Action="control.exe main.cpl @1" }
            @{ Name="Game Controllers"; Icon=0x1F3AE; Action="joy.cpl" }
            @{ Name="AutoPlay"; Icon=0x25B6; Action="control.exe /name Microsoft.AutoPlay" }
        )
    }
    "Network & Internet" = @{
        Color = [System.Drawing.Color]::FromArgb(30, 30, 60) # Deep Blue
        Items = @(
            @{ Name="Network Connections"; Icon=0x1F310; Action="shell:::{7007ACC7-3202-11D1-AAD2-00805FC1270E}" }
            @{ Name="Internet Options"; Icon=0x1F517; Action="shell:::{A3DD4F92-658A-410F-84FD-6FBBBEF2FFFE}" }
            @{ Name="Network Sharing"; Icon=0x1F4F6; Action="control.exe /name Microsoft.NetworkAndSharingCenter" }
            @{ Name="Proxy Settings"; Icon=0x1F6E1; Action="ms-settings:network-proxy" }
        )
    }
    "Personalisation" = @{
        Color = [System.Drawing.Color]::FromArgb(50, 30, 60) # Deep Purple
        Items = @(
            @{ Name="Display Settings"; Icon=0x1F5A5; Action="ms-settings:display" }
            @{ Name="Fonts Folder"; Icon=0x1F524; Action="shell:::{93412589-74D4-4E4E-AD0E-E0CB621440FD}" }
            @{ Name="Taskbar & Nav"; Icon=0x1F5D1; Action="ms-settings:taskbar" }
            @{ Name="Color Management"; Icon=0x1F3A8; Action="colorcpl.exe" }
            @{ Name="Lock Screen"; Icon=0x1F512; Action="ms-settings:lockscreen" }
            @{ Name="Desktop Icons"; Icon=0x1F5D2; Action="control.exe desk.cpl,,5" }
        )
    }
    "Ease of Access" = @{
        Color = [System.Drawing.Color]::FromArgb(30, 60, 60) # Deep Cyan
        Items = @(
            @{ Name="Ease of Access Center"; Icon=0x267F; Action="shell:::{D555645E-D4F8-4c29-A827-D93C859C4F2A}" }
            @{ Name="Magnifier"; Icon=0x1F50D; Action="magnify.exe" }
            @{ Name="On-Screen Keyboard"; Icon=0x2328; Action="osk.exe" }
            @{ Name="Narrator"; Icon=0x1F4AC; Action="Narrator.exe" }
            @{ Name="High Contrast"; Icon=0x25D0; Action="ms-settings:easeofaccess-highcontrast" }
        )
    }
    "Clock & Region" = @{
        Color = [System.Drawing.Color]::FromArgb(60, 50, 30) # Earthy Orange
        Items = @(
            @{ Name="Date & Time"; Icon=0x1F552; Action="timedate.cpl" }
            @{ Name="Region Settings"; Icon=0x1F310; Action="intl.cpl" }
            @{ Name="Language Settings"; Icon=0x1F4AC; Action="ms-settings:regionlanguage" }
        )
    }
    "Programs & Features" = @{
        Color = [System.Drawing.Color]::FromArgb(60, 30, 50) # Deep Magenta
        Items = @(
            @{ Name="Uninstall Programs"; Icon=0x1F4E6; Action="appwiz.cpl" }
            @{ Name="Windows Features"; Icon=0x2611; Action="OptionalFeatures.exe" }
            @{ Name="Default Programs"; Icon=0x1F4D6; Action="shell:::{17CD9488-1228-4B2F-88CE-4298E93E0966}" }
            @{ Name="RemoteApp/Desktop"; Icon=0x1F5A5; Action="control.exe /name Microsoft.RemoteAppAndDesktopConnections" }
        )
    }
    "Admin Tools" = @{
        Color = [System.Drawing.Color]::FromArgb(45, 45, 45) # Dark Gray
        Items = @(
            @{ Name="Event Viewer"; Icon=0x1F4D3; Action="eventvwr.msc" }
            @{ Name="Services"; Icon=0x2699; Action="services.msc" }
            @{ Name="Disk Management"; Icon=0x1F4BD; Action="diskmgmt.msc" }
            @{ Name="Task Scheduler"; Icon=0x1F5D3; Action="taskschd.msc" }
            @{ Name="Resource Monitor"; Icon=0x1F4C8; Action="resmon.exe" }
            @{ Name="Registry Editor"; Icon=0x1F527; Action="regedit.exe" }
            @{ Name="Computer Management"; Icon=0x1F5C1; Action="compmgmt.msc" }
            @{ Name="Local Group Policy"; Icon=0x1F510; Action="gpedit.msc" }
            @{ Name="System Configuration"; Icon=0x2699; Action="msconfig.exe" }
        )
    }
    "User Accounts" = @{
        Color = [System.Drawing.Color]::FromArgb(30, 60, 40) # Deep Emerald
        Items = @(
            @{ Name="User Accounts"; Icon=0x1F464; Action="shell:::{60632754-C523-4B62-B45C-4172DA012619}" }
            @{ Name="Credential Manager"; Icon=0x1F511; Action="shell:::{1206F5F1-0569-412C-8FEC-3204630DFB70}" }
            @{ Name="User Account Control"; Icon=0x1F6A7; Action="UserAccountControlSettings.exe" }
            @{ Name="Work or School"; Icon=0x1F4BC; Action="ms-settings:workplace" }
        )
    }
}

# -- Logic: Launcher ---------------------------------------
function Invoke-Setting($action) {
    try {
        if ($action -eq "godmode") {
            # Updated to create the shortcut on the user's Desktop
            $desktopPath = [System.Environment]::GetFolderPath("Desktop")
            $gmPath = Join-Path $desktopPath "GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}"
            if (-not (Test-Path $gmPath)) { New-Item -ItemType Directory -Path $gmPath | Out-Null }
            Start-Process explorer.exe $gmPath
        } elseif ($action.StartsWith("control.exe")) {
            # Handle control.exe calls specifically for better stability
            $parts = $action -split " ", 2
            if ($parts.Count -gt 1) {
                Start-Process $parts[0] $parts[1]
            } else {
                Start-Process $parts[0]
            }
        } elseif ($action -match "^(ms-settings:|shell:::|.*\.msc|.*\.exe|.*\.cpl)") {
            Start-Process $action
        } else {
            cmd /c start "" $action
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error launching: $action`n`n$_", "Launch Error")
    }
}

# -- GUI State & Components --------------------------------
$form = New-Object System.Windows.Forms.Form
$form.Text = "Windows God Mode"
$form.Size = New-Object System.Drawing.Size(960, 850)
$form.BackColor = $clrBg
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$form.StartPosition = "CenterScreen"
$form.MinimumSize = New-Object System.Drawing.Size(960, 850)

# Header (Title Bar)
$header = New-Object System.Windows.Forms.Panel
$header.Height = 70
$header.Dock = "Top"
$header.BackColor = $clrPanel

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "Windows God Mode"
$titleLabel.ForeColor = $clrText
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI Semibold", 20)
$titleLabel.AutoSize = $true
$titleLabel.Location = New-Object System.Drawing.Point(25, 15)
$header.Controls.Add($titleLabel)

$backBtn = New-Object System.Windows.Forms.Button
$backBtn.Text = "$(Get-Icon 0x2190) Back"
$backBtn.Size = New-Object System.Drawing.Size(120, 40)
$backBtn.FlatStyle = "Flat"
$backBtn.Visible = $false
$backBtn.ForeColor = $clrAccent
$backBtn.Font = New-Object System.Drawing.Font("Segoe UI Semibold", 11)
$backBtn.FlatAppearance.BorderColor = $clrAccent
$backBtn.FlatAppearance.BorderSize = 1
$backBtn.Cursor = [System.Windows.Forms.Cursors]::Hand
$header.Controls.Add($backBtn)

# Search Bar Section (Separate Panel)
$searchPanel = New-Object System.Windows.Forms.Panel
$searchPanel.Height = 85
$searchPanel.Dock = "Top"
$searchPanel.BackColor = $clrBg
$searchPanel.Padding = New-Object System.Windows.Forms.Padding(25, 15, 25, 15)

$searchLabel = New-Object System.Windows.Forms.Label
$searchLabel.Text = "Search for a setting or feature:"
$searchLabel.ForeColor = $clrMuted
$searchLabel.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$searchLabel.AutoSize = $true
$searchLabel.Location = New-Object System.Drawing.Point(25, 5)
$searchPanel.Controls.Add($searchLabel)

$searchBox = New-Object System.Windows.Forms.TextBox
$searchBox.Size = New-Object System.Drawing.Size(910, 32)
$searchBox.Location = New-Object System.Drawing.Point(25, 28)
$searchBox.Anchor = "Top, Left, Right"
$searchBox.BackColor = $clrCard
$searchBox.ForeColor = $clrText
$searchBox.BorderStyle = "FixedSingle"
$searchBox.Font = New-Object System.Drawing.Font("Segoe UI", 14)
$searchPanel.Controls.Add($searchBox)

# Footer
$footer = New-Object System.Windows.Forms.Panel
$footer.Height = 65
$footer.Dock = "Bottom"
$footer.BackColor = $clrPanel

$fullGMBtn = New-Object System.Windows.Forms.Button
$fullGMBtn.Text = "$(Get-Icon 0x2605) Open Full God Mode Folder"
$fullGMBtn.Size = New-Object System.Drawing.Size(320, 38)
$fullGMBtn.FlatStyle = "Flat"
$fullGMBtn.ForeColor = $clrAccent
$fullGMBtn.FlatAppearance.BorderColor = $clrAccent
$fullGMBtn.Cursor = [System.Windows.Forms.Cursors]::Hand
$fullGMBtn.Add_Click({ Invoke-Setting "godmode" })
$footer.Controls.Add($fullGMBtn)

# Main Container
$container = New-Object System.Windows.Forms.FlowLayoutPanel
$container.Dock = "Fill"
$container.AutoScroll = $true
$container.Padding = New-Object System.Windows.Forms.Padding(25)

# -- Layout Logic ------------------------------------------
function Update-Layout {
    $fullGMBtn.Left = ($footer.Width - $fullGMBtn.Width) / 2
    $fullGMBtn.Top = ($footer.Height - $fullGMBtn.Height) / 2
    
    $backBtn.Left = $header.Width - $backBtn.Width - 25
    $backBtn.Top = 15

    $searchBox.Width = $searchPanel.Width - 50

    $availableWidth = $container.Width - 75
    $cardWidth = [Math]::Floor($availableWidth / 3) - 20
    foreach ($ctrl in $container.Controls) {
        if ($ctrl -is [System.Windows.Forms.Button]) {
            $ctrl.Width = [Math]::Max(200, $cardWidth)
        }
    }
}

$form.Add_Resize({ Update-Layout })

# -- Navigation Logic --------------------------------------
function Show-MainView {
    $container.Controls.Clear()
    $backBtn.Visible = ($searchBox.Text.Trim() -ne "")
    $titleLabel.Text = "Windows God Mode"
    $filter = $searchBox.Text.ToLower().Trim()
    
    if ($filter -ne "") {
        $titleLabel.Text = "Search Results"
        foreach ($groupName in $settingGroups.Keys) {
            $groupData = $settingGroups[$groupName]
            foreach ($task in $groupData.Items) {
                if ($task.Name.ToLower().Contains($filter)) {
                    $btn = Create-Card $task.Name (Get-Icon $task.Icon) $groupData.Color
                    $action = $task.Action
                    $btn.Add_Click({ Invoke-Setting $action }.GetNewClosure())
                    $container.Controls.Add($btn)
                }
            }
        }
    } else {
        foreach ($groupName in $settingGroups.Keys) {
            $btn = Create-Card "$groupName" (Get-Icon 0x1F4C2) $settingGroups[$groupName].Color
            $btn.Add_Click({ Show-CategoryView $groupName }.GetNewClosure())
            $container.Controls.Add($btn)
        }
    }
    Update-Layout
}

function Show-CategoryView($name) {
    $container.Controls.Clear()
    $backBtn.Visible = $true
    $titleLabel.Text = "Category: $name"
    $groupData = $settingGroups[$name]
    foreach ($task in $groupData.Items) {
        $btn = Create-Card $task.Name (Get-Icon $task.Icon) $groupData.Color
        $action = $task.Action
        $btn.Add_Click({ Invoke-Setting $action }.GetNewClosure())
        $container.Controls.Add($btn)
    }
    Update-Layout
}

function Create-Card($text, $icon, $bgColor) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Size = New-Object System.Drawing.Size(275, 135)
    $btn.Text = "$icon`r`n`r`n$text"
    $btn.TextAlign = "MiddleCenter"
    $btn.FlatStyle = "Flat"
    $btn.BackColor = $bgColor
    $btn.ForeColor = $clrText
    $btn.FlatAppearance.BorderSize = 1
    $btn.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(60, 255, 255, 255)
    $btn.Margin = New-Object System.Windows.Forms.Padding(10)
    $btn.Font = New-Object System.Drawing.Font("Segoe UI Semibold", 10)
    $btn.Cursor = [System.Windows.Forms.Cursors]::Hand
    
    $hoverColor = [System.Drawing.Color]::FromArgb(
        [Math]::Min(255, $bgColor.R + 25),
        [Math]::Min(255, $bgColor.G + 25),
        [Math]::Min(255, $bgColor.B + 25)
    )

    $btn.Add_MouseEnter({ 
        $this.BackColor = $hoverColor 
    }.GetNewClosure())
    
    $btn.Add_MouseLeave({ 
        $this.BackColor = $bgColor 
    }.GetNewClosure())
    
    return $btn
}

$searchBox.Add_TextChanged({ Show-MainView })
$backBtn.Add_Click({ $searchBox.Text = ""; Show-MainView })

# -- Finalise ----------------------------------------------
$form.Controls.Add($container)
$form.Controls.Add($searchPanel)
$form.Controls.Add($header)
$form.Controls.Add($footer)
$form.Add_Shown({ Update-Layout })

Show-MainView
$form.ShowDialog()