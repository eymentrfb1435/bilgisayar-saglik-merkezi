#requires -Version 5.1
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Bilgisayar Sağlık Merkezi" Height="820" Width="1240"
        MinHeight="700" MinWidth="1000" WindowStartupLocation="CenterScreen"
        Background="#0B1020" Foreground="#E8EDF7" FontFamily="Segoe UI">
  <Window.Resources>
    <Style TargetType="Button">
      <Setter Property="Foreground" Value="#F5F7FF"/>
      <Setter Property="Background" Value="#233354"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Padding" Value="16,10"/>
      <Setter Property="Margin" Value="0,0,10,0"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="ButtonBorder" Background="{TemplateBinding Background}" CornerRadius="9" Padding="{TemplateBinding Padding}">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True"><Setter TargetName="ButtonBorder" Property="Opacity" Value="0.82"/></Trigger>
              <Trigger Property="IsEnabled" Value="False"><Setter TargetName="ButtonBorder" Property="Opacity" Value="0.45"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
    <Style TargetType="TabItem">
      <Setter Property="Foreground" Value="#9AA8C4"/>
      <Setter Property="FontSize" Value="14"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Margin" Value="0,0,8,0"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="TabItem">
            <Border x:Name="TabBorder" Background="Transparent" CornerRadius="8,8,0,0" Padding="16,11">
              <ContentPresenter ContentSource="Header" HorizontalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsSelected" Value="True">
                <Setter TargetName="TabBorder" Property="Background" Value="#17243C"/>
                <Setter Property="Foreground" Value="#FFFFFF"/>
              </Trigger>
              <Trigger Property="IsMouseOver" Value="True"><Setter Property="Foreground" Value="#FFFFFF"/></Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
  </Window.Resources>
  <Grid Margin="28">
    <Grid.RowDefinitions>
      <RowDefinition Height="72"/>
      <RowDefinition Height="118"/>
      <RowDefinition Height="*"/>
      <RowDefinition Height="28"/>
    </Grid.RowDefinitions>
    <Grid Grid.Row="0" Margin="0,0,0,16">
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
      <StackPanel VerticalAlignment="Center">
        <TextBlock Text="Bilgisayar Sağlık Merkezi" FontSize="25" FontWeight="Bold" Foreground="#F4F7FF"/>
        <TextBlock Text="Sistem özellikleri ve tekrarlayan Windows hataları" FontSize="13" Foreground="#91A0BD" Margin="0,4,0,0"/>
      </StackPanel>
      <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
        <Button x:Name="RefreshButton" Content="Şimdi tara" Background="#3459D4"/>
        <Button x:Name="ExportButton" Content="Raporu dışa aktar" Margin="0"/>
      </StackPanel>
    </Grid>
    <Grid Grid.Row="1" Margin="0,0,0,16">
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
      <Border Grid.Column="0" Background="#121B2D" CornerRadius="13" Padding="17" Margin="0,0,12,0">
        <StackPanel><TextBlock Text="İŞLEMCİ" FontSize="11" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="CpuSummary" Text="Okunuyor…" FontSize="15" FontWeight="SemiBold" TextWrapping="Wrap" Margin="0,9,0,0"/></StackPanel>
      </Border>
      <Border Grid.Column="1" Background="#121B2D" CornerRadius="13" Padding="17" Margin="0,0,12,0">
        <StackPanel><TextBlock Text="BELLEK" FontSize="11" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="RamSummary" Text="Okunuyor…" FontSize="15" FontWeight="SemiBold" TextWrapping="Wrap" Margin="0,9,0,0"/></StackPanel>
      </Border>
      <Border Grid.Column="2" Background="#121B2D" CornerRadius="13" Padding="17" Margin="0,0,12,0">
        <StackPanel><TextBlock Text="EKRAN KARTI" FontSize="11" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="GpuSummary" Text="Okunuyor…" FontSize="15" FontWeight="SemiBold" TextWrapping="Wrap" Margin="0,9,0,0"/></StackPanel>
      </Border>
      <Border Grid.Column="3" Background="#121B2D" CornerRadius="13" Padding="17">
        <StackPanel><TextBlock Text="TEKRARLAYAN HATA" FontSize="11" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="IssueSummary" Text="Taranıyor…" FontSize="15" FontWeight="SemiBold" TextWrapping="Wrap" Margin="0,9,0,0"/></StackPanel>
      </Border>
    </Grid>
    <TabControl Grid.Row="2" Background="Transparent" BorderThickness="0" Padding="0">
      <TabItem Header="Bilgisayar özellikleri">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="18">
          <ScrollViewer VerticalScrollBarVisibility="Auto">
            <Grid Margin="0,2,0,0">
              <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
              <StackPanel x:Name="SpecsLeft" Grid.Column="0" Margin="0,0,9,0"/>
              <StackPanel x:Name="SpecsRight" Grid.Column="1" Margin="9,0,0,0"/>
            </Grid>
          </ScrollViewer>
        </Border>
      </TabItem>
      <TabItem Header="Tekrarlayan hatalar">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <TextBlock Text="Son 14 günün olay kayıtları" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
              <TextBlock Text="Sistem ve Uygulama günlüklerindeki hata kayıtları incelenir (her günlükten en fazla 2.000 kayıt). Aynı kaynak ve olay kodu en az 3 kez görülürse burada listelenir. Bu uygulama bilgisayarınızda otomatik değişiklik yapmaz." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,6,0,0"/>
            </StackPanel>
            <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="IssuesStack"/></ScrollViewer>
          </DockPanel>
        </Border>
      </TabItem>
      <TabItem Header="Güvenlik duvarı">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <Grid>
                <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
                <StackPanel>
                  <TextBlock Text="Windows Defender Güvenlik Duvarı" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
                  <TextBlock Text="Windows'un mevcut güvenlik duvarı ayarlarını görüntüleyin." Foreground="#91A0BD" Margin="0,6,0,0"/>
                </StackPanel>
                <Button x:Name="OpenFirewallButton" Grid.Column="1" Content="Windows ayarlarını aç" Margin="12,0,0,0" VerticalAlignment="Center"/>
              </Grid>
              <TextBlock Text="Bu denetim yalnızca okuma yapar. Profil veya kural ayarları değiştirilmez. Yenile düğmesiyle durumu tekrar okuyabilirsiniz." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,12,0,0"/>
            </StackPanel>
            <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="FirewallStack"/></ScrollViewer>
          </DockPanel>
        </Border>
      </TabItem>
      <TabItem Header="Çözüm ve kapsam">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="24">
          <ScrollViewer VerticalScrollBarVisibility="Auto">
            <StackPanel MaxWidth="850" HorizontalAlignment="Left">
              <TextBlock Text="Sorunu güvenle çözmeye başlayın" FontSize="21" FontWeight="Bold" Foreground="#F2F5FF"/>
              <TextBlock Text="Her hata kartında olası nedenler ve adım adım öneriler bulunur. Önce önemli dosyalarınızı yedekleyin; BIOS, sürücü veya disk işlemlerinde bilgisayar üreticinizin yönergelerini izleyin. Donanım arızası şüphesinde teknik destek alın." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,10,0,22"/>
              <TextBlock Text="Bu sürümün okuyabildikleri" FontSize="16" FontWeight="Bold" Foreground="#EAF0FF"/>
              <TextBlock Text="Windows CIM/WMI üzerinden işletim sistemi, cihaz modeli, işlemci, bellek modülleri, grafik birimleri, diskler, anakart, BIOS, pil ve etkin ağ bağdaştırıcılarını gösterir. Erişim izni olmayan veya üretici tarafından paylaşılmayan alanlar boş görünebilir." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,8,0,18"/>
              <TextBlock Text="Hata taraması, Windows Olay Görüntüleyicisi'nin Sistem ve Uygulama günlüklerindeki son 14 günün hata kayıtlarını kullanır; her günlükten en fazla 2.000 kayıt alınır. Donanım ölçümleri (sıcaklık gibi) bu sürümde okunmaz; bu nedenle uygulama tek başına arıza teşhisi koymaz." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4"/>
              <TextBlock Text="Güvenlik Duvarı sekmesi, Windows Defender Güvenlik Duvarı'nın etki alanı, özel ve genel profillerini, varsayılan trafik davranışını ve etkin ağ türünü okur. Ayar değiştirmez; Windows ayarları bağlantısı yerleşik denetim panelini açar." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
            </StackPanel>
          </ScrollViewer>
        </Border>
      </TabItem>
    </TabControl>
    <TextBlock x:Name="StatusText" Grid.Row="3" Text="Hazırlanıyor…" Foreground="#8293B4" FontSize="12" VerticalAlignment="Bottom"/>
  </Grid>
</Window>
'@

$reader = New-Object System.Xml.XmlNodeReader ([xml]$xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)
$cpuSummary = $window.FindName('CpuSummary')
$ramSummary = $window.FindName('RamSummary')
$gpuSummary = $window.FindName('GpuSummary')
$issueSummary = $window.FindName('IssueSummary')
$statusText = $window.FindName('StatusText')
$specsLeft = $window.FindName('SpecsLeft')
$specsRight = $window.FindName('SpecsRight')
$issuesStack = $window.FindName('IssuesStack')
$firewallStack = $window.FindName('FirewallStack')
$script:computerSpecs = [ordered]@{}
$script:recurringIssues = @()
$script:firewallOverview = $null
$script:lastScan = Get-Date

function Format-SizeGB {
    param([double]$Bytes)
    if ($Bytes -le 0) { return 'Bilinmiyor' }
    return ('{0:N1} GB' -f ($Bytes / 1GB))
}

function Join-Values {
    param([object[]]$Values)
    $items = @($Values | Where-Object { $null -ne $_ -and "$($_)".Trim() -ne '' } | ForEach-Object { "$($_)".Trim() } | Select-Object -Unique)
    if ($items.Count -eq 0) { return 'Bilinmiyor' }
    return ($items -join "`n")
}

function Add-DetailRow {
    param([System.Windows.Controls.StackPanel]$Panel, [string]$Label, [string]$Value)
    $grid = New-Object System.Windows.Controls.Grid
    $grid.Margin = [System.Windows.Thickness]::new(0, 5, 0, 5)
    $labelColumn = New-Object System.Windows.Controls.ColumnDefinition
    $labelColumn.Width = [System.Windows.GridLength]::new(142)
    $valueColumn = New-Object System.Windows.Controls.ColumnDefinition
    $valueColumn.Width = [System.Windows.GridLength]::new(1, [System.Windows.GridUnitType]::Star)
    $null = $grid.ColumnDefinitions.Add($labelColumn)
    $null = $grid.ColumnDefinitions.Add($valueColumn)
    $labelText = New-Object System.Windows.Controls.TextBlock
    $labelText.Text = $Label
    $labelText.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#8293B4')
    $labelText.FontSize = 12
    $labelText.VerticalAlignment = 'Top'
    $valueText = New-Object System.Windows.Controls.TextBlock
    $valueText.Text = $Value
    $valueText.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#E4EAF6')
    $valueText.FontSize = 13
    $valueText.TextWrapping = 'Wrap'
    $valueText.VerticalAlignment = 'Top'
    [System.Windows.Controls.Grid]::SetColumn($valueText, 1)
    $null = $grid.Children.Add($labelText)
    $null = $grid.Children.Add($valueText)
    $null = $Panel.Children.Add($grid)
}

function Add-SpecCard {
    param([System.Windows.Controls.StackPanel]$Panel, [string]$Title, [System.Collections.IDictionary]$Rows)
    $border = New-Object System.Windows.Controls.Border
    $border.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#121E32')
    $border.CornerRadius = [System.Windows.CornerRadius]::new(12)
    $border.Padding = [System.Windows.Thickness]::new(17)
    $border.Margin = [System.Windows.Thickness]::new(0, 0, 0, 12)
    $stack = New-Object System.Windows.Controls.StackPanel
    $heading = New-Object System.Windows.Controls.TextBlock
    $heading.Text = $Title
    $heading.FontSize = 15
    $heading.FontWeight = 'SemiBold'
    $heading.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#F2F5FF')
    $heading.Margin = [System.Windows.Thickness]::new(0, 0, 0, 7)
    $null = $stack.Children.Add($heading)
    foreach ($row in $Rows.GetEnumerator()) { Add-DetailRow -Panel $stack -Label $row.Key -Value ([string]$row.Value) }
    $border.Child = $stack
    $null = $Panel.Children.Add($border)
}

function Get-ComputerSpecs {
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop
    $computer = Get-CimInstance Win32_ComputerSystem -ErrorAction Stop
    $processors = @(Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue)
    $gpus = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue)
    $memory = @(Get-CimInstance Win32_PhysicalMemory -ErrorAction SilentlyContinue)
    $baseboard = Get-CimInstance Win32_BaseBoard -ErrorAction SilentlyContinue | Select-Object -First 1
    $bios = Get-CimInstance Win32_BIOS -ErrorAction SilentlyContinue | Select-Object -First 1
    $physicalDisks = @(Get-CimInstance Win32_DiskDrive -ErrorAction SilentlyContinue)
    $logicalDisks = @(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -ErrorAction SilentlyContinue)
    $batteries = @(Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue)
    $adapters = @(Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' -ErrorAction SilentlyContinue)

    $cpuNames = Join-Values @($processors | ForEach-Object { $_.Name })
    $gpuNames = Join-Values @($gpus | ForEach-Object { $_.Name })
    $ramBytes = [double](($memory | Measure-Object -Property Capacity -Sum).Sum)
    $ramRows = @($memory | ForEach-Object {
        $module = '{0} · {1}' -f ($_.DeviceLocator -replace '\s+', ' ').Trim(), (Format-SizeGB ([double]$_.Capacity))
        if ($_.Speed) { $module += ' · ' + $_.Speed + ' MHz' }
        if ($_.Manufacturer) { $module += ' · ' + $_.Manufacturer.Trim() }
        $module
    })
    $gpuRows = @($gpus | ForEach-Object {
        $detail = $_.Name
        if ($_.AdapterRAM -and [double]$_.AdapterRAM -gt 0) { $detail += ' · ' + (Format-SizeGB ([double]$_.AdapterRAM)) + ' VRAM (yaklaşık)' }
        if ($_.CurrentHorizontalResolution -and $_.CurrentVerticalResolution) { $detail += ' · ' + $_.CurrentHorizontalResolution + ' × ' + $_.CurrentVerticalResolution }
        $detail
    })
    $diskRows = @($physicalDisks | ForEach-Object { '{0} · {1} · {2}' -f $_.Model, (Format-SizeGB ([double]$_.Size)), $_.InterfaceType })
    $volumeRows = @($logicalDisks | ForEach-Object {
        '{0}  Toplam {1} · Boş {2}' -f $_.DeviceID, (Format-SizeGB ([double]$_.Size)), (Format-SizeGB ([double]$_.FreeSpace))
    })
    $networkRows = @($adapters | ForEach-Object {
        $ips = @($_.IPAddress | Where-Object { $_ -notmatch ':' }) -join ', '
        '{0} · {1} · {2}' -f $_.Description, $_.MACAddress, $ips
    })
    $uptime = (Get-Date) - $os.LastBootUpTime
    $systemName = (@($computer.Manufacturer, $computer.Model) | Where-Object { $_ -and $_.Trim() -ne '' }) -join ' '
    if ([string]::IsNullOrWhiteSpace($systemName)) { $systemName = $env:COMPUTERNAME }

    $specs = [ordered]@{
        'Cihaz ve Windows' = [ordered]@{
            'Üretici / model' = $systemName
            'Bilgisayar adı' = $env:COMPUTERNAME
            'Windows sürümü' = ('{0} · sürüm {1} (derleme {2})' -f $os.Caption, $os.Version, $os.BuildNumber)
            'Sistem türü' = ('{0} · {1}' -f $os.OSArchitecture, $computer.SystemType)
            'Son açılış' = ('{0:dd.MM.yyyy HH:mm} · açık kalma {1} gün {2} saat' -f $os.LastBootUpTime, [math]::Floor($uptime.TotalDays), $uptime.Hours)
        }
        'İşlemci' = [ordered]@{
            'Model' = $cpuNames
            'Fiziksel çekirdek' = (Join-Values @($processors | ForEach-Object { $_.NumberOfCores }))
            'Mantıksal işlemci' = (Join-Values @($processors | ForEach-Object { $_.NumberOfLogicalProcessors }))
            'Azami hız' = (Join-Values @($processors | ForEach-Object { if ($_.MaxClockSpeed) { "$($_.MaxClockSpeed) MHz" } }))
        }
        'Bellek (RAM)' = [ordered]@{
            'Toplam kurulu' = (Format-SizeGB $ramBytes)
            'Windows için kullanılabilir' = (Format-SizeGB ([double]$os.FreePhysicalMemory * 1KB))
            'Bellek modülleri' = (Join-Values $ramRows)
        }
        'Grafik ve ekran' = [ordered]@{
            'Grafik birimleri' = (Join-Values $gpuRows)
            'Sürücü sürümü' = (Join-Values @($gpus | ForEach-Object { $_.DriverVersion }))
        }
        'Depolama' = [ordered]@{
            'Fiziksel diskler' = (Join-Values $diskRows)
            'Yerel bölümler' = (Join-Values $volumeRows)
        }
        'Anakart ve BIOS' = [ordered]@{
            'Anakart' = (Join-Values @($baseboard.Manufacturer, $baseboard.Product, $baseboard.Version))
            'BIOS üreticisi' = (Join-Values @($bios.Manufacturer))
            'BIOS sürümü' = (Join-Values @($bios.SMBIOSBIOSVersion))
            'BIOS tarihi' = if ($bios.ReleaseDate) { ([datetime]$bios.ReleaseDate).ToString('dd.MM.yyyy') } else { 'Bilinmiyor' }
        }
        'Pil ve ağ' = [ordered]@{
            'Pil' = if ($batteries.Count) { Join-Values @($batteries | ForEach-Object { 'Şarj {0}% · durum {1}' -f $_.EstimatedChargeRemaining, $_.BatteryStatus }) } else { 'Pil algılanmadı (masaüstü bilgisayar olabilir)' }
            'Etkin ağ bağdaştırıcıları' = (Join-Values $networkRows)
        }
    }
    return @{ Specs = $specs; Cpu = $cpuNames; Ram = (Format-SizeGB $ramBytes); Gpu = (Join-Values @($gpus | ForEach-Object { $_.Name })) }
}

function Convert-FirewallBoolean {
    param([object]$Value)
    if ($Value -eq $true) { return 'Etkin' }
    if ($Value -eq $false) { return 'Kapalı' }
    return 'Bilinmiyor'
}

function Convert-FirewallAction {
    param([object]$Action)
    switch ([string]$Action) {
        'Block' { return 'Engelle' }
        'Allow' { return 'İzin ver' }
        'NotConfigured' { return 'Politikadan belirleniyor' }
        default { if ($null -eq $Action) { return 'Bilinmiyor' }; return [string]$Action }
    }
}

function Get-FirewallOverview {
    try {
        $profiles = @(Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction Stop)
        if ($profiles.Count -eq 0) { throw 'Windows Güvenlik Duvarı profilleri bulunamadı.' }

        $profileNames = @{ Domain = 'Etki alanı profili'; Private = 'Özel ağ profili'; Public = 'Genel ağ profili' }
        $profileCards = @()
        foreach ($profile in @($profiles | Sort-Object Name)) {
            $title = if ($profileNames.ContainsKey([string]$profile.Name)) { $profileNames[[string]$profile.Name] } else { [string]$profile.Name }
            $profileCards += [pscustomobject]@{
                Name = [string]$profile.Name
                Title = $title
                Enabled = [bool]$profile.Enabled
                Inbound = [string]$profile.DefaultInboundAction
                Rows = [ordered]@{
                    'Profil durumu' = (Convert-FirewallBoolean $profile.Enabled)
                    'Gelen bağlantıların varsayılanı' = (Convert-FirewallAction $profile.DefaultInboundAction)
                    'Giden bağlantıların varsayılanı' = (Convert-FirewallAction $profile.DefaultOutboundAction)
                    'Gelen kurallar' = (Convert-FirewallBoolean $profile.AllowInboundRules)
                    'Engellenen trafik günlüğü' = (Convert-FirewallBoolean $profile.LogBlocked)
                    'Günlük dosyası' = [string]$profile.LogFileName
                }
            }
        }

        $networkProfiles = @()
        try { $networkProfiles = @(Get-NetConnectionProfile -ErrorAction Stop) } catch { $networkProfiles = @() }
        $networkNames = @{ DomainAuthenticated = 'Etki alanı'; Private = 'Özel'; Public = 'Genel' }
        $networkRows = @($networkProfiles | ForEach-Object {
            $category = if ($networkNames.ContainsKey([string]$_.NetworkCategory)) { $networkNames[[string]$_.NetworkCategory] } else { [string]$_.NetworkCategory }
            '{0} · {1}' -f $_.Name, $category
        })
        $networkSummary = if ($networkRows.Count) { Join-Values $networkRows } else { 'Bağlı ağ profili bulunamadı veya okunamadı.' }

        $disabled = @($profileCards | Where-Object { -not $_.Enabled })
        $allowInbound = @($profileCards | Where-Object { $_.Inbound -eq 'Allow' })
        $blockedInbound = @($profileCards | Where-Object { $_.Inbound -eq 'Block' })
        $recommendations = New-Object System.Collections.Generic.List[string]
        if ($disabled.Count -gt 0) {
            $disabledNames = Join-Values @($disabled | ForEach-Object { $_.Title })
            $summary = 'Dikkat: kapalı güvenlik duvarı profili var.'
            $recommendations.Add('Kapalı profilleri Windows Güvenliği > Güvenlik duvarı ve ağ koruması bölümünden inceleyin. Yönetilen bir iş/okul bilgisayarıysa yöneticinize danışın.')
            $recommendations.Add('Windows güvenlik duvarını kapalı bırakmak cihazı gelen ağ bağlantılarına karşı daha az korur. Microsoft, güvenlik duvarının etkin tutulmasını önerir.')
            $recommendations.Add('Kapalı profiller: ' + $disabledNames)
        }
        elseif ($allowInbound.Count -gt 0) {
            $summary = 'Bazı profiller gelen bağlantılara varsayılan olarak izin veriyor.'
            $recommendations.Add('Bu ayar bilinçli yapılandırılmadıysa Windows Güvenliği veya kuruluş yöneticinizle kontrol edin; genel ağlarda yalnızca gerekli uygulamalara izin veren kurallar kullanın.')
        }
        elseif ($blockedInbound.Count -eq $profileCards.Count) {
            $summary = 'Tüm profiller etkin; gelen bağlantılar varsayılan olarak engelleniyor.'
            $recommendations.Add('Temel güvenlik duvarı profilleri etkin görünüyor. Yeni uygulamalara izin verirken yalnızca güvendiğiniz uygulamaları ve gerekli ağ profillerini seçin.')
        }
        else {
            $summary = 'Profiller etkin; bazı varsayılan kurallar merkezi politikadan belirleniyor.'
            $recommendations.Add('Politikayla yönetilen profillerdeki ayarları Windows Güvenliği veya cihaz yöneticiniz üzerinden doğrulayın.')
        }

        return [pscustomobject]@{
            Available = $true
            Summary = $summary
            Profiles = $profileCards
            Networks = $networkSummary
            Recommendations = @($recommendations)
            Error = ''
        }
    }
    catch {
        return [pscustomobject]@{
            Available = $false
            Summary = 'Windows Güvenlik Duvarı durumu okunamadı.'
            Profiles = @()
            Networks = ''
            Recommendations = @('Windows PowerShell 5.1 ve NetSecurity bileşeninin kullanılabildiğini kontrol edin.', 'Yönetilen bir bilgisayarsa bu bilgileri kuruluş yöneticiniz kısıtlamış olabilir.')
            Error = $_.Exception.Message
        }
    }
}

function Get-FixGuidance {
    param([string]$Provider, [int]$Id)
    if ($Provider -match 'Kernel-Power' -and $Id -eq 41) {
        return @{ Title = 'Beklenmeyen kapanma'; Steps = "Bu kayıt genellikle kapanmanın nedenini değil, bilgisayarın düzgün kapanmadığını bildirir.`n• Sorun yük altında oluyorsa havalandırmayı ve güç bağlantılarını kontrol edin.`n• Mavi ekran oluştuysa güncel ekran kartı/yonga seti sürücülerini ve Windows güncellemelerini kontrol edin.`n• Tekrarlarsa bir teknisyene güç kaynağı, pil ve sıcaklıkları inceletin." }
    }
    if ($Provider -match 'WHEA' -or $Provider -match 'HardwareError') {
        return @{ Title = 'Donanım hata bildirimi'; Steps = "Windows işlemci veya başka bir donanımdan hata bildirimi almış.`n• Olayın saatinde yapılan yeni donanım/sürücü değişikliklerini not edin.`n• Üreticinin resmi sitesinden BIOS, yonga seti ve aygıt sürücüsü güncellemelerini kontrol edin.`n• Devam ederse önemli dosyaları yedekleyip donanım tanılama/teknik destek alın." }
    }
    if ($Provider -match 'disk|Ntfs|storahci|stornvme|iaStor' -or $Id -in @(7, 51, 55, 129, 153)) {
        return @{ Title = 'Disk veya depolama yolu hatası'; Steps = "Kayıt, depolama aygıtında ya da bağlantısında sorun olabileceğini gösteriyor.`n• Önce önemli dosyalarınızı yedekleyin.`n• Disk üreticisinin tanılama aracını çalıştırın; kablo/bağlantıyı kontrol ettirin.`n• Yönetici Komut İstemi'nde CHKDSK ancak yedek aldıktan sonra ve ne yaptığınızı biliyorsanız çalıştırılmalıdır. Hata sürerse diski teknik servise gösterin." }
    }
    if ($Provider -match 'Display|nvlddmkm|amdkmdag|igfx' -or $Id -eq 4101) {
        return @{ Title = 'Ekran sürücüsü yanıt vermedi'; Steps = "Görüntü sürücüsü kısa süreli yanıt vermemiş olabilir.`n• Windows Update veya bilgisayar üreticisinin resmi uygulamasından ekran sürücüsü güncellemelerini kontrol edin.`n• Sorun bir güncellemeden sonra başladıysa önceki kararlı sürücüye dönmeyi değerlendirin.`n• Oyun/yük altında tekrarlıyorsa sıcaklık ve güç bağlantılarını kontrol ettirin." }
    }
    if ($Provider -match 'Service Control Manager' -or $Id -in @(7000, 7001, 7009, 7031, 7034)) {
        return @{ Title = 'Windows hizmeti başlatılamadı'; Steps = "Bir Windows veya uygulama hizmeti beklenen şekilde başlamamış.`n• Olay ayrıntısındaki hizmet adını bulun ve o uygulamanın güncel olup olmadığını kontrol edin.`n• Windows'u yeniden başlatıp tekrar edip etmediğini gözlemleyin.`n• Microsoft hizmetlerini kapatmayın; üçüncü taraf uygulamaysa üreticinin onarım/kaldırma yönergelerini izleyin." }
    }
    if ($Provider -match 'WindowsUpdateClient' -or $Id -in @(20, 25, 31)) {
        return @{ Title = 'Windows güncellemesi başarısız'; Steps = "Güncelleme daha sonra başarıyla yüklenmiş olabilir; önce Windows Update geçmişini kontrol edin.`n• Ayarlar > Windows Update bölümünden yeniden denetleyin.`n• Bilgisayarı yeniden başlatıp güncellemeyi tekrar deneyin.`n• Aynı güncelleme sürekli hata veriyorsa olay ayrıntısındaki hata kodunu Microsoft destek sayfalarında arayın." }
    }
    if ($Provider -match 'Application Error' -or $Id -eq 1000) {
        return @{ Title = 'Uygulama çökmesi'; Steps = "Olay ayrıntısındaki uygulama adını ve sürümünü kontrol edin.`n• Uygulamayı ve Windows'u güncelleyin; sorun sürerse uygulamanın Ayarlar/Programlar bölümündeki Onar seçeneğini deneyin.`n• Belirli bir dosyayla oluyorsa o dosyanın yedeğini açın.`n• Üçüncü taraf uygulamalarda üretici desteğine olay saatini ve hata kodunu iletin." }
    }
    if ($Provider -match 'DistributedCOM' -and $Id -eq 10016) {
        return @{ Title = 'Bileşen izin kaydı'; Steps = "DistributedCOM 10016 kayıtları birçok Windows sisteminde görülebilir ve tek başına arıza anlamına gelmeyebilir.`n• Bilgisayarda belirti yoksa kayıt için kayıt defteri veya izin değişikliği yapmayın.`n• Belirli bir uygulama çalışmıyorsa önce uygulama/Windows güncellemelerini ve uygulama onarımını deneyin." }
    }
    if ($Id -eq 1001 -or $Provider -match 'BugCheck') {
        return @{ Title = 'Mavi ekran / çökme kaydı'; Steps = "Windows bir sistem çökmesi kaydetmiş.`n• Olay saatindeki hata kodunu not edin; yeni sürücü veya donanım değişikliği varsa gözden geçirin.`n• Windows ve üreticinin resmi sürücü güncellemelerini kontrol edin.`n• Tekrarlıyorsa önemli dosyaları yedekleyip döküm dosyasıyla teknik destek alın." }
    }
    return @{ Title = 'Kaynağa özel inceleme'; Steps = "• Kartta görünen sağlayıcı adını ve olay kodunu not edin.`n• Olay Görüntüleyicisi'nde aynı saatli kaydın Genel ve Ayrıntılar sekmelerini açın.`n• Sorun bir aygıt/uygulamayla ilişkiliyse üreticinin resmi güncelleme ve onarım adımlarını izleyin.`n• Kayıtlar sürüyor veya bilgisayar davranışını etkiliyorsa raporu teknik destekle paylaşın." }
}

function Get-RecurringIssues {
    $start = (Get-Date).AddDays(-14)
    $events = @()
    $readErrors = @()
    foreach ($logName in @('System', 'Application')) {
        try {
            $events += @(Get-WinEvent -FilterHashtable @{ LogName = $logName; Level = 2; StartTime = $start } -MaxEvents 2000 -ErrorAction Stop)
        }
        catch {
            if ($_.FullyQualifiedErrorId -notlike 'NoMatchingEventsFound*') { $readErrors += $logName }
        }
    }
    $recurring = @($events | Group-Object { '{0}|{1}' -f $_.ProviderName, $_.Id } | Where-Object { $_.Count -ge 3 } | Sort-Object Count -Descending)
    $items = @()
    foreach ($group in $recurring) {
        $latest = $group.Group | Sort-Object TimeCreated -Descending | Select-Object -First 1
        $provider = [string]$latest.ProviderName
        $eventId = [int]$latest.Id
        $message = ([string]$latest.Message -replace '\s+', ' ').Trim()
        if ($message.Length -gt 340) { $message = $message.Substring(0, 337) + '…' }
        $guidance = Get-FixGuidance -Provider $provider -Id $eventId
        $items += [pscustomobject]@{
            Provider = $provider
            Id = $eventId
            Count = $group.Count
            Latest = $latest.TimeCreated
            LogName = $latest.LogName
            Title = $guidance.Title
            Steps = $guidance.Steps
            Message = $message
        }
    }
    return @{ Items = $items; ReadErrors = @($readErrors | Select-Object -Unique); Start = $start }
}

function Add-IssueCard {
    param([object]$Issue)
    $border = New-Object System.Windows.Controls.Border
    $border.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#17243A')
    $border.CornerRadius = [System.Windows.CornerRadius]::new(12)
    $border.Padding = [System.Windows.Thickness]::new(18)
    $border.Margin = [System.Windows.Thickness]::new(0, 0, 0, 12)
    $stack = New-Object System.Windows.Controls.StackPanel
    $title = New-Object System.Windows.Controls.TextBlock
    $title.Text = '{0}  ·  Olay {1}' -f $Issue.Provider, $Issue.Id
    $title.FontSize = 16
    $title.FontWeight = 'Bold'
    $title.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#F3F6FF')
    $null = $stack.Children.Add($title)
    $meta = New-Object System.Windows.Controls.TextBlock
    $meta.Text = 'Son 14 günde {0} kez · Son kayıt {1:dd.MM.yyyy HH:mm} · {2}' -f $Issue.Count, $Issue.Latest, $Issue.LogName
    $meta.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#8FA2C5')
    $meta.Margin = [System.Windows.Thickness]::new(0, 5, 0, 10)
    $null = $stack.Children.Add($meta)
    $kind = New-Object System.Windows.Controls.TextBlock
    $kind.Text = $Issue.Title
    $kind.FontSize = 14
    $kind.FontWeight = 'SemiBold'
    $kind.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#9EB8FF')
    $null = $stack.Children.Add($kind)
    $message = New-Object System.Windows.Controls.TextBlock
    $message.Text = 'Son kaydın özeti: ' + $(if ($Issue.Message) { $Issue.Message } else { 'Ayrıntılı ileti bulunamadı.' })
    $message.TextWrapping = 'Wrap'
    $message.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#C0CBE0')
    $message.Margin = [System.Windows.Thickness]::new(0, 7, 0, 12)
    $null = $stack.Children.Add($message)
    $steps = New-Object System.Windows.Controls.TextBlock
    $steps.Text = $Issue.Steps
    $steps.TextWrapping = 'Wrap'
    $steps.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#D5DDF0')
    $steps.FontSize = 13
    $null = $stack.Children.Add($steps)
    $border.Child = $stack
    $null = $issuesStack.Children.Add($border)
}

function Update-Interface {
    $specsLeft.Children.Clear()
    $specsRight.Children.Clear()
    $leftKeys = @('Cihaz ve Windows', 'İşlemci', 'Bellek (RAM)', 'Grafik ve ekran')
    foreach ($key in $script:computerSpecs.Keys) {
        $target = if ($key -in $leftKeys) { $specsLeft } else { $specsRight }
        Add-SpecCard -Panel $target -Title $key -Rows $script:computerSpecs[$key]
    }
    $issuesStack.Children.Clear()
    if ($script:recurringIssues.Count -eq 0) {
        $empty = New-Object System.Windows.Controls.Border
        $empty.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#17243A')
        $empty.CornerRadius = [System.Windows.CornerRadius]::new(12)
        $empty.Padding = [System.Windows.Thickness]::new(20)
        $emptyText = New-Object System.Windows.Controls.TextBlock
        $emptyText.Text = 'Bu taramada, seçilen günlüklerde aynı kaynak ve olay koduyla en az 3 kez tekrarlanan hata bulunmadı. Bu, bilgisayarda hiçbir sorun olmadığı anlamına gelmez; belirtiler varsa onları da inceleyin.'
        $emptyText.TextWrapping = 'Wrap'
        $emptyText.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#C0CBE0')
        $empty.Child = $emptyText
        $null = $issuesStack.Children.Add($empty)
    }
    else {
        foreach ($issue in $script:recurringIssues) { Add-IssueCard -Issue $issue }
    }
    Update-FirewallInterface
}

function Update-FirewallInterface {
    $firewallStack.Children.Clear()
    if ($null -eq $script:firewallOverview) { return }

    if (-not $script:firewallOverview.Available) {
        $unavailableRows = [ordered]@{
            'Durum' = $script:firewallOverview.Summary
            'Ayrıntı' = $script:firewallOverview.Error
            'Önerilen adım' = ($script:firewallOverview.Recommendations -join "`n")
        }
        Add-SpecCard -Panel $firewallStack -Title 'Bilgi alınamadı' -Rows $unavailableRows
        return
    }

    $summaryRows = [ordered]@{
        'Genel durum' = $script:firewallOverview.Summary
        'Etkin ağ profili' = $script:firewallOverview.Networks
    }
    Add-SpecCard -Panel $firewallStack -Title 'Genel görünüm' -Rows $summaryRows

    foreach ($profile in $script:firewallOverview.Profiles) {
        Add-SpecCard -Panel $firewallStack -Title $profile.Title -Rows $profile.Rows
    }

    $recommendationRows = [ordered]@{}
    for ($i = 0; $i -lt $script:firewallOverview.Recommendations.Count; $i++) {
        $recommendationRows[('Öneri {0}' -f ($i + 1))] = $script:firewallOverview.Recommendations[$i]
    }
    Add-SpecCard -Panel $firewallStack -Title 'Güvenlik notları' -Rows $recommendationRows
}

function New-ReportText {
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add('BİLGİSAYAR SAĞLIK MERKEZİ - RAPOR')
    $lines.Add(('Oluşturulma: {0:dd.MM.yyyy HH:mm}' -f (Get-Date)))
    $lines.Add('')
    foreach ($category in $script:computerSpecs.GetEnumerator()) {
        $lines.Add('[' + $category.Key + ']')
        foreach ($row in $category.Value.GetEnumerator()) { $lines.Add($row.Key + ': ' + $row.Value) }
        $lines.Add('')
    }
    $lines.Add('[Windows Defender Güvenlik Duvarı]')
    if ($null -eq $script:firewallOverview -or -not $script:firewallOverview.Available) {
        $lines.Add('Durum okunamadı.')
        if ($script:firewallOverview -and $script:firewallOverview.Error) { $lines.Add('Ayrıntı: ' + $script:firewallOverview.Error) }
    }
    else {
        $lines.Add('Genel durum: ' + $script:firewallOverview.Summary)
        $lines.Add('Etkin ağ profili: ' + $script:firewallOverview.Networks)
        foreach ($profile in $script:firewallOverview.Profiles) {
            $lines.Add('[' + $profile.Title + ']')
            foreach ($row in $profile.Rows.GetEnumerator()) { $lines.Add($row.Key + ': ' + $row.Value) }
        }
        foreach ($recommendation in $script:firewallOverview.Recommendations) { $lines.Add('Öneri: ' + $recommendation) }
    }
    $lines.Add('')
    $lines.Add('[Tekrarlayan olaylar - son 14 gün]')
    if ($script:recurringIssues.Count -eq 0) { $lines.Add('Eşik değerini karşılayan tekrarlayan hata bulunmadı.') }
    foreach ($issue in $script:recurringIssues) {
        $lines.Add(('{0} | Olay {1} | {2} tekrar | Son: {3:dd.MM.yyyy HH:mm}' -f $issue.Provider, $issue.Id, $issue.Count, $issue.Latest))
        $lines.Add($issue.Title)
        $lines.Add('Özet: ' + $issue.Message)
        $lines.Add($issue.Steps)
        $lines.Add('')
    }
    return ($lines -join [Environment]::NewLine)
}

function Start-Scan {
    $statusText.Text = 'Sistem bilgileri, hata kayıtları ve güvenlik duvarı durumu okunuyor…'
    $window.Cursor = [System.Windows.Input.Cursors]::Wait
    try {
        $result = Get-ComputerSpecs
        $script:computerSpecs = $result.Specs
        $cpuSummary.Text = $result.Cpu
        $ramSummary.Text = $result.Ram
        $gpuSummary.Text = $result.Gpu
    }
    catch {
        $script:computerSpecs = [ordered]@{ 'Okuma hatası' = [ordered]@{ 'Ayrıntı' = $_.Exception.Message } }
        $cpuSummary.Text = 'Bilgi okunamadı'
        $ramSummary.Text = 'Bilgi okunamadı'
        $gpuSummary.Text = 'Bilgi okunamadı'
    }
    try {
        $diagnostics = Get-RecurringIssues
        $script:recurringIssues = @($diagnostics.Items)
        $issueSummary.Text = if ($script:recurringIssues.Count -eq 0) { 'Tekrarlayan hata bulunmadı' } else { '{0} hata grubu bulundu' -f $script:recurringIssues.Count }
        if ($diagnostics.ReadErrors.Count -gt 0) {
            $script:recurringIssues = @($script:recurringIssues)
            $statusText.Text = 'Tarama tamamlandı. Okunamayan günlükler: ' + ($diagnostics.ReadErrors -join ', ')
        }
        else { $statusText.Text = 'Son tarama: {0:dd.MM.yyyy HH:mm} · Son 14 gün incelendi' -f (Get-Date) }
    }
    catch {
        $script:recurringIssues = @()
        $issueSummary.Text = 'Hata günlükleri okunamadı'
        $statusText.Text = 'Windows olay günlükleri okunamadı: ' + $_.Exception.Message
    }
    $script:firewallOverview = Get-FirewallOverview
    $script:lastScan = Get-Date
    Update-Interface
    $window.Cursor = [System.Windows.Input.Cursors]::Arrow
}

$window.FindName('RefreshButton').Add_Click({ Start-Scan })
$window.FindName('OpenFirewallButton').Add_Click({
    try { Start-Process -FilePath 'control.exe' -ArgumentList 'firewall.cpl' }
    catch { $statusText.Text = 'Windows Güvenlik Duvarı açılamadı: ' + $_.Exception.Message }
})
$window.FindName('ExportButton').Add_Click({
    $dialog = New-Object Microsoft.Win32.SaveFileDialog
    $dialog.Title = 'Bilgisayar raporunu kaydet'
    $dialog.Filter = 'Metin raporu (*.txt)|*.txt'
    $dialog.FileName = 'Bilgisayar-Raporu-{0}.txt' -f (Get-Date -Format 'yyyyMMdd-HHmm')
    if ($dialog.ShowDialog() -eq $true) {
        try {
            [System.IO.File]::WriteAllText($dialog.FileName, (New-ReportText), [System.Text.UTF8Encoding]::new($true))
            $statusText.Text = 'Rapor kaydedildi: ' + $dialog.FileName
        }
        catch { $statusText.Text = 'Rapor kaydedilemedi: ' + $_.Exception.Message }
    }
})

$window.Add_ContentRendered({ Start-Scan })
$null = $window.ShowDialog()
