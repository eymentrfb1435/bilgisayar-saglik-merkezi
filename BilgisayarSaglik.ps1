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
        <TextBlock Text="Sistem durumu, Windows güvenliği ve tekrarlayan hatalar" FontSize="13" Foreground="#91A0BD" Margin="0,4,0,0"/>
      </StackPanel>
      <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
        <CheckBox x:Name="IncludeSensitiveReportDetailsCheckBox" Content="Ağ ve hata ayrıntıları" ToolTip="Dışa aktarılan rapora bilgisayar adı, ağ adı, IP/MAC adresleri ve ham olay iletilerini ekler." IsChecked="False" Foreground="#AAB8D0" Margin="0,0,14,0" VerticalAlignment="Center"/>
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
      <TabItem Header="Sağlık özeti">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <TextBlock Text="Bu taramada öne çıkanlar" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
              <TextBlock Text="Disk alanı, bellek, Windows Defender, güvenlik duvarı ve tekrarlayan olay kayıtlarından oluşturulan bulgular. Aşağıdaki süreç listesi yalnızca tarama anındaki RAM kullanımını gösterir; rapora eklenmez." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,6,0,0"/>
              <StackPanel Orientation="Horizontal" Margin="0,10,0,0">
                <Button x:Name="OpenStorageSettingsButton" Content="Depolama ayarlarını aç" Background="#233354"/>
                <Button x:Name="OpenStartupSettingsButton" Content="Başlangıç uygulamaları" Background="#233354"/>
                <Button x:Name="CreateBatteryReportButton" Content="Pil raporu oluştur" IsEnabled="False" ToolTip="Windows'un pil kullanım raporunu seçtiğiniz konuma kaydeder." Background="#233354" Margin="0"/>
              </StackPanel>
            </StackPanel>
            <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel>
              <StackPanel x:Name="HealthStack"/>
              <StackPanel x:Name="ProcessStack"/>
            </StackPanel></ScrollViewer>
          </DockPanel>
        </Border>
      </TabItem>
      <TabItem Header="Aygıt sorunları">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <TextBlock Text="Windows Aygıt Yöneticisi bulguları" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
              <TextBlock Text="Windows'un hata kodu verdiği takılı aygıtlar listelenir. Kullanıcı tarafından kapatılmış veya bağlı olmayan aygıtlar sorun listesine alınmaz. Sürücü değişikliklerini yalnızca cihaz üreticisinin resmî kaynağından yapın." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,6,0,0"/>
              <Button x:Name="OpenDeviceManagerButton" Content="Aygıt Yöneticisi'ni aç" HorizontalAlignment="Left" Margin="0,10,0,0" Background="#233354"/>
            </StackPanel>
            <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="DeviceStack"/></ScrollViewer>
          </DockPanel>
        </Border>
      </TabItem>
      <TabItem Header="Tekrarlayan hatalar">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <TextBlock Text="Son 14 günün olay kayıtları" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
              <TextBlock Text="Sistem, Uygulama ve Windows Update kayıt günlüğü kullanılabiliyorsa buradaki kritik/hata olayları taranır (günlük başına en fazla 2.000 kayıt). Aynı kaynak, olay kodu ve günlükte en az 3 kez görülenler listelenir. Bu uygulama bilgisayarınızda otomatik değişiklik yapmaz." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,6,0,0"/>
              <StackPanel Orientation="Horizontal" Margin="0,10,0,0">
                <Button x:Name="OpenWindowsUpdateButton" Content="Windows Update ayarlarını aç" Background="#233354"/>
                <Button x:Name="OpenEventViewerButton" Content="Olay Görüntüleyicisi'ni aç" Background="#233354"/>
                <Button x:Name="OpenReliabilityMonitorButton" Content="Güvenilirlik Geçmişi" Background="#233354" Margin="0"/>
              </StackPanel>
            </StackPanel>
            <ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel x:Name="IssuesStack"/></ScrollViewer>
          </DockPanel>
        </Border>
      </TabItem>
      <TabItem Header="Koruma">
        <Border Background="#10192A" CornerRadius="0,12,12,12" Padding="20">
          <DockPanel>
            <StackPanel DockPanel.Dock="Top" Margin="0,0,0,16">
              <Grid>
                <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
                <StackPanel>
                  <TextBlock Text="Windows güvenlik koruması" FontSize="19" FontWeight="Bold" Foreground="#F2F5FF"/>
                  <TextBlock Text="Defender Antivirus ve Güvenlik Duvarı'nın mevcut durumunu görüntüleyin." Foreground="#91A0BD" Margin="0,6,0,0"/>
                </StackPanel>
                <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                  <Button x:Name="OpenWindowsSecurityButton" Content="Windows Güvenliği" Background="#233354"/>
                  <Button x:Name="OpenFirewallButton" Content="Güvenlik duvarı ayarları" Background="#233354" Margin="0"/>
                </StackPanel>
              </Grid>
              <Button x:Name="OpenEncryptionSettingsButton" Content="Cihaz şifreleme ayarlarını aç" HorizontalAlignment="Left" Margin="0,10,0,0" Background="#233354"/>
              <Button x:Name="OpenTpmButton" Content="TPM yönetimini aç" HorizontalAlignment="Left" Margin="0,8,0,0" Background="#233354"/>
              <Button x:Name="OpenRemoteDesktopSettingsButton" Content="Uzak Masaüstü ayarlarını aç" HorizontalAlignment="Left" Margin="0,8,0,0" Background="#233354"/>
              <TextBlock Text="Bu denetim yalnızca okuma yapar. Koruma veya kural ayarları değiştirilmez. Windows Güvenliği ayrıntılı koruma durumunu, Güvenlik Duvarı ayarları ise profil ilkelerini açar." TextWrapping="Wrap" Foreground="#91A0BD" Margin="0,12,0,0"/>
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
              <TextBlock Text="Windows CIM/WMI üzerinden işletim sistemi, cihaz modeli, işlemci, bellek modülleri, grafik birimleri, diskler, anakart, BIOS, pil, ağ bağdaştırıcıları, başlangıç kayıtları, IP yapılandırması, ağ geçidi ve DNS bilgilerini gösterir. Ayrıca listelenen son KB düzeltmesini, Windows Update hizmetlerini, BitLocker birimlerini, TPM'yi ve erişilebilirse Güvenli Önyükleme durumunu gösterir. Gizli anahtarlar ekranda veya raporda gösterilmez. KB listesi tüm güncelleme geçmişini kapsamayabilir. Erişim izni olmayan veya üretici tarafından paylaşılmayan alanlar boş görünebilir." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,8,0,18"/>
              <TextBlock Text="Hata taraması, Sistem ve Uygulama günlüklerinin ve etkinse Windows Update günlüğünün son 14 gündeki kritik/hata kayıtlarını kullanır; her günlükten en fazla 2.000 kayıt alınır. Donanım ölçümleri (sıcaklık gibi) bu sürümde okunmaz; bu nedenle uygulama tek başına arıza teşhisi koymaz." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4"/>
              <TextBlock Text="Aygıt sorunları sekmesi, Windows Aygıt Yöneticisi hata kodlarını okur. Bilerek devre dışı bırakılan veya bağlı olmayan aygıtlar sorun listesine eklenmez. Sürücü önerileri üreticinin resmî kaynaklarına yönlendirir." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
              <TextBlock Text="Rapor dışa aktarımında bilgisayar adı, ağ adı, IP/MAC adresleri ve ham olay iletileri varsayılan olarak gizlenir. Bunları rapora eklemek için üstteki seçeneği işaretleyin." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
              <TextBlock Text="Pil raporu, Windows'un topladığı pil kapasitesi ve kullanım geçmişini gösterir. Raporu yalnızca ilgili düğmeye bastığınızda ve kaydetme konumunu seçtiğinizde üretir; dosya paylaşılmadan önce içeriğini gözden geçirin." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
              <TextBlock Text="Başlangıç, BitLocker ve TPM durumları yalnızca okunur. Güvenli Önyükleme denetimi yönetici izni gerektirebilir; izin veya UEFI desteği yoksa sonuç okunamadı olarak görünür. Windows'un başlangıç ayarları etkin/devre dışı durumunu gösterir. Kurtarma anahtarları ve TPM kimlik doğrulama değerleri ekranda gösterilmez." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
              <TextBlock Text="Koruma sekmesi, Windows Defender Antivirus, Güvenlik Duvarı profilleri ve Uzak Masaüstü'nün yerel bağlantı ayarını okur. Uzak Masaüstü ayarı tek başına dış ağdan erişilebilirlik anlamına gelmez; Windows ilkeleri ve güvenlik duvarı da geçerlidir. Ayar değiştirmez; bağlantılar yerleşik Windows ekranlarını açar." TextWrapping="Wrap" FontSize="14" Foreground="#B2BED4" Margin="0,18,0,0"/>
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
$batteryReportButton = $window.FindName('CreateBatteryReportButton')
$specsLeft = $window.FindName('SpecsLeft')
$specsRight = $window.FindName('SpecsRight')
$issuesStack = $window.FindName('IssuesStack')
$firewallStack = $window.FindName('FirewallStack')
$healthStack = $window.FindName('HealthStack')
$processStack = $window.FindName('ProcessStack')
$deviceStack = $window.FindName('DeviceStack')
$script:computerSpecs = [ordered]@{}
$script:computerSnapshot = $null
$script:recurringIssues = @()
$script:firewallOverview = $null
$script:defenderOverview = $null
$script:remoteAccessOverview = $null
$script:healthFindings = @()
$script:processOverview = $null
$script:deviceOverview = $null
$script:lastScan = Get-Date
$script:scanInProgress = $false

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
    $storageHealth = @()
    try { $storageHealth = @(Get-PhysicalDisk -ErrorAction Stop) } catch { $storageHealth = @() }
    $batteries = @(Get-CimInstance Win32_Battery -ErrorAction SilentlyContinue)
    $bitLockerVolumes = @()
    $bitLockerAvailable = $false
    try { $bitLockerVolumes = @(Get-BitLockerVolume -ErrorAction Stop | Where-Object { $_.MountPoint }); $bitLockerAvailable = $true } catch { $bitLockerVolumes = @() }
    $startupCommands = @()
    $startupAvailable = $false
    try { $startupCommands = @(Get-CimInstance -ClassName Win32_StartupCommand -ErrorAction Stop); $startupAvailable = $true } catch { $startupCommands = @() }
    $tpmStatus = $null
    try {
        $tpm = Get-Tpm -ErrorAction Stop | Select-Object -Property TpmPresent, TpmReady, TpmEnabled, TpmActivated
        $tpmStatus = [pscustomobject]@{
            Available = $true
            Present = [bool]$tpm.TpmPresent
            Ready = [bool]$tpm.TpmReady
            Enabled = [bool]$tpm.TpmEnabled
            Activated = [bool]$tpm.TpmActivated
        }
    }
    catch { $tpmStatus = [pscustomobject]@{ Available = $false; Present = $false; Ready = $false; Enabled = $false; Activated = $false } }
    $secureBootAvailable = $false
    $secureBootEnabled = $null
    $secureBootSummary = 'Yönetici izni olmadan okunamadı veya UEFI desteklenmiyor.'
    try {
        $secureBootEnabled = [bool](Confirm-SecureBootUEFI -ErrorAction Stop)
        $secureBootAvailable = $true
        $secureBootSummary = if ($secureBootEnabled) { 'Açık' } else { 'Kapalı' }
    }
    catch {
        if ($_.Exception.Message -match 'denied|privileges|izin') { $secureBootSummary = 'Yönetici izni gerekli olabilir.' }
        else { $secureBootSummary = 'UEFI/BIOS desteği yok veya durum okunamadı.' }
    }
    $latestQuickFix = $null
    try { $latestQuickFix = Get-HotFix -ErrorAction Stop | Where-Object { $_.InstalledOn } | Sort-Object { [datetime]$_.InstalledOn } -Descending | Select-Object -First 1 } catch { $latestQuickFix = $null }
    $updateServiceRows = @()
    try {
        $updateServices = @(Get-Service -Name 'wuauserv', 'bits' -ErrorAction SilentlyContinue)
        $updateServiceRows = @($updateServices | ForEach-Object {
            $serviceState = switch ([string]$_.Status) {
                'Running' { 'Çalışıyor' }
                'Stopped' { 'Durdurulmuş' }
                'StartPending' { 'Başlatılıyor' }
                'StopPending' { 'Durduruluyor' }
                default { [string]$_.Status }
            }
            '{0}: {1}' -f $_.DisplayName, $serviceState
        })
    }
    catch { $updateServiceRows = @() }
    $adapters = @(Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=True' -ErrorAction SilentlyContinue)
    $ipConfigurations = @()
    try { $ipConfigurations = @(Get-NetIPConfiguration -ErrorAction Stop | Where-Object { $_.InterfaceAlias }) } catch { $ipConfigurations = @() }
    $activeNetAdapters = @()
    try { $activeNetAdapters = @(Get-NetAdapter -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' }) } catch { $activeNetAdapters = @() }

    $cpuNames = Join-Values @($processors | ForEach-Object { $_.Name })
    $gpuNames = Join-Values @($gpus | ForEach-Object { $_.Name })
    $ramBytes = [double](($memory | Measure-Object -Property Capacity -Sum).Sum)
    $visibleRamBytes = [double]$os.TotalVisibleMemorySize * 1KB
    $freeRamBytes = [double]$os.FreePhysicalMemory * 1KB
    $ramUsedPercent = if ($visibleRamBytes -gt 0) { [math]::Round((($visibleRamBytes - $freeRamBytes) / $visibleRamBytes) * 100) } else { $null }
    $cpuLoadValues = @($processors | Where-Object { $null -ne $_.LoadPercentage } | ForEach-Object { [double]$_.LoadPercentage })
    $cpuLoad = if ($cpuLoadValues.Count) { [math]::Round(($cpuLoadValues | Measure-Object -Average).Average) } else { $null }
    $cpuLoadText = if ($null -ne $cpuLoad) { "$cpuLoad% (son saniye)" } else { 'Okunamadı' }
    $ramSummary = '{0} kurulu · {1} boş · kullanım {2}' -f (Format-SizeGB $ramBytes), (Format-SizeGB $freeRamBytes), $(if ($null -ne $ramUsedPercent) { "$ramUsedPercent%" } else { 'bilinmiyor' })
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
    $diskRows = @($physicalDisks | ForEach-Object {
        $status = if ($_.Status) { $_.Status } else { 'Windows durumu bildirilmedi' }
        '{0} · {1} · {2} · durum: {3}' -f $_.Model, (Format-SizeGB ([double]$_.Size)), $_.InterfaceType, $status
    })
    $volumeRows = @($logicalDisks | ForEach-Object {
        $freePercent = if ([double]$_.Size -gt 0) { [math]::Round(([double]$_.FreeSpace / [double]$_.Size) * 100, 1) } else { 0 }
        '{0}  Toplam {1} · Boş {2} ({3}%)' -f $_.DeviceID, (Format-SizeGB ([double]$_.Size)), (Format-SizeGB ([double]$_.FreeSpace)), $freePercent
    })
    $volumeDetails = @($logicalDisks | Where-Object { [double]$_.Size -gt 0 } | ForEach-Object {
        [pscustomobject]@{
            Drive = [string]$_.DeviceID
            Size = [double]$_.Size
            Free = [double]$_.FreeSpace
            FreePercent = [math]::Round(([double]$_.FreeSpace / [double]$_.Size) * 100, 1)
        }
    })
    $storageHealthRows = @($storageHealth | ForEach-Object {
        '{0} · sağlık: {1} · çalışma: {2}' -f $_.FriendlyName, $_.HealthStatus, (Join-Values @($_.OperationalStatus))
    })
    $networkRows = @($adapters | ForEach-Object {
        $ips = @($_.IPAddress | Where-Object { $_ -notmatch ':' }) -join ', '
        '{0} · {1} · {2}' -f $_.Description, $_.MACAddress, $ips
    })
    $networkConfigurationRows = @($ipConfigurations | ForEach-Object {
        $addresses = Join-Values @($_.IPv4Address | ForEach-Object { $_.IPAddress })
        $gateways = Join-Values @($_.IPv4DefaultGateway | ForEach-Object { $_.NextHop })
        $dnsServers = Join-Values @($_.DNSServer | ForEach-Object { $_.ServerAddresses })
        '{0} · IP: {1} · Ağ geçidi: {2} · DNS: {3}' -f $_.InterfaceAlias, $addresses, $gateways, $dnsServers
    })
    $activeLinkRows = @($activeNetAdapters | ForEach-Object { '{0} · {1}' -f $_.Name, $_.LinkSpeed })
    $startupNameRows = @($startupCommands | ForEach-Object {
        $entryName = ([string]$_.Name).Trim().Trim('"')
        if ($entryName -match '^(.+?\.(?:exe|cmd|bat|vbs|js))(?:\s|$)') { $entryName = $Matches[1] }
        $shortName = [System.IO.Path]::GetFileName($entryName)
        if ([string]::IsNullOrWhiteSpace($shortName)) { $shortName = 'Adı belirtilmeyen giriş' }
        [System.IO.Path]::GetFileNameWithoutExtension($shortName)
    } | Where-Object { $_ } | Sort-Object -Unique | Select-Object -First 30)
    $bitLockerRows = @($bitLockerVolumes | ForEach-Object {
        $volumeState = switch ([string]$_.VolumeStatus) {
            'FullyEncrypted' { 'Şifreli' }
            'FullyDecrypted' { 'Şifreleme kapalı' }
            'EncryptionInProgress' { 'Şifreleniyor' }
            'DecryptionInProgress' { 'Şifre çözülüyor' }
            default { [string]$_.VolumeStatus }
        }
        $protectionState = switch ([string]$_.ProtectionStatus) {
            'On' { 'Koruma açık' }
            'Off' { 'Koruma kapalı' }
            default { 'Koruma durumu bilinmiyor' }
        }
        '{0} · {1} · {2} · %{3:N0}' -f $_.MountPoint, $volumeState, $protectionState, [double]$_.EncryptionPercentage
    })
    $uptime = (Get-Date) - $os.LastBootUpTime
    $systemName = (@($computer.Manufacturer, $computer.Model) | Where-Object { $_ -and $_.Trim() -ne '' }) -join ' '
    if ([string]::IsNullOrWhiteSpace($systemName)) { $systemName = $env:COMPUTERNAME }
    $latestQuickFixText = if ($latestQuickFix) { '{0} · {1:dd.MM.yyyy}' -f $latestQuickFix.HotFixID, ([datetime]$latestQuickFix.InstalledOn) } else { 'Kayıt bulunamadı' }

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
            'Anlık kullanım' = $cpuLoadText
        }
        'Bellek (RAM)' = [ordered]@{
            'Toplam kurulu' = (Format-SizeGB $ramBytes)
            'Windows için kullanılabilir' = (Format-SizeGB $freeRamBytes)
            'Kullanım' = if ($null -ne $ramUsedPercent) { "$ramUsedPercent%" } else { 'Bilinmiyor' }
            'Bellek modülleri' = (Join-Values $ramRows)
        }
        'Grafik ve ekran' = [ordered]@{
            'Grafik birimleri' = (Join-Values $gpuRows)
            'Sürücü sürümü' = (Join-Values @($gpus | ForEach-Object { $_.DriverVersion }))
        }
        'Depolama' = [ordered]@{
            'Fiziksel diskler' = (Join-Values $diskRows)
            'Yerel bölümler' = (Join-Values $volumeRows)
            'Windows Storage sağlık bilgisi' = (Join-Values $storageHealthRows)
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
            'Bağlantı hızı' = (Join-Values $activeLinkRows)
            'IPv4 / ağ geçidi / DNS' = (Join-Values $networkConfigurationRows)
        }
        'Windows Update' = [ordered]@{
            'Son listelenen KB düzeltmesi' = $latestQuickFixText
            'Güncelleme hizmetleri' = (Join-Values $updateServiceRows)
            'Kapsam' = 'KB listesi tüm Windows Update geçmişini kapsamayabilir; güncel durumu Ayarlar > Windows Update bölümünden doğrulayın.'
        }
        'Başlangıç uygulamaları' = [ordered]@{
            'Windows kayıt sayısı' = if ($startupAvailable) { [string]$startupCommands.Count } else { 'Okunamadı' }
            'Uygulama adları' = if ($startupAvailable) { Join-Values $startupNameRows } else { 'Windows başlangıç kayıtları bu oturumda okunamadı.' }
            'Not' = 'Başlangıç uygulamaları ayarlarında etkinlik durumunu kontrol edin; uygulama hiçbir girdiyi kapatmaz.'
        }
        'Sürücü şifrelemesi' = [ordered]@{
            'BitLocker durumu' = if ($bitLockerAvailable -and $bitLockerRows.Count -gt 0) { Join-Values $bitLockerRows } elseif ($bitLockerAvailable) { 'Listelenecek şifreleme birimi yok.' } else { 'Bilgi okunamadı veya bu Windows sürümünde kullanılamıyor.' }
            'Güvenlik' = 'Kurtarma anahtarları hiçbir ekranda veya raporda gösterilmez.'
        }
        'Platform güvenliği' = [ordered]@{
            'TPM' = if ($tpmStatus.Available -and $tpmStatus.Present) { 'Mevcut · hazır: {0} · etkin: {1} · başlatılmış: {2}' -f $tpmStatus.Ready, $tpmStatus.Enabled, $tpmStatus.Activated } elseif ($tpmStatus.Available) { 'TPM bulunamadı' } else { 'TPM bilgisi okunamadı' }
            'Güvenli Önyükleme' = $secureBootSummary
            'Kapsam' = 'TPM kimlik doğrulama bilgileri ve kurtarma anahtarları gösterilmez.'
        }
    }
    return @{
        Specs = $specs
        Cpu = $cpuNames
        CpuLoad = $cpuLoadText
        Ram = $ramSummary
        Gpu = (Join-Values @($gpus | ForEach-Object { $_.Name }))
        RamUsedPercent = $ramUsedPercent
        Volumes = $volumeDetails
        StorageHealth = @($storageHealth)
        NetworkConfigurations = $networkConfigurationRows
        BatteryDetected = ($batteries.Count -gt 0)
        StartupAvailable = $startupAvailable
        StartupCount = $startupCommands.Count
        BitLockerAvailable = $bitLockerAvailable
        BitLockerVolumes = @($bitLockerVolumes)
        TpmStatus = $tpmStatus
        SecureBootAvailable = $secureBootAvailable
        SecureBootEnabled = $secureBootEnabled
    }
}

function Get-ProcessOverview {
    try {
        $readableProcesses = [System.Collections.Generic.List[object]]::new()
        foreach ($process in @(Get-Process -ErrorAction Stop)) {
            try {
                $readableProcesses.Add([pscustomobject]@{
                    Name = [string]$process.ProcessName
                    Id = [int]$process.Id
                    WorkingSetMB = [math]::Round(([double]$process.WorkingSet64 / 1MB), 1)
                })
            }
            catch { }
        }
        $topProcesses = @($readableProcesses | Sort-Object -Property WorkingSetMB -Descending | Select-Object -First 8)
        return [pscustomobject]@{ Available = $true; Items = $topProcesses; Error = '' }
    }
    catch {
        return [pscustomobject]@{ Available = $false; Items = @(); Error = $_.Exception.Message }
    }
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

function Get-DefenderOverview {
    try {
        $status = Get-MpComputerStatus -ErrorAction Stop
        $mode = [string]$status.AMRunningMode
        $passiveMode = $mode -match 'Passive'
        $antivirusEnabled = [bool]$status.AntivirusEnabled
        $realTimeEnabled = [bool]$status.RealTimeProtectionEnabled
        $signatureAge = if ($null -ne $status.AntivirusSignatureAge -and [double]$status.AntivirusSignatureAge -lt 4294967295) { [int]$status.AntivirusSignatureAge } else { $null }
        $quickScanAge = if ($null -ne $status.QuickScanAge -and [double]$status.QuickScanAge -lt 4294967295) { [int]$status.QuickScanAge } else { $null }

        if ($passiveMode) { $summary = 'Defender pasif modda; başka bir güvenlik sağlayıcısı etkin olabilir.' }
        elseif ($antivirusEnabled -and $realTimeEnabled) { $summary = 'Antivirüs ve gerçek zamanlı koruma etkin görünüyor.' }
        elseif ($antivirusEnabled) { $summary = 'Gerçek zamanlı koruma kapalı görünüyor.' }
        else { $summary = 'Defender Antivirus etkin görünmüyor; başka bir sağlayıcı yönetiyor olabilir.' }

        $signatureDate = if ($status.AntivirusSignatureLastUpdated) { ([datetime]$status.AntivirusSignatureLastUpdated).ToString('dd.MM.yyyy HH:mm') } else { 'Bilinmiyor' }
        $quickScanEnd = if ($status.QuickScanEndTime) { ([datetime]$status.QuickScanEndTime).ToString('dd.MM.yyyy HH:mm') } else { 'Kayıt bulunamadı' }
        $signatureAgeText = if ($null -ne $signatureAge) { "$signatureAge gün" } else { 'Bilinmiyor' }
        $quickScanAgeText = if ($null -ne $quickScanAge) { "$quickScanAge gün" } else { 'Kayıt bulunamadı' }
        $recommendations = New-Object System.Collections.Generic.List[string]
        if ($passiveMode) {
            $recommendations.Add('Başka bir antivirüs ürünü kullanıyorsanız Windows Güvenliği uygulamasındaki güvenlik sağlayıcısı durumunu doğrulayın.')
        }
        elseif (-not $realTimeEnabled) {
            $recommendations.Add('Windows Güvenliği > Virüs ve tehdit koruması bölümünden koruma durumunu kontrol edin. Kuruluş tarafından yönetilen cihazlarda yöneticinize danışın.')
        }
        if (-not $passiveMode -and $null -ne $signatureAge -and $signatureAge -gt 7) {
            $recommendations.Add('Güvenlik tanımları 7 günden eski görünüyor. Windows Update veya Windows Güvenliği üzerinden güncelleme durumunu kontrol edin.')
        }
        if ($recommendations.Count -eq 0) { $recommendations.Add('Microsoft Defender durumu etkin görünüyor. Windows Güvenliği uygulaması ayrıntılı koruma durumunun doğrulanacağı yerdir.') }

        return [pscustomobject]@{
            Available = $true
            Summary = $summary
            Mode = $mode
            AntivirusEnabled = $antivirusEnabled
            RealTimeEnabled = $realTimeEnabled
            PassiveMode = $passiveMode
            SignatureAge = $signatureAge
            Rows = [ordered]@{
                'Antivirüs' = (Convert-FirewallBoolean $antivirusEnabled)
                'Gerçek zamanlı koruma' = (Convert-FirewallBoolean $realTimeEnabled)
                'Çalışma modu' = $(if ($mode) { $mode } else { 'Bilinmiyor' })
                'Güvenlik tanımı güncellendi' = $signatureDate
                'Tanım yaşı' = $signatureAgeText
                'Son hızlı tarama' = $quickScanEnd
                'Hızlı tarama yaşı' = $quickScanAgeText
            }
            Recommendations = @($recommendations)
            Error = ''
        }
    }
    catch {
        return [pscustomobject]@{
            Available = $false
            Summary = 'Microsoft Defender Antivirus bilgisi okunamadı.'
            Mode = ''
            AntivirusEnabled = $false
            RealTimeEnabled = $false
            PassiveMode = $false
            SignatureAge = $null
            Rows = [ordered]@{ 'Ayrıntı' = $_.Exception.Message }
            Recommendations = @('Windows Defender cmdletleri bu Windows kurulumunda kullanılamıyor olabilir.', 'Üçüncü taraf güvenlik yazılımı kullanıyorsanız sağlayıcı durumunu Windows Güvenliği uygulamasından kontrol edin.')
            Error = $_.Exception.Message
        }
    }
}

function Add-HealthFinding {
    param([System.Collections.Generic.List[object]]$List, [string]$Severity, [string]$Title, [string]$Detail, [string]$Advice)
    $List.Add([pscustomobject]@{ Severity = $Severity; Title = $Title; Detail = $Detail; Advice = $Advice })
}

function Get-RemoteAccessOverview {
    $rdpEnabled = $null
    $settingAvailable = $false
    try {
        $denyConnections = [int](Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server' -Name 'fDenyTSConnections' -ErrorAction Stop).fDenyTSConnections
        $rdpEnabled = ($denyConnections -eq 0)
        $settingAvailable = $true
    }
    catch { }

    $serviceState = 'Okunamadı'
    try {
        $service = Get-Service -Name 'TermService' -ErrorAction Stop
        $serviceState = switch ([string]$service.Status) {
            'Running' { 'Çalışıyor' }
            'Stopped' { 'Durdurulmuş' }
            'StartPending' { 'Başlatılıyor' }
            'StopPending' { 'Durduruluyor' }
            default { [string]$service.Status }
        }
    }
    catch { }

    $rulesAvailable = $false
    $rules = @()
    try {
        $rules = @(Get-NetFirewallRule -PolicyStore ActiveStore -ErrorAction Stop | Where-Object { $_.Name -like 'RemoteDesktop*' -and $_.Direction -eq 'Inbound' })
        $rulesAvailable = $true
    }
    catch { }
    $enabledRules = @($rules | Where-Object { [string]$_.Enabled -eq 'True' }).Count
    $rdpText = if (-not $settingAvailable) { 'Ayar okunamadı' } elseif ($rdpEnabled) { 'Bağlantılara izin verecek şekilde ayarlı' } else { 'Bağlantılar kapalı' }
    $summary = if (-not $settingAvailable) { 'Uzak Masaüstü ayarı okunamadı.' } elseif ($rdpEnabled) { 'Uzak Masaüstü yerel ayarı bağlantıya izin veriyor.' } else { 'Uzak Masaüstü yerel ayarı bağlantıları kapatıyor.' }

    return [pscustomobject]@{
        Available = $settingAvailable
        Enabled = $rdpEnabled
        Summary = $summary
        Rows = [ordered]@{
            'Yerel bağlantı ayarı' = $rdpText
            'Uzak Masaüstü hizmeti' = $serviceState
            'Etkin yerleşik gelen kural' = if ($rulesAvailable) { '{0} / {1}' -f $enabledRules, $rules.Count } else { 'Okunamadı' }
            'Kapsam' = 'Bu yerel durum tek başına internetten erişilebilirliği göstermez; güvenlik duvarı, ağ ve kuruluş ilkeleri de etkiler.'
        }
        Error = ''
    }
}

function Get-HealthFindings {
    param([object]$Snapshot, [object]$Firewall, [object]$Defender, [object]$Devices, [object]$RemoteAccess, [object[]]$Issues)
    $findings = [System.Collections.Generic.List[object]]::new()

    if ($Snapshot) {
        if ($null -ne $Snapshot.RamUsedPercent -and [double]$Snapshot.RamUsedPercent -ge 90) {
            Add-HealthFinding -List $findings -Severity 'Uyarı' -Title 'Bellek kullanımı yüksek' -Detail ('Tarama anında RAM kullanım tahmini %{0}.' -f $Snapshot.RamUsedPercent) -Advice 'Birden fazla uygulama açıksa gerekmeyenleri kapatıp kullanımın düşüp düşmediğini gözlemleyin. Bu tek ölçüm kalıcı bellek sorunu anlamına gelmez.'
        }
        foreach ($volume in @($Snapshot.Volumes)) {
            if ([double]$volume.Free -lt 10GB -or [double]$volume.FreePercent -lt 15) {
                Add-HealthFinding -List $findings -Severity 'Uyarı' -Title ('{0} sürücüsünde boş alan az' -f $volume.Drive) -Detail ('Boş alan {0} ({1:N1}%).' -f (Format-SizeGB ([double]$volume.Free)), $volume.FreePercent) -Advice 'Windows Depolama ayarlarından büyük ve gereksiz dosyaları gözden geçirin. Sistem dosyalarını elle silmeyin; önemli dosyaları yedekleyin.'
            }
        }
        $unhealthyDisks = @($Snapshot.StorageHealth | Where-Object { [string]$_.HealthStatus -in @('Warning', 'Unhealthy') })
        foreach ($disk in $unhealthyDisks) {
            Add-HealthFinding -List $findings -Severity 'Önemli' -Title ('Depolama aygıtı durum bildiriyor: {0}' -f $disk.FriendlyName) -Detail ('Windows Storage sağlık durumu: {0} · çalışma: {1}' -f $disk.HealthStatus, (Join-Values @($disk.OperationalStatus))) -Advice 'Önemli dosyaları yedekleyin. Disk üreticisinin tanılama aracını kullanın veya teknik destek alın; Windows raporu tek başına kesin donanım teşhisi değildir.'
        }
        if ($Snapshot.BitLockerAvailable) {
            $systemVolume = @($Snapshot.BitLockerVolumes | Where-Object { [string]$_.VolumeType -eq 'OperatingSystem' } | Select-Object -First 1)
            if ($systemVolume.Count -gt 0 -and [string]$systemVolume[0].ProtectionStatus -ne 'On') {
                Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Windows sürücüsünde BitLocker koruması etkin görünmüyor' -Detail ('Durum: {0} · koruma: {1}.' -f $systemVolume[0].VolumeStatus, $systemVolume[0].ProtectionStatus) -Advice 'Bu durum bazı cihaz ve Windows sürümlerinde beklenen olabilir. Şifreleme gerekiyorsa kurtarma anahtarınızı güvenli biçimde yedekledikten sonra Windows Ayarları veya cihaz yöneticinizden doğrulayın; uygulama ayar değiştirmez.'
            }
        }
        if ($Snapshot.TpmStatus -and $Snapshot.TpmStatus.Available -and $Snapshot.TpmStatus.Present -and -not $Snapshot.TpmStatus.Ready) {
            Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'TPM hazır görünmüyor' -Detail ('TPM mevcut: Evet · hazır: {0} · etkin: {1}.' -f $Snapshot.TpmStatus.Ready, $Snapshot.TpmStatus.Enabled) -Advice 'Cihaz üreticisinin yönergeleri veya BT yöneticinizle doğrulayın. TPM temizleme veya sıfırlama işlemi yapmayın; uygulama TPM ayarlarını değiştirmez.'
        }
        if ($Snapshot.SecureBootAvailable -and -not $Snapshot.SecureBootEnabled) {
            Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Güvenli Önyükleme kapalı' -Detail 'UEFI durumu Windows tarafından kapalı olarak bildirildi.' -Advice 'Cihaz üreticisinin yönergelerini ve Windows Güvenliği durumunu kontrol edin. Firmware ayarlarını değiştirmeden önce önemli verileri yedekleyin; uygulama BIOS/UEFI ayarlarını değiştirmez.'
        }
    }

    if ($Firewall -and $Firewall.Available) {
        $disabledProfiles = @($Firewall.Profiles | Where-Object { -not $_.Enabled })
        if ($disabledProfiles.Count -gt 0) {
            Add-HealthFinding -List $findings -Severity 'Uyarı' -Title 'Güvenlik duvarı profili kapalı' -Detail $Firewall.Summary -Advice 'Profilin neden kapalı olduğunu Windows Güvenliği veya cihaz yöneticisiyle inceleyin. Uygulama ayarları otomatik değiştirmez.'
        }
        $allowProfiles = @($Firewall.Profiles | Where-Object { $_.Inbound -eq 'Allow' })
        if ($allowProfiles.Count -gt 0) {
            Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Gelen bağlantı politikası izin veriyor' -Detail ('Varsayılan gelen davranışı izin olan profil sayısı: {0}.' -f $allowProfiles.Count) -Advice 'Bu yapılandırma bilinçli değilse Windows Güvenliği veya cihaz yöneticinizle gözden geçirin; genel ağlarda yalnızca gerekli uygulamalara izin verin.'
        }
    }
    elseif ($Firewall) {
        Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Güvenlik duvarı durumu doğrulanamadı' -Detail $Firewall.Summary -Advice 'Koruma sekmesindeki ayrıntıya bakın ve gerekirse Windows Güvenliği uygulamasından kontrol edin.'
    }

    if ($Defender -and $Defender.Available) {
        if (-not $Defender.RealTimeEnabled -and -not $Defender.PassiveMode) {
            Add-HealthFinding -List $findings -Severity 'Uyarı' -Title 'Defender gerçek zamanlı koruması etkin değil' -Detail $Defender.Summary -Advice 'Windows Güvenliği uygulamasında virüs ve tehdit koruması durumunu doğrulayın. Başka antivirüs veya kuruluş ilkesi bunu yönetiyor olabilir.'
        }
        if (-not $Defender.PassiveMode -and $null -ne $Defender.SignatureAge -and [int]$Defender.SignatureAge -gt 7) {
            Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Defender tanımları eski' -Detail ('Güvenlik tanımları {0} gündür güncellenmemiş görünüyor.' -f $Defender.SignatureAge) -Advice 'Windows Update veya Windows Güvenliği üzerinden tanım güncelleme durumunu kontrol edin.'
        }
    }
    elseif ($Defender) {
        Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Antivirüs durumu doğrulanamadı' -Detail $Defender.Summary -Advice 'Üçüncü taraf koruma yazılımı kullanıyorsanız Windows Güvenliği uygulamasından etkin sağlayıcıyı kontrol edin.'
    }

    if ($RemoteAccess -and $RemoteAccess.Available -and $RemoteAccess.Enabled) {
        Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Uzak Masaüstü bağlantı ayarı açık' -Detail $RemoteAccess.Summary -Advice 'Bu özelliği kullanmıyorsanız Windows ayarlarında veya cihaz yöneticinizle kontrol edin. Bu uygulama erişimi kapatmaz; yerel ayar dış erişimin mümkün olduğunu tek başına kanıtlamaz.'
    }

    if ($Devices -and $Devices.Available -and $Devices.Count -gt 0) {
        $deviceSeverity = if (@($Devices.Items | Where-Object { $_.Severity -eq 'Önemli' }).Count -gt 0) { 'Önemli' } else { 'Uyarı' }
        Add-HealthFinding -List $findings -Severity $deviceSeverity -Title 'Aygıt Yöneticisi hata kodları bulundu' -Detail ('Windows {0} takılı aygıtta hata kodu bildiriyor.' -f $Devices.Count) -Advice 'Aygıt sorunları sekmesinde aygıt adı, kodu ve güvenli sürücü inceleme önerilerini kontrol edin.'
    }
    elseif ($Devices -and -not $Devices.Available) {
        Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Aygıt durumları okunamadı' -Detail $Devices.Error -Advice 'Aygıt Yöneticisi üzerinden aygıt durumunu görüntüleyin.'
    }

    $issueCount = 0
    $criticalIssueCount = 0
    if ($null -ne $Issues) {
        $issueCount = $Issues.Count
        $criticalIssueCount = @($Issues | Where-Object { $_.Severity -eq 'Kritik' }).Count
    }
    if ($issueCount -gt 0) {
        $eventSeverity = if ($criticalIssueCount -gt 0) { 'Önemli' } else { 'Uyarı' }
        Add-HealthFinding -List $findings -Severity $eventSeverity -Title 'Tekrarlayan Windows hataları bulundu' -Detail ('Son 14 günde {0} hata grubu eşiği aştı; {1} grupta kritik kayıt var.' -f $issueCount, $criticalIssueCount) -Advice 'Tekrarlayan hatalar sekmesinde kaynak, olay kodu ve önerilen inceleme adımlarına bakın.'
    }

    if ($findings.Count -eq 0) {
        Add-HealthFinding -List $findings -Severity 'Bilgi' -Title 'Bu taramada belirgin uyarı saptanmadı' -Detail 'Kontrol edilen ölçümler eşik değerlerini aşmadı.' -Advice 'Bu tarama kesin arıza teşhisi değildir; devam eden belirtiler varsa ayrıca inceleyin.'
    }
    return @($findings)
}

function Get-DeviceErrorGuidance {
    param([int]$Code)
    switch ($Code) {
        1 { return @{ Title = 'Aygıt doğru yapılandırılmamış'; Advice = 'Aygıtı devre dışı bırakıp yeniden etkinleştirmeden önce Windows Update ve bilgisayar üreticisinin resmî sürücü sayfasını kontrol edin.'; Severity = 'Uyarı' } }
        2 { return @{ Title = 'Windows sürücüyü yükleyemiyor'; Advice = 'Windows Update veya aygıt üreticisinin resmî sürücü paketinden doğru sürümü kontrol edin.'; Severity = 'Uyarı' } }
        3 { return @{ Title = 'Sürücü hatası veya kaynak yetersizliği'; Advice = 'Bilgisayarı yeniden başlatıp tekrar gözlemleyin; kod sürerse aygıt üreticisinin sürücüsünü ve sistem kaynaklarını inceleyin.'; Severity = 'Uyarı' } }
        4 { return @{ Title = 'Aygıt veya sürücü hatası'; Advice = 'Aygıtı ve bağlantısını kontrol edin, ardından yalnızca üreticinin resmî sürücü yönergelerini izleyin.'; Severity = 'Uyarı' } }
        5 { return @{ Title = 'Aygıt kaynak çakışması'; Advice = 'Aygıtın kaynak ayarlarını elle değiştirmeyin; üretici desteği veya Aygıt Yöneticisi ayrıntılarıyla inceleyin.'; Severity = 'Uyarı' } }
        10 { return @{ Title = 'Aygıt başlatılamadı'; Advice = 'Bilgisayarı yeniden başlatın, bağlantıyı kontrol edin ve üreticinin resmî sürücü güncellemelerini inceleyin.'; Severity = 'Önemli' } }
        14 { return @{ Title = 'Yeniden başlatma bekleniyor'; Advice = 'Açık dosyalarınızı kaydedip Windows’u yeniden başlatın; kod sürerse sürücü güncellemelerini inceleyin.'; Severity = 'Bilgi' } }
        18 { return @{ Title = 'Sürücü yeniden kurulmalı'; Advice = 'Önce doğru sürücüyü bilgisayar veya aygıt üreticisinin resmî sitesinden bulun; bilinmeyen sürücü indirme araçları kullanmayın.'; Severity = 'Uyarı' } }
        28 { return @{ Title = 'Sürücü yüklenmemiş'; Advice = 'Aygıt modeline uygun sürücüyü Windows Update veya üreticinin resmî destek sayfasından alın.'; Severity = 'Uyarı' } }
        31 { return @{ Title = 'Windows sürücüyü yükleyemiyor'; Advice = 'Aygıtın özelliklerinden hata ayrıntısını kontrol edin; üreticinin desteklediği sürücüyü kullanın.'; Severity = 'Uyarı' } }
        37 { return @{ Title = 'Sürücü başlatılamadı'; Advice = 'Windows’u yeniden başlatın ve üreticinin resmî sürücü/firmware yönergelerini inceleyin.'; Severity = 'Uyarı' } }
        39 { return @{ Title = 'Sürücü eksik veya yüklenemiyor'; Advice = 'Aygıt için doğru Windows sürümünü destekleyen sürücüyü üreticinin resmî sitesinden kontrol edin.'; Severity = 'Uyarı' } }
        43 { return @{ Title = 'Windows aygıtı durdurdu'; Advice = 'Harici aygıtsa kabloyu/USB bağlantısını kontrol edin. Tekrarlarsa önemli dosyaları yedekleyip üretici desteğine başvurun.'; Severity = 'Önemli' } }
        52 { return @{ Title = 'Sürücü imzası doğrulanamadı'; Advice = 'Yalnızca üreticinin resmî ve dijital imzalı sürücüsünü kullanın; imza denetimini kapatmayın.'; Severity = 'Önemli' } }
        default { return @{ Title = ('Aygıt hata kodu {0}' -f $Code); Advice = 'Aygıt Yöneticisi’nde kod ayrıntısını açın ve sürücüyü yalnızca üreticinin resmî kaynağından kontrol edin.'; Severity = 'Uyarı' } }
    }
}

function Get-DeviceOverview {
    try {
        $reportedDevices = @(Get-CimInstance -ClassName Win32_PnPEntity -ErrorAction Stop | Where-Object {
            [int]$_.ConfigManagerErrorCode -gt 0 -and [int]$_.ConfigManagerErrorCode -notin @(22, 24, 45)
        } | Sort-Object Name)
        $items = @()
        foreach ($device in @($reportedDevices | Select-Object -First 50)) {
            $code = [int]$device.ConfigManagerErrorCode
            $guidance = Get-DeviceErrorGuidance -Code $code
            $items += [pscustomobject]@{
                Name = if ($device.Name) { [string]$device.Name } else { 'Adı bildirilmemiş aygıt' }
                Manufacturer = [string]$device.Manufacturer
                Class = [string]$device.PNPClass
                Code = $code
                Title = $guidance.Title
                Advice = $guidance.Advice
                Severity = $guidance.Severity
                Status = [string]$device.Status
            }
        }
        return [pscustomobject]@{ Available = $true; Count = $reportedDevices.Count; Items = $items; Error = '' }
    }
    catch {
        return [pscustomobject]@{ Available = $false; Count = 0; Items = @(); Error = $_.Exception.Message }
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
    $logNames = @('System', 'Application')
    try {
        $updateLog = Get-WinEvent -ListLog 'Microsoft-Windows-WindowsUpdateClient/Operational' -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($updateLog -and $updateLog.IsEnabled) { $logNames += $updateLog.LogName }
    }
    catch { }
    foreach ($logName in $logNames) {
        foreach ($level in @(1, 2)) {
            try {
                $events += @(Get-WinEvent -FilterHashtable @{ LogName = $logName; Level = $level; StartTime = $start } -MaxEvents 1000 -ErrorAction Stop)
            }
            catch {
                if ($_.FullyQualifiedErrorId -notlike 'NoMatchingEventsFound*') { $readErrors += $logName }
            }
        }
    }
    $recurring = @($events | Group-Object { '{0}|{1}|{2}' -f $_.ProviderName, $_.Id, $_.LogName } | Where-Object { $_.Count -ge 3 } | Sort-Object Count -Descending)
    $items = @()
    foreach ($group in $recurring) {
        $latest = $group.Group | Sort-Object TimeCreated -Descending | Select-Object -First 1
        $provider = [string]$latest.ProviderName
        $eventId = [int]$latest.Id
        $criticalCount = @($group.Group | Where-Object { $_.Level -eq 1 }).Count
        $message = ([string]$latest.Message -replace '\s+', ' ').Trim()
        if ($message.Length -gt 340) { $message = $message.Substring(0, 337) + '…' }
        $guidance = Get-FixGuidance -Provider $provider -Id $eventId
        $items += [pscustomobject]@{
            Provider = $provider
            Id = $eventId
            Count = $group.Count
            CriticalCount = $criticalCount
            Severity = if ($criticalCount -gt 0) { 'Kritik' } else { 'Hata' }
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
    $meta.Text = 'Son 14 günde {0} kez · Son kayıt {1:dd.MM.yyyy HH:mm} · {2} günlüğü · {3}' -f $Issue.Count, $Issue.Latest, $Issue.LogName, $Issue.Severity
    $meta.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#8FA2C5')
    $meta.Margin = [System.Windows.Thickness]::new(0, 5, 0, 10)
    $null = $stack.Children.Add($meta)
    $kind = New-Object System.Windows.Controls.TextBlock
    $kind.Text = $Issue.Severity + ' · ' + $Issue.Title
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
    Update-HealthInterface
    Update-DeviceInterface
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
    }
    else {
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
        Add-SpecCard -Panel $firewallStack -Title 'Güvenlik duvarı notları' -Rows $recommendationRows
    }

    if ($null -eq $script:defenderOverview) { return }
    $defenderRows = [ordered]@{ 'Genel durum' = $script:defenderOverview.Summary }
    foreach ($row in $script:defenderOverview.Rows.GetEnumerator()) { $defenderRows[$row.Key] = $row.Value }
    if (-not $script:defenderOverview.Available) { $defenderRows['Ayrıntı'] = $script:defenderOverview.Error }
    Add-SpecCard -Panel $firewallStack -Title 'Microsoft Defender Antivirus' -Rows $defenderRows

    $defenderRecommendations = [ordered]@{}
    for ($i = 0; $i -lt $script:defenderOverview.Recommendations.Count; $i++) {
        $defenderRecommendations[('Öneri {0}' -f ($i + 1))] = $script:defenderOverview.Recommendations[$i]
    }
    Add-SpecCard -Panel $firewallStack -Title 'Antivirüs notları' -Rows $defenderRecommendations

    if ($script:remoteAccessOverview) {
        Add-SpecCard -Panel $firewallStack -Title 'Uzak Masaüstü ve gelen kurallar' -Rows $script:remoteAccessOverview.Rows
    }
}

function Update-HealthInterface {
    $healthStack.Children.Clear()
    $processStack.Children.Clear()
    foreach ($finding in $script:healthFindings) {
        $rows = [ordered]@{
            'Seviye' = $finding.Severity
            'Açıklama' = $finding.Detail
            'Önerilen adım' = $finding.Advice
        }
        Add-SpecCard -Panel $healthStack -Title $finding.Title -Rows $rows
    }
    if ($script:processOverview -and $script:processOverview.Available -and $script:processOverview.Items.Count -gt 0) {
        $processRows = [ordered]@{}
        foreach ($process in $script:processOverview.Items) {
            $processRows[('{0} · PID {1}' -f $process.Name, $process.Id)] = ('{0:N1} MB çalışma belleği' -f $process.WorkingSetMB)
        }
        Add-SpecCard -Panel $processStack -Title 'RAM kullanımı en yüksek süreçler' -Rows $processRows
    }
    elseif ($script:processOverview -and -not $script:processOverview.Available) {
        Add-SpecCard -Panel $processStack -Title 'Süreç kullanımı okunamadı' -Rows ([ordered]@{ 'Ayrıntı' = $script:processOverview.Error })
    }
}

function Update-DeviceInterface {
    $deviceStack.Children.Clear()
    if ($null -eq $script:deviceOverview) { return }

    if (-not $script:deviceOverview.Available) {
        Add-SpecCard -Panel $deviceStack -Title 'Aygıt durumu okunamadı' -Rows ([ordered]@{ 'Ayrıntı' = $script:deviceOverview.Error })
        return
    }
    if ($script:deviceOverview.Count -eq 0) {
        Add-SpecCard -Panel $deviceStack -Title 'Hata kodlu aygıt bulunmadı' -Rows ([ordered]@{
            'Durum' = 'Windows’un bildirdiği etkin aygıt hata kodu bulunmadı.'
            'Not' = 'Kullanıcı tarafından kapatılmış veya bağlı olmayan aygıtlar listelenmez.'
        })
        return
    }

    foreach ($device in $script:deviceOverview.Items) {
        $rows = [ordered]@{
            'Kod' = [string]$device.Code
            'Açıklama' = $device.Title
            'Önem' = $device.Severity
            'Üretici / sınıf' = (Join-Values @($device.Manufacturer, $device.Class))
            'Windows durumu' = (Join-Values @($device.Status))
            'Önerilen adım' = $device.Advice
        }
        Add-SpecCard -Panel $deviceStack -Title $device.Name -Rows $rows
    }
    if ($script:deviceOverview.Count -gt $script:deviceOverview.Items.Count) {
        Add-SpecCard -Panel $deviceStack -Title 'Daha fazla aygıt var' -Rows ([ordered]@{
            'Not' = ('Windows {0} aygıt için hata kodu bildirdi; burada ilk {1} tanesi gösteriliyor.' -f $script:deviceOverview.Count, $script:deviceOverview.Items.Count)
        })
    }
}

function New-ReportText {
    $lines = New-Object System.Collections.Generic.List[string]
    $includeSensitiveDetails = $window.FindName('IncludeSensitiveReportDetailsCheckBox').IsChecked -eq $true
    $lines.Add('BİLGİSAYAR SAĞLIK MERKEZİ - RAPOR')
    $lines.Add(('Oluşturulma: {0:dd.MM.yyyy HH:mm}' -f (Get-Date)))
    if ($includeSensitiveDetails) { $lines.Add('Gizlilik: Ayrıntılı ağ ve olay iletileri rapora eklendi.') }
    else { $lines.Add('Gizlilik: Bilgisayar adı, ağ adresleri ve ham olay iletileri varsayılan olarak gizlendi.') }
    $lines.Add('')
    foreach ($category in $script:computerSpecs.GetEnumerator()) {
        $lines.Add('[' + $category.Key + ']')
        foreach ($row in $category.Value.GetEnumerator()) {
            $sensitiveRow = ($category.Key -eq 'Cihaz ve Windows' -and $row.Key -eq 'Bilgisayar adı') -or
                            ($category.Key -eq 'Pil ve ağ' -and $row.Key -in @('Etkin ağ bağdaştırıcıları', 'IPv4 / ağ geçidi / DNS'))
            if ($sensitiveRow -and -not $includeSensitiveDetails) { $lines.Add($row.Key + ': [gizlilik için gizlendi]') }
            else { $lines.Add($row.Key + ': ' + $row.Value) }
        }
        $lines.Add('')
    }
    $lines.Add('[Windows Defender Güvenlik Duvarı]')
    if ($null -eq $script:firewallOverview -or -not $script:firewallOverview.Available) {
        $lines.Add('Durum okunamadı.')
        if ($script:firewallOverview -and $script:firewallOverview.Error) { $lines.Add('Ayrıntı: ' + $script:firewallOverview.Error) }
    }
    else {
        $lines.Add('Genel durum: ' + $script:firewallOverview.Summary)
        $networkReport = if ($includeSensitiveDetails) { $script:firewallOverview.Networks } else { '[ağ adı gizlilik için dışa aktarımda gizlendi]' }
        $lines.Add('Etkin ağ profili: ' + $networkReport)
        foreach ($profile in $script:firewallOverview.Profiles) {
            $lines.Add('[' + $profile.Title + ']')
            foreach ($row in $profile.Rows.GetEnumerator()) { $lines.Add($row.Key + ': ' + $row.Value) }
        }
        foreach ($recommendation in $script:firewallOverview.Recommendations) { $lines.Add('Öneri: ' + $recommendation) }
    }
    $lines.Add('')
    $lines.Add('[Microsoft Defender Antivirus]')
    if ($null -eq $script:defenderOverview -or -not $script:defenderOverview.Available) {
        $lines.Add('Durum okunamadı.')
        if ($script:defenderOverview -and $script:defenderOverview.Error) { $lines.Add('Ayrıntı: ' + $script:defenderOverview.Error) }
    }
    else {
        $lines.Add('Genel durum: ' + $script:defenderOverview.Summary)
        foreach ($row in $script:defenderOverview.Rows.GetEnumerator()) { $lines.Add($row.Key + ': ' + $row.Value) }
        foreach ($recommendation in $script:defenderOverview.Recommendations) { $lines.Add('Öneri: ' + $recommendation) }
    }
    $lines.Add('')
    $lines.Add('[Uzak Masaüstü ve gelen kurallar]')
    if ($script:remoteAccessOverview) {
        $lines.Add('Genel durum: ' + $script:remoteAccessOverview.Summary)
        foreach ($row in $script:remoteAccessOverview.Rows.GetEnumerator()) { $lines.Add($row.Key + ': ' + $row.Value) }
    }
    else { $lines.Add('Durum okunamadı.') }
    $lines.Add('')
    $lines.Add('[Sağlık özeti]')
    foreach ($finding in $script:healthFindings) {
        $lines.Add(('{0} | {1}' -f $finding.Severity, $finding.Title))
        $lines.Add($finding.Detail)
        $lines.Add('Öneri: ' + $finding.Advice)
        $lines.Add('')
    }
    $lines.Add('[Aygıt Yöneticisi bulguları]')
    if ($null -eq $script:deviceOverview -or -not $script:deviceOverview.Available) {
        $lines.Add('Aygıt durumları okunamadı.')
        if ($script:deviceOverview -and $script:deviceOverview.Error) { $lines.Add('Ayrıntı: ' + $script:deviceOverview.Error) }
    }
    elseif ($script:deviceOverview.Count -eq 0) { $lines.Add('Listelenecek etkin aygıt hata kodu bulunmadı.') }
    else {
        foreach ($device in $script:deviceOverview.Items) {
            $lines.Add(('{0} | kod {1} | {2} | {3}' -f $device.Name, $device.Code, $device.Severity, $device.Title))
            $lines.Add('Öneri: ' + $device.Advice)
        }
        if ($script:deviceOverview.Count -gt $script:deviceOverview.Items.Count) {
            $lines.Add(('Toplam {0} aygıt hatası bulundu; ilk {1} tanesi rapora eklendi.' -f $script:deviceOverview.Count, $script:deviceOverview.Items.Count))
        }
    }
    $lines.Add('')
    $lines.Add('[Tekrarlayan olaylar - son 14 gün]')
    if ($script:recurringIssues.Count -eq 0) { $lines.Add('Eşik değerini karşılayan tekrarlayan hata bulunmadı.') }
    foreach ($issue in $script:recurringIssues) {
        $lines.Add(('{0} | Olay {1} | {2} | {3} tekrar | Son: {4:dd.MM.yyyy HH:mm}' -f $issue.Provider, $issue.Id, $issue.Severity, $issue.Count, $issue.Latest))
        $lines.Add($issue.Title)
        if ($includeSensitiveDetails) { $lines.Add('Ham olay iletisi: ' + $issue.Message) }
        else { $lines.Add('Ham olay iletisi: [gizlilik için dışa aktarımda gizlendi]') }
        $lines.Add($issue.Steps)
        $lines.Add('')
    }
    return ($lines -join [Environment]::NewLine)
}

function Start-Scan {
    if ($script:scanInProgress) { return }
    $scanButton = $window.FindName('RefreshButton')
    $script:scanInProgress = $true
    if ($scanButton) { $scanButton.IsEnabled = $false }
    $statusText.Text = 'Sistem, aygıt, ağ, güncelleme ve koruma bilgileri okunuyor…'
    $window.Cursor = [System.Windows.Input.Cursors]::Wait
    try {
        try {
            $result = Get-ComputerSpecs
            $script:computerSnapshot = $result
            $script:computerSpecs = $result.Specs
            $batteryReportButton.IsEnabled = [bool]$result.BatteryDetected
            $cpuSummary.Text = $result.Cpu + "`nAnlık yük: " + $result.CpuLoad
            $ramSummary.Text = $result.Ram
            $gpuSummary.Text = $result.Gpu
        }
        catch {
            $script:computerSnapshot = $null
            $script:computerSpecs = [ordered]@{ 'Okuma hatası' = [ordered]@{ 'Ayrıntı' = $_.Exception.Message } }
            $batteryReportButton.IsEnabled = $false
            $cpuSummary.Text = 'Bilgi okunamadı'
            $ramSummary.Text = 'Bilgi okunamadı'
            $gpuSummary.Text = 'Bilgi okunamadı'
        }
        try {
            $diagnostics = Get-RecurringIssues
            $script:recurringIssues = @($diagnostics.Items)
            $criticalGroups = @($script:recurringIssues | Where-Object { $_.Severity -eq 'Kritik' }).Count
            $issueSummary.Text = if ($script:recurringIssues.Count -eq 0) { 'Tekrarlayan hata bulunmadı' } elseif ($criticalGroups -gt 0) { '{0} grup · {1} kritik' -f $script:recurringIssues.Count, $criticalGroups } else { '{0} hata grubu bulundu' -f $script:recurringIssues.Count }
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
        $script:defenderOverview = Get-DefenderOverview
        $script:remoteAccessOverview = Get-RemoteAccessOverview
        $script:deviceOverview = Get-DeviceOverview
        $script:processOverview = Get-ProcessOverview
        try {
            $script:healthFindings = @(Get-HealthFindings -Snapshot $script:computerSnapshot -Firewall $script:firewallOverview -Defender $script:defenderOverview -Devices $script:deviceOverview -RemoteAccess $script:remoteAccessOverview -Issues $script:recurringIssues)
        }
        catch {
            $script:healthFindings = @([pscustomobject]@{
                Severity = 'Bilgi'
                Title = 'Sağlık özeti oluşturulamadı'
                Detail = $_.Exception.Message
                Advice = 'Özellik ve Koruma sekmelerindeki doğrudan ölçümlere bakın.'
            })
        }
        $script:lastScan = Get-Date
        Update-Interface
    }
    catch {
        $statusText.Text = 'Tarama tamamlanamadı: ' + $_.Exception.Message
    }
    finally {
        $window.Cursor = [System.Windows.Input.Cursors]::Arrow
        $script:scanInProgress = $false
        if ($scanButton) { $scanButton.IsEnabled = $true }
    }
}

$window.FindName('RefreshButton').Add_Click({ Start-Scan })
$window.FindName('OpenWindowsSecurityButton').Add_Click({
    try { Start-Process -FilePath 'windowsdefender:' }
    catch { $statusText.Text = 'Windows Güvenliği açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenFirewallButton').Add_Click({
    try { Start-Process -FilePath 'control.exe' -ArgumentList 'firewall.cpl' }
    catch { $statusText.Text = 'Windows Güvenlik Duvarı açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenEncryptionSettingsButton').Add_Click({
    try { Start-Process -FilePath 'ms-settings:deviceencryption' }
    catch { $statusText.Text = 'Cihaz şifreleme ayarları açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenTpmButton').Add_Click({
    try { Start-Process -FilePath 'tpm.msc' }
    catch { $statusText.Text = 'TPM yönetimi açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenRemoteDesktopSettingsButton').Add_Click({
    try { Start-Process -FilePath 'ms-settings:remotedesktop' }
    catch { $statusText.Text = 'Uzak Masaüstü ayarları açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenWindowsUpdateButton').Add_Click({
    try { Start-Process -FilePath 'ms-settings:windowsupdate' }
    catch { $statusText.Text = 'Windows Update ayarları açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenStorageSettingsButton').Add_Click({
    try { Start-Process -FilePath 'ms-settings:storagesense' }
    catch { $statusText.Text = 'Depolama ayarları açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenStartupSettingsButton').Add_Click({
    try { Start-Process -FilePath 'ms-settings:startupapps' }
    catch { $statusText.Text = 'Başlangıç uygulamaları ayarları açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenDeviceManagerButton').Add_Click({
    try { Start-Process -FilePath 'devmgmt.msc' }
    catch { $statusText.Text = 'Aygıt Yöneticisi açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenEventViewerButton').Add_Click({
    try { Start-Process -FilePath 'eventvwr.msc' }
    catch { $statusText.Text = 'Olay Görüntüleyicisi açılamadı: ' + $_.Exception.Message }
})
$window.FindName('OpenReliabilityMonitorButton').Add_Click({
    try { Start-Process -FilePath 'perfmon.exe' -ArgumentList '/rel' }
    catch { $statusText.Text = 'Güvenilirlik Geçmişi açılamadı: ' + $_.Exception.Message }
})
$batteryReportButton.Add_Click({
    $dialog = New-Object Microsoft.Win32.SaveFileDialog
    $dialog.Title = 'Pil raporunu kaydet'
    $dialog.Filter = 'HTML raporu (*.html)|*.html'
    $dialog.DefaultExt = '.html'
    $dialog.AddExtension = $true
    $dialog.OverwritePrompt = $true
    $dialog.FileName = 'Pil-Raporu-{0}.html' -f (Get-Date -Format 'yyyyMMdd-HHmm')
    if ($dialog.ShowDialog() -eq $true) {
        try {
            $arguments = '/batteryreport /output "{0}"' -f $dialog.FileName
            $process = Start-Process -FilePath 'powercfg.exe' -ArgumentList $arguments -PassThru -Wait -WindowStyle Hidden
            if ($process.ExitCode -ne 0 -or -not (Test-Path -LiteralPath $dialog.FileName)) { throw ('powercfg raporu oluşturamadı (kod {0}).' -f $process.ExitCode) }
            Start-Process -FilePath $dialog.FileName
            $statusText.Text = 'Pil raporu oluşturuldu: ' + $dialog.FileName
        }
        catch { $statusText.Text = 'Pil raporu oluşturulamadı: ' + $_.Exception.Message }
    }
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
