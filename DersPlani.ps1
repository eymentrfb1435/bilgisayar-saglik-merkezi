#requires -Version 5.1
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

$script:StoreDirectory = Join-Path $env:LOCALAPPDATA 'DersPlanlayici'
$script:StorePath = Join-Path $script:StoreDirectory 'plan.json'
$script:Plan = @()
$script:ActiveFilter = 'today'
$script:UiCulture = [Globalization.CultureInfo]::GetCultureInfo('tr-TR')

function Read-Plan {
    if (-not (Test-Path -LiteralPath $script:StorePath)) { return @() }

    try {
        $raw = Get-Content -LiteralPath $script:StorePath -Raw -ErrorAction Stop
        if ([string]::IsNullOrWhiteSpace($raw)) { return @() }
        $entries = ConvertFrom-Json -InputObject $raw -ErrorAction Stop
        $result = @()
        foreach ($entry in @($entries)) {
            if ([string]::IsNullOrWhiteSpace([string]$entry.Subject)) { continue }
            $dateValue = [datetime]::ParseExact([string]$entry.Date, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
            $durationValue = [int]$entry.Duration
            if ($durationValue -lt 1) { continue }
            $result += [pscustomobject]@{
                Id       = [string]$entry.Id
                Subject  = [string]$entry.Subject
                Topic    = [string]$entry.Topic
                Date     = $dateValue.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
                Time     = [string]$entry.Time
                Duration = $durationValue
                Done     = [bool]$entry.Done
            }
        }
        return $result
    }
    catch {
        [System.Windows.MessageBox]::Show(
            "Kayıtlı plan dosyası okunamadı. Yeni ekleyeceğin seanslar ayrı olarak kaydedilecek.`n`n$($_.Exception.Message)",
            'Plan dosyası okunamadı', 'OK', 'Warning') | Out-Null
        return @()
    }
}

function Save-Plan {
    try {
        if (-not (Test-Path -LiteralPath $script:StoreDirectory)) {
            New-Item -ItemType Directory -Path $script:StoreDirectory -Force | Out-Null
        }
        $temporaryPath = "$($script:StorePath).tmp"
        $json = ConvertTo-Json -InputObject @($script:Plan) -Depth 4
        Set-Content -LiteralPath $temporaryPath -Value $json -Encoding UTF8
        Move-Item -LiteralPath $temporaryPath -Destination $script:StorePath -Force
        return $true
    }
    catch {
        [System.Windows.MessageBox]::Show(
            "Plan kaydedilemedi. Depolama klasörüne yazma iznini kontrol et.`n`n$($_.Exception.Message)",
            'Kayıt yapılamadı', 'OK', 'Error') | Out-Null
        return $false
    }
}

function Get-PlanDate([string]$DateText) {
    return [datetime]::ParseExact($DateText, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
}

function Get-WeekBounds {
    $today = [datetime]::Today
    $monday = $today.AddDays(-1 * (([int]$today.DayOfWeek + 6) % 7))
    return @{ Start = $monday.Date; End = $monday.Date.AddDays(7) }
}

function Set-FilterButtonState {
    $filterButtons = @{ FilterToday = 'today'; FilterUpcoming = 'upcoming'; FilterAll = 'all' }
    foreach ($name in $filterButtons.Keys) {
        $button = $script:Window.FindName($name)
        if ($script:ActiveFilter -eq $filterButtons[$name]) {
            $button.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#3459D4')
            $button.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#FFFFFF')
        }
        else {
            $button.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#17243A')
            $button.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#A9B7D0')
        }
    }
}

function Get-DateLabel([datetime]$DateValue) {
    if ($DateValue.Date -eq [datetime]::Today) { return 'Bugün' }
    if ($DateValue.Date -eq [datetime]::Today.AddDays(1)) { return 'Yarın' }
    return $DateValue.ToString('ddd, d MMM', $script:UiCulture)
}

function New-PlanCard($Item) {
    $border = New-Object System.Windows.Controls.Border
    $border.CornerRadius = [System.Windows.CornerRadius]::new(13)
    $border.Padding = [System.Windows.Thickness]::new(16, 13, 14, 13)
    $border.Margin = [System.Windows.Thickness]::new(0, 0, 0, 10)
    $border.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString($(if ($Item.Done) { '#10231F' } else { '#121D30' }))
    $border.BorderBrush = [System.Windows.Media.BrushConverter]::new().ConvertFromString($(if ($Item.Done) { '#214338' } else { '#1D2D47' }))
    $border.BorderThickness = [System.Windows.Thickness]::new(1)

    $grid = New-Object System.Windows.Controls.Grid
    $grid.ColumnDefinitions.Add((New-Object System.Windows.Controls.ColumnDefinition -Property @{ Width = [System.Windows.GridLength]::new(42) }))
    $grid.ColumnDefinitions.Add((New-Object System.Windows.Controls.ColumnDefinition -Property @{ Width = [System.Windows.GridLength]::new(1, [System.Windows.GridUnitType]::Star) }))
    $grid.ColumnDefinitions.Add((New-Object System.Windows.Controls.ColumnDefinition -Property @{ Width = [System.Windows.GridLength]::Auto }))

    $doneButton = New-Object System.Windows.Controls.Button
    $doneButton.Content = $(if ($Item.Done) { '✓' } else { '○' })
    $doneButton.FontSize = 20
    $doneButton.FontWeight = 'SemiBold'
    $doneButton.Width = 34
    $doneButton.Height = 34
    $doneButton.Padding = [System.Windows.Thickness]::new(0)
    $doneButton.Margin = [System.Windows.Thickness]::new(0, 2, 10, 0)
    $doneButton.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString($(if ($Item.Done) { '#1E6248' } else { '#1D2D47' }))
    $doneButton.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#FFFFFF')
    $doneButton.ToolTip = $(if ($Item.Done) { 'Tamamlanmadı olarak işaretle' } else { 'Tamamlandı olarak işaretle' })
    $doneButton.Tag = $Item.Id
    $doneButton.Add_Click({
        param($sender, $eventArgs)
        $target = @($script:Plan | Where-Object { $_.Id -eq [string]$sender.Tag }) | Select-Object -First 1
        if ($null -ne $target) {
            $target.Done = -not [bool]$target.Done
            if (Save-Plan) { Render-Plan }
        }
    })
    [System.Windows.Controls.Grid]::SetColumn($doneButton, 0)
    $grid.Children.Add($doneButton) | Out-Null

    $details = New-Object System.Windows.Controls.StackPanel
    $details.VerticalAlignment = 'Center'
    $subject = New-Object System.Windows.Controls.TextBlock
    $subject.Text = $Item.Subject
    $subject.FontSize = 15
    $subject.FontWeight = 'SemiBold'
    $subject.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString($(if ($Item.Done) { '#A6C6B8' } else { '#F1F5FC' }))
    $subject.TextTrimming = 'CharacterEllipsis'
    $topic = New-Object System.Windows.Controls.TextBlock
    $topic.Text = $(if ([string]::IsNullOrWhiteSpace($Item.Topic)) { 'Konu belirtilmedi' } else { $Item.Topic })
    $topic.FontSize = 12
    $topic.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#91A0BA')
    $topic.Margin = [System.Windows.Thickness]::new(0, 4, 10, 0)
    $topic.TextTrimming = 'CharacterEllipsis'
    $details.Children.Add($subject) | Out-Null
    $details.Children.Add($topic) | Out-Null
    [System.Windows.Controls.Grid]::SetColumn($details, 1)
    $grid.Children.Add($details) | Out-Null

    $right = New-Object System.Windows.Controls.StackPanel
    $right.VerticalAlignment = 'Center'
    $right.HorizontalAlignment = 'Right'
    $right.Margin = [System.Windows.Thickness]::new(12, 0, 0, 0)
    $dateLine = New-Object System.Windows.Controls.TextBlock
    $dateLine.Text = (Get-DateLabel (Get-PlanDate $Item.Date))
    $dateLine.FontSize = 12
    $dateLine.FontWeight = 'SemiBold'
    $dateLine.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#C7D2E7')
    $timeLine = New-Object System.Windows.Controls.TextBlock
    $timeLine.Text = "$($Item.Time)  ·  $($Item.Duration) dk"
    $timeLine.FontSize = 12
    $timeLine.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#91A0BA')
    $timeLine.Margin = [System.Windows.Thickness]::new(0, 4, 0, 0)
    $deleteButton = New-Object System.Windows.Controls.Button
    $deleteButton.Content = 'Sil'
    $deleteButton.FontSize = 11
    $deleteButton.Padding = [System.Windows.Thickness]::new(10, 5, 10, 5)
    $deleteButton.Margin = [System.Windows.Thickness]::new(0, 7, 0, 0)
    $deleteButton.HorizontalAlignment = 'Right'
    $deleteButton.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#263047')
    $deleteButton.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString('#BCC7DA')
    $deleteButton.Tag = $Item.Id
    $deleteButton.Add_Click({
        param($sender, $eventArgs)
        $id = [string]$sender.Tag
        $script:Plan = @($script:Plan | Where-Object { $_.Id -ne $id })
        if (Save-Plan) { Render-Plan }
    })
    $right.Children.Add($dateLine) | Out-Null
    $right.Children.Add($timeLine) | Out-Null
    $right.Children.Add($deleteButton) | Out-Null
    [System.Windows.Controls.Grid]::SetColumn($right, 2)
    $grid.Children.Add($right) | Out-Null

    $border.Child = $grid
    return $border
}

function Render-Plan {
    $todayText = [datetime]::Today.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
    $todayItems = @($script:Plan | Where-Object { $_.Date -eq $todayText })
    $week = Get-WeekBounds
    $weekItems = @($script:Plan | Where-Object {
        $date = Get-PlanDate $_.Date
        $date -ge $week.Start -and $date -lt $week.End
    })
    $doneCount = @($weekItems | Where-Object { $_.Done }).Count
    $focusMinutes = ($weekItems | Where-Object { $_.Done } | Measure-Object -Property Duration -Sum).Sum
    if ($null -eq $focusMinutes) { $focusMinutes = 0 }
    $script:Window.FindName('TodayCount').Text = [string]$todayItems.Count
    $script:Window.FindName('WeekCount').Text = "$doneCount / $($weekItems.Count)"
    $script:Window.FindName('FocusMinutes').Text = "$focusMinutes dk"
    $script:Window.FindName('WeekProgress').Value = $(if ($weekItems.Count -gt 0) { 100 * $doneCount / $weekItems.Count } else { 0 })
    $script:Window.FindName('WeekCaption').Text = $(if ($weekItems.Count -gt 0) { "$doneCount / $($weekItems.Count) seans tamamlandı" } else { 'Bu hafta için henüz seans yok' })

    $items = @($script:Plan | Sort-Object Date, Time)
    switch ($script:ActiveFilter) {
        'today' { $items = @($items | Where-Object { $_.Date -eq $todayText }) }
        'upcoming' { $items = @($items | Where-Object { $_.Date -gt $todayText }) }
    }

    $list = $script:Window.FindName('PlanList')
    $list.Children.Clear()
    foreach ($item in $items) { $list.Children.Add((New-PlanCard $item)) | Out-Null }
    $empty = $script:Window.FindName('EmptyState')
    $empty.Visibility = $(if ($items.Count -eq 0) { 'Visible' } else { 'Collapsed' })
    $script:Window.FindName('ListCount').Text = "$($items.Count) seans"
    Set-FilterButtonState
}

$script:Plan = @(Read-Plan)

$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Ders Planlayıcısı" Height="790" Width="1240"
        MinHeight="670" MinWidth="1030" WindowStartupLocation="CenterScreen"
        Background="#0B1020" Foreground="#E8EDF7" FontFamily="Segoe UI">
  <Window.Resources>
    <Style TargetType="Button">
      <Setter Property="Foreground" Value="#F5F7FF"/>
      <Setter Property="Background" Value="#233354"/>
      <Setter Property="BorderThickness" Value="0"/>
      <Setter Property="Padding" Value="13,9"/>
      <Setter Property="FontSize" Value="12"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border x:Name="ButtonBorder" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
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
    <Style TargetType="TextBox">
      <Setter Property="Foreground" Value="#F2F5FC"/><Setter Property="Background" Value="#0E1728"/>
      <Setter Property="BorderBrush" Value="#263550"/><Setter Property="BorderThickness" Value="1"/>
      <Setter Property="Padding" Value="11,9"/><Setter Property="FontSize" Value="13"/>
      <Setter Property="CaretBrush" Value="#FFFFFF"/>
    </Style>
    <Style TargetType="DatePicker">
      <Setter Property="Foreground" Value="#F2F5FC"/><Setter Property="Background" Value="#0E1728"/>
      <Setter Property="BorderBrush" Value="#263550"/><Setter Property="BorderThickness" Value="1"/>
      <Setter Property="Padding" Value="7,5"/><Setter Property="FontSize" Value="13"/>
    </Style>
    <Style TargetType="ComboBox">
      <Setter Property="Foreground" Value="#F2F5FC"/><Setter Property="Background" Value="#0E1728"/>
      <Setter Property="BorderBrush" Value="#263550"/><Setter Property="BorderThickness" Value="1"/>
      <Setter Property="Padding" Value="8,6"/><Setter Property="FontSize" Value="13"/>
    </Style>
  </Window.Resources>
  <Grid Margin="28">
    <Grid.RowDefinitions><RowDefinition Height="76"/><RowDefinition Height="*"/><RowDefinition Height="24"/></Grid.RowDefinitions>
    <Grid Grid.Row="0" Margin="0,0,0,18">
      <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
      <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
        <Border Width="42" Height="42" CornerRadius="12" Background="#1D2F58" Margin="0,0,13,0">
          <TextBlock Text="✦" FontSize="23" Foreground="#8FB1FF" HorizontalAlignment="Center" VerticalAlignment="Center"/>
        </Border>
        <StackPanel VerticalAlignment="Center">
          <TextBlock Text="Ders Planlayıcısı" FontSize="24" FontWeight="Bold" Foreground="#F4F7FF"/>
          <TextBlock Text="Küçük adımlar, düzenli ilerleme." FontSize="12" Foreground="#91A0BD" Margin="0,3,0,0"/>
        </StackPanel>
      </StackPanel>
      <Border Grid.Column="1" Background="#121B2D" CornerRadius="10" Padding="13,9" VerticalAlignment="Center">
        <TextBlock x:Name="HeaderDate" FontSize="12" FontWeight="SemiBold" Foreground="#C7D2E7"/>
      </Border>
    </Grid>
    <Grid Grid.Row="1">
      <Grid.ColumnDefinitions><ColumnDefinition Width="310"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
      <Border Grid.Column="0" Background="#121B2D" CornerRadius="16" Padding="20" Margin="0,0,18,0">
        <ScrollViewer VerticalScrollBarVisibility="Auto">
          <StackPanel>
            <TextBlock Text="Yeni çalışma seansı" FontSize="18" FontWeight="Bold" Foreground="#F3F6FD"/>
            <TextBlock Text="Planına bir ders ekle." FontSize="12" Foreground="#91A0BD" Margin="0,5,0,18"/>
            <TextBlock Text="DERS" FontSize="10" FontWeight="Bold" Foreground="#8494B1" Margin="0,0,0,6"/>
            <TextBox x:Name="SubjectInput" MaxLength="40"/>
            <TextBlock Text="KONU (İSTEĞE BAĞLI)" FontSize="10" FontWeight="Bold" Foreground="#8494B1" Margin="0,14,0,6"/>
            <TextBox x:Name="TopicInput" MaxLength="70"/>
            <TextBlock Text="TARİH" FontSize="10" FontWeight="Bold" Foreground="#8494B1" Margin="0,14,0,6"/>
            <DatePicker x:Name="DateInput"/>
            <Grid Margin="0,14,0,0">
              <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="14"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
              <StackPanel Grid.Column="0">
                <TextBlock Text="SAAT" FontSize="10" FontWeight="Bold" Foreground="#8494B1" Margin="0,0,0,6"/>
                <TextBox x:Name="TimeInput" MaxLength="5"/>
              </StackPanel>
              <StackPanel Grid.Column="2">
                <TextBlock Text="SÜRE" FontSize="10" FontWeight="Bold" Foreground="#8494B1" Margin="0,0,0,6"/>
                <ComboBox x:Name="DurationInput" SelectedIndex="2">
                  <ComboBoxItem Content="25 dakika"/><ComboBoxItem Content="45 dakika"/><ComboBoxItem Content="60 dakika"/>
                  <ComboBoxItem Content="90 dakika"/><ComboBoxItem Content="120 dakika"/>
                </ComboBox>
              </StackPanel>
            </Grid>
            <Button x:Name="AddButton" Content="+  Plana ekle" Background="#3459D4" FontSize="13" Padding="14,12" Margin="0,20,0,0"/>
            <Border Background="#0F192A" CornerRadius="10" Padding="12" Margin="0,17,0,0">
              <StackPanel>
                <TextBlock Text="İPUCU" FontSize="10" FontWeight="Bold" Foreground="#8FB1FF"/>
                <TextBlock Text="Kısa seanslar planla ve bitirdiklerini işaretle. İlerlemen bu hafta bölümünde görünür." FontSize="11" Foreground="#9AA9C1" TextWrapping="Wrap" Margin="0,5,0,0" LineHeight="17"/>
              </StackPanel>
            </Border>
          </StackPanel>
        </ScrollViewer>
      </Border>
      <Grid Grid.Column="1">
        <Grid.RowDefinitions><RowDefinition Height="112"/><RowDefinition Height="59"/><RowDefinition Height="*"/></Grid.RowDefinitions>
        <Grid Grid.Row="0" Margin="0,0,0,16">
          <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/><ColumnDefinition Width="*"/></Grid.ColumnDefinitions>
          <Border Grid.Column="0" Background="#121B2D" CornerRadius="13" Padding="17" Margin="0,0,12,0">
            <StackPanel><TextBlock Text="BUGÜNÜN SEANSI" FontSize="10" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="TodayCount" Text="0" FontSize="25" FontWeight="Bold" Foreground="#F4F7FF" Margin="0,6,0,0"/><TextBlock Text="planlandı" FontSize="11" Foreground="#91A0BD"/></StackPanel>
          </Border>
          <Border Grid.Column="1" Background="#121B2D" CornerRadius="13" Padding="17" Margin="0,0,12,0">
            <StackPanel><TextBlock Text="BU HAFTA" FontSize="10" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="WeekCount" Text="0 / 0" FontSize="25" FontWeight="Bold" Foreground="#F4F7FF" Margin="0,6,0,0"/><TextBlock x:Name="WeekCaption" Text="Henüz seans yok" FontSize="11" Foreground="#91A0BD"/><ProgressBar x:Name="WeekProgress" Height="4" Maximum="100" Value="0" Margin="0,7,0,0" Background="#26344B" Foreground="#6FAFEE" BorderThickness="0"/></StackPanel>
          </Border>
          <Border Grid.Column="2" Background="#121B2D" CornerRadius="13" Padding="17">
            <StackPanel><TextBlock Text="TAMAMLANAN ODAK" FontSize="10" FontWeight="Bold" Foreground="#8293B4"/><TextBlock x:Name="FocusMinutes" Text="0 dk" FontSize="25" FontWeight="Bold" Foreground="#83D4B1" Margin="0,6,0,0"/><TextBlock Text="bu hafta" FontSize="11" Foreground="#91A0BD"/></StackPanel>
          </Border>
        </Grid>
        <Grid Grid.Row="1" Margin="0,0,0,12">
          <Grid.ColumnDefinitions><ColumnDefinition Width="*"/><ColumnDefinition Width="Auto"/></Grid.ColumnDefinitions>
          <StackPanel VerticalAlignment="Center">
            <TextBlock Text="Çalışma planın" FontSize="18" FontWeight="Bold" Foreground="#F3F6FD"/>
            <TextBlock x:Name="ListCount" Text="0 seans" FontSize="11" Foreground="#91A0BD" Margin="0,2,0,0"/>
          </StackPanel>
          <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
            <Button x:Name="FilterToday" Content="Bugün" Background="#3459D4" Margin="0,0,7,0"/>
            <Button x:Name="FilterUpcoming" Content="Yaklaşan" Background="#17243A" Foreground="#A9B7D0" Margin="0,0,7,0"/>
            <Button x:Name="FilterAll" Content="Tümü" Background="#17243A" Foreground="#A9B7D0"/>
          </StackPanel>
        </Grid>
        <Grid Grid.Row="2">
          <ScrollViewer VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
            <StackPanel x:Name="PlanList"/>
          </ScrollViewer>
          <Border x:Name="EmptyState" Background="#111B2C" BorderBrush="#1D2D47" BorderThickness="1" CornerRadius="14" Padding="28" HorizontalAlignment="Stretch" VerticalAlignment="Top" Margin="0,24,0,0">
            <StackPanel HorizontalAlignment="Center">
              <TextBlock Text="✦" FontSize="27" Foreground="#5872AE" HorizontalAlignment="Center"/>
              <TextBlock Text="Burada henüz seans yok" FontSize="15" FontWeight="SemiBold" Foreground="#D5DEED" HorizontalAlignment="Center" Margin="0,8,0,0"/>
              <TextBlock Text="İlk çalışma seansını soldaki formdan ekleyebilirsin." FontSize="12" Foreground="#91A0BD" HorizontalAlignment="Center" TextWrapping="Wrap" Margin="0,5,0,0"/>
            </StackPanel>
          </Border>
        </Grid>
      </Grid>
    </Grid>
    <TextBlock Grid.Row="2" Text="Otomatik kaydedilir · Bu bilgisayardaki kullanıcı klasöründe saklanır" FontSize="10" Foreground="#64748B" VerticalAlignment="Bottom" HorizontalAlignment="Left" Margin="2,5,0,0"/>
  </Grid>
</Window>
'@

try {
    [xml]$xamlDocument = $xaml
    $reader = New-Object System.Xml.XmlNodeReader $xamlDocument
    $script:Window = [Windows.Markup.XamlReader]::Load($reader)
}
catch {
    [System.Windows.MessageBox]::Show("Uygulama penceresi açılamadı.`n`n$($_.Exception.Message)", 'Ders Planlayıcısı', 'OK', 'Error') | Out-Null
    exit 1
}

$script:Window.FindName('HeaderDate').Text = [datetime]::Today.ToString('dddd, d MMMM yyyy', $script:UiCulture)
$script:Window.FindName('DateInput').SelectedDate = [datetime]::Today
$script:Window.FindName('TimeInput').Text = '16:00'

$script:Window.FindName('AddButton').Add_Click({
    $subject = $script:Window.FindName('SubjectInput').Text.Trim()
    $topic = $script:Window.FindName('TopicInput').Text.Trim()
    $selectedDate = $script:Window.FindName('DateInput').SelectedDate
    $timeText = $script:Window.FindName('TimeInput').Text.Trim()
    $durationText = [string]$script:Window.FindName('DurationInput').SelectedItem.Content

    if ([string]::IsNullOrWhiteSpace($subject)) {
        [System.Windows.MessageBox]::Show('Ders adını yazıp tekrar dene.', 'Ders adı gerekli', 'OK', 'Information') | Out-Null
        $script:Window.FindName('SubjectInput').Focus() | Out-Null
        return
    }
    if ($null -eq $selectedDate) {
        [System.Windows.MessageBox]::Show('Plan için bir tarih seç.', 'Tarih gerekli', 'OK', 'Information') | Out-Null
        return
    }
    if ($timeText -notmatch '^(?:[01]\d|2[0-3]):[0-5]\d$') {
        [System.Windows.MessageBox]::Show('Saati 24 saat biçiminde yaz. Örnek: 16:30', 'Saat biçimi', 'OK', 'Information') | Out-Null
        $script:Window.FindName('TimeInput').Focus() | Out-Null
        return
    }

    $duration = [int]($durationText -replace '[^0-9]', '')
    $script:Plan += [pscustomobject]@{
        Id       = [guid]::NewGuid().ToString('N')
        Subject  = $subject
        Topic    = $topic
        Date     = $selectedDate.ToString('yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
        Time     = $timeText
        Duration = $duration
        Done     = $false
    }
    if (Save-Plan) {
        $script:ActiveFilter = 'all'
        $script:Window.FindName('SubjectInput').Clear()
        $script:Window.FindName('TopicInput').Clear()
        Render-Plan
    }
})

$script:Window.FindName('FilterToday').Add_Click({ $script:ActiveFilter = 'today'; Render-Plan })
$script:Window.FindName('FilterUpcoming').Add_Click({ $script:ActiveFilter = 'upcoming'; Render-Plan })
$script:Window.FindName('FilterAll').Add_Click({ $script:ActiveFilter = 'all'; Render-Plan })

Render-Plan
$null = $script:Window.ShowDialog()
