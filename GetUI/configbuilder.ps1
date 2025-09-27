Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName Microsoft.VisualBasic

# Configuration
$logPath = "$env:TEMP\XMLGenerator_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"

# Interface WPF aux couleurs Inforsud Technologies
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="INFORSUD Technologies - Gestionnaire de Configuration WinGet"
        Height="950" Width="1400" MinHeight="800" MinWidth="1200"
        WindowStartupLocation="CenterScreen"
        Background="#F8F9FA"
        FontFamily="Segoe UI">
    
    <Window.Resources>
        <!-- Couleurs Inforsud Technologies -->
        <SolidColorBrush x:Key="InforsudBlue" Color="#1E3A8A"/>
        <SolidColorBrush x:Key="InforsudLightBlue" Color="#3B82F6"/>
        <SolidColorBrush x:Key="InforsudAccent" Color="#F59E0B"/>
        <SolidColorBrush x:Key="InforsudGray" Color="#6B7280"/>
        <SolidColorBrush x:Key="InforsudDarkGray" Color="#374151"/>
        <SolidColorBrush x:Key="InforsudSuccess" Color="#10B981"/>
        <SolidColorBrush x:Key="InforsudWarning" Color="#F59E0B"/>
        <SolidColorBrush x:Key="InforsudError" Color="#EF4444"/>
        
        <!-- Styles boutons -->
        <Style x:Key="InforsudButton" TargetType="Button">
            <Setter Property="Background" Value="{StaticResource InforsudBlue}"/>
            <Setter Property="Foreground" Value="White"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Padding" Value="16,8"/>
            <Setter Property="Margin" Value="4"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="12"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border Background="{TemplateBinding Background}" 
                                CornerRadius="6" Padding="{TemplateBinding Padding}"
                                BorderBrush="#E5E7EB" BorderThickness="1">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter Property="Background" Value="{StaticResource InforsudLightBlue}"/>
                                <Setter Property="BorderBrush" Value="{StaticResource InforsudBlue}"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter Property="Background" Value="{StaticResource InforsudBlue}"/>
                                <Setter Property="BorderBrush" Value="{StaticResource InforsudDarkGray}"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
        
        <Style x:Key="InforsudButtonSecondary" TargetType="Button" BasedOn="{StaticResource InforsudButton}">
            <Setter Property="Background" Value="{StaticResource InforsudGray}"/>
        </Style>
        
        <Style x:Key="InforsudButtonAccent" TargetType="Button" BasedOn="{StaticResource InforsudButton}">
            <Setter Property="Background" Value="{StaticResource InforsudAccent}"/>
        </Style>
        
        <Style x:Key="InforsudButtonSuccess" TargetType="Button" BasedOn="{StaticResource InforsudButton}">
            <Setter Property="Background" Value="{StaticResource InforsudSuccess}"/>
        </Style>
        
        <Style x:Key="InforsudButtonError" TargetType="Button" BasedOn="{StaticResource InforsudButton}">
            <Setter Property="Background" Value="{StaticResource InforsudError}"/>
        </Style>
        
        <Style x:Key="InforsudButtonPrimary" TargetType="Button" BasedOn="{StaticResource InforsudButton}">
            <Setter Property="Background" Value="{StaticResource InforsudAccent}"/>
            <Setter Property="FontSize" Value="16"/>
            <Setter Property="FontWeight" Value="Bold"/>
            <Setter Property="Padding" Value="24,12"/>
        </Style>
        
        <!-- Style TextBox simplifié -->
        <Style x:Key="InforsudTextBox" TargetType="TextBox">
            <Setter Property="Padding" Value="12,8"/>
            <Setter Property="FontSize" Value="14"/>
            <Setter Property="FontWeight" Value="Normal"/>
            <Setter Property="BorderBrush" Value="#D1D5DB"/>
            <Setter Property="BorderThickness" Value="2"/>
            <Setter Property="Background" Value="White"/>
            <Setter Property="Foreground" Value="#000000"/>
            <Setter Property="CaretBrush" Value="#1E3A8A"/>
            <Setter Property="SelectionBrush" Value="#3B82F6"/>
            <Setter Property="VerticalContentAlignment" Value="Center"/>
            <Setter Property="HorizontalContentAlignment" Value="Left"/>
            <Style.Triggers>
                <Trigger Property="IsFocused" Value="True">
                    <Setter Property="BorderBrush" Value="#1E3A8A"/>
                    <Setter Property="BorderThickness" Value="2"/>
                </Trigger>
                <Trigger Property="IsMouseOver" Value="True">
                    <Setter Property="BorderBrush" Value="#3B82F6"/>
                </Trigger>
            </Style.Triggers>
        </Style>
        
        <!-- Style ComboBox -->
        <Style x:Key="InforsudComboBox" TargetType="ComboBox">
            <Setter Property="Padding" Value="12,8"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="BorderBrush" Value="#D1D5DB"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Background" Value="White"/>
        </Style>
    </Window.Resources>

    <Grid>
        <Grid.RowDefinitions>
            <RowDefinition Height="120"/>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="220"/>
        </Grid.RowDefinitions>
        
        <!-- Header Inforsud Technologies -->
        <Border Grid.Row="0">
            <Border.Background>
                <LinearGradientBrush StartPoint="0,0" EndPoint="1,0">
                    <GradientStop Color="#1E3A8A" Offset="0"/>
                    <GradientStop Color="#3B82F6" Offset="1"/>
                </LinearGradientBrush>
            </Border.Background>
            
            <Grid Margin="30,0">
                <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                    <!-- Logo/Icône Inforsud -->
                    <Border Background="White" CornerRadius="12" Padding="12" Margin="0,0,20,0">
                        <TextBlock Text="⚡" FontSize="32" Foreground="{StaticResource InforsudBlue}" VerticalAlignment="Center"/>
                    </Border>
                    
                    <StackPanel VerticalAlignment="Center">
                        <TextBlock Text="INFORSUD Technologies" FontSize="28" FontWeight="Bold" Foreground="White"/>
                        <TextBlock Text="Gestionnaire de Configuration WinGet" FontSize="16" Foreground="#E5E7EB" Margin="0,4,0,0"/>
                        <TextBlock x:Name="StatusText" Text="Solution d'accompagnement technologique" FontSize="12" Foreground="#93C5FD" Margin="0,2,0,0"/>
                    </StackPanel>
                </StackPanel>
                
                <!-- Informations entreprise -->
                <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" VerticalAlignment="Center">
                    <StackPanel Margin="0,0,20,0" HorizontalAlignment="Right">
                        <TextBlock Text="🏢 Expertise depuis 1985" FontSize="12" Foreground="White" HorizontalAlignment="Right"/>
                        <TextBlock Text="🌍 Occitanie | 70+ collaborateurs" FontSize="11" Foreground="#E5E7EB" HorizontalAlignment="Right" Margin="0,2,0,0"/>
                        <TextBlock Text="⚙️ Infrastructure • Cloud • Cybersécurité" FontSize="10" Foreground="#93C5FD" HorizontalAlignment="Right" Margin="0,2,0,0"/>
                    </StackPanel>
                </StackPanel>
            </Grid>
        </Border>
        
        <!-- Zone de recherche et contrôles -->
        <Border Grid.Row="1" Background="White" Padding="20" BorderBrush="#E5E7EB" BorderThickness="0,0,0,1">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="220"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                
                <!-- Zone de recherche -->
                <StackPanel Grid.Column="0" Orientation="Horizontal" VerticalAlignment="Center">
                    <Border Background="{StaticResource InforsudBlue}" CornerRadius="8" Padding="10" Margin="0,0,12,0">
                        <TextBlock Text="🔍" FontSize="16" Foreground="White"/>
                    </Border>
                    <StackPanel>
                        <TextBlock Text="Recherche de logiciels" FontSize="12" FontWeight="SemiBold" Foreground="{StaticResource InforsudDarkGray}" Margin="0,0,0,2"/>
                        <TextBox x:Name="SearchBox" Width="350" Height="38" Style="{StaticResource InforsudTextBox}"
                                 Text="" VerticalAlignment="Center"/>
                    </StackPanel>
                    <Button x:Name="SearchBtn" Content="🔍 Rechercher" Style="{StaticResource InforsudButton}"
                            Height="38" Margin="12,0,0,0"/>
                </StackPanel>
                
                <!-- Gestion des catégories -->
                <StackPanel Grid.Column="1" Margin="20,0">
                    <TextBlock Text="📁 Catégorie de destination" FontSize="12" FontWeight="SemiBold" 
                               Foreground="{StaticResource InforsudDarkGray}" Margin="0,0,0,4"/>
                    <ComboBox x:Name="CategoryCombo" Height="38" Style="{StaticResource InforsudComboBox}" IsEditable="True"/>
                    <Button x:Name="NewCategoryBtn" Content="➕ Nouvelle catégorie" Style="{StaticResource InforsudButtonSecondary}"
                            Height="32" FontSize="11" Margin="0,6,0,0"/>
                </StackPanel>
                
                <!-- Actions principales -->
                <StackPanel Grid.Column="2" Orientation="Horizontal" VerticalAlignment="Center" Margin="20,0,0,0">
                    <Button x:Name="AddSelectedBtn" Content="➕ Ajouter sélection" 
                            Style="{StaticResource InforsudButtonSuccess}" Height="40" IsEnabled="False" MinWidth="150"/>
                    <Button x:Name="ClearSearchBtn" Content="🧹 Nettoyer" 
                            Style="{StaticResource InforsudButtonSecondary}" Height="40" MinWidth="100"/>
                </StackPanel>
            </Grid>
        </Border>
        
        <!-- Zone principale avec panneaux -->
        <Grid Grid.Row="2" Margin="20">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>
            
            <!-- Panneau résultats WinGet -->
            <Border Grid.Column="0" Background="White" CornerRadius="12" Margin="0,0,10,0" 
                    BorderBrush="#E5E7EB" BorderThickness="1">
                <Border.Effect>
                    <DropShadowEffect Color="Black" Opacity="0.1" ShadowDepth="2" BlurRadius="8"/>
                </Border.Effect>
                
                <Grid Margin="20">
                    <Grid.RowDefinitions>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="*"/>
                    </Grid.RowDefinitions>
                    
                    <!-- En-tête résultats -->
                    <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,16">
                        <Border Background="{StaticResource InforsudLightBlue}" CornerRadius="8" Padding="8">
                            <TextBlock Text="📦" FontSize="18" Foreground="White"/>
                        </Border>
                        <StackPanel Margin="12,0,0,0" VerticalAlignment="Center">
                            <TextBlock Text="Résultats de recherche WinGet" FontSize="16" FontWeight="Bold" 
                                       Foreground="{StaticResource InforsudDarkGray}"/>
                            <TextBlock x:Name="ResultCount" Text="Lancez une recherche pour voir les résultats" FontSize="12" 
                                       Foreground="{StaticResource InforsudGray}" Margin="0,2,0,0"/>
                        </StackPanel>
                    </StackPanel>
                    
                    <!-- Contrôles sélection -->
                    <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
                        <Button x:Name="SelectAllSearchBtn" Content="☑️ Tout sélectionner" Style="{StaticResource InforsudButtonSuccess}"
                                FontSize="11" Height="32" MinWidth="140"/>
                        <Button x:Name="ClearAllSearchBtn" Content="☐ Tout désélectionner" Style="{StaticResource InforsudButtonError}"
                                FontSize="11" Height="32" MinWidth="140"/>
                    </StackPanel>
                    
                    <!-- Liste résultats -->
                    <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
                        <StackPanel x:Name="SearchResults"/>
                    </ScrollViewer>
                </Grid>
            </Border>
            
            <!-- Panneau configuration -->
            <Border Grid.Column="1" Background="White" CornerRadius="12" Margin="10,0,0,0" 
                    BorderBrush="#E5E7EB" BorderThickness="1">
                <Border.Effect>
                    <DropShadowEffect Color="Black" Opacity="0.1" ShadowDepth="2" BlurRadius="8"/>
                </Border.Effect>
                
                <Grid Margin="20">
                    <Grid.RowDefinitions>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="Auto"/>
                        <RowDefinition Height="*"/>
                        <RowDefinition Height="Auto"/>
                    </Grid.RowDefinitions>
                    
                    <!-- En-tête configuration -->
                    <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,16">
                        <Border Background="{StaticResource InforsudAccent}" CornerRadius="8" Padding="8">
                            <TextBlock Text="⚙️" FontSize="18" Foreground="White"/>
                        </Border>
                        <StackPanel Margin="12,0,0,0" VerticalAlignment="Center">
                            <TextBlock Text="Configuration XML" FontSize="16" FontWeight="Bold" 
                                       Foreground="{StaticResource InforsudDarkGray}"/>
                            <TextBlock x:Name="ConfigCount" Text="Aucun logiciel configuré" FontSize="12" 
                                       Foreground="{StaticResource InforsudGray}" Margin="0,2,0,0"/>
                        </StackPanel>
                    </StackPanel>
                    
                    <!-- Contrôles configuration -->
                    <StackPanel Grid.Row="1" Orientation="Horizontal" Margin="0,0,0,12">
                        <Button x:Name="RemoveSelectedBtn" Content="➖ Retirer" Style="{StaticResource InforsudButtonError}"
                                FontSize="11" Height="32" MinWidth="100" IsEnabled="False"/>
                        <Button x:Name="ClearConfigBtn" Content="🗑️ Vider tout" Style="{StaticResource InforsudButtonSecondary}"
                                FontSize="11" Height="32" MinWidth="100"/>
                    </StackPanel>
                    
                    <!-- Arbre configuration -->
                    <ScrollViewer Grid.Row="2" VerticalScrollBarVisibility="Auto">
                        <TreeView x:Name="ConfigTree" Background="Transparent">
                            <TreeView.ContextMenu>
                                <ContextMenu x:Name="TreeContextMenu">
                                    <MenuItem x:Name="RemoveMenuItem" Header="🗑️ Supprimer cet élément" />
                                    <MenuItem x:Name="RemoveCategoryMenuItem" Header="📁 Supprimer cette catégorie" />
                                </ContextMenu>
                            </TreeView.ContextMenu>
                        </TreeView>
                    </ScrollViewer>
                    
                    <!-- Bouton création XML -->
                    <Button Grid.Row="3" x:Name="CreateXmlBtn" Content="🚀 GÉNÉRER CONFIGURATION XML" 
                            Style="{StaticResource InforsudButtonPrimary}" Height="56" Margin="0,16,0,0"/>
                </Grid>
            </Border>
        </Grid>
        
        <!-- Zone de logs Inforsud -->
        <Border Grid.Row="3" Background="{StaticResource InforsudDarkGray}" CornerRadius="12" Margin="20">
            <Border.Effect>
                <DropShadowEffect Color="Black" Opacity="0.15" ShadowDepth="3" BlurRadius="10"/>
            </Border.Effect>
            
            <Grid Margin="20">
                <Grid.RowDefinitions>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="*"/>
                </Grid.RowDefinitions>
                
                <!-- En-tête logs -->
                <StackPanel Grid.Row="0" Orientation="Horizontal" Margin="0,0,0,12">
                    <Border Background="{StaticResource InforsudAccent}" CornerRadius="6" Padding="6">
                        <TextBlock Text="📋" FontSize="14" Foreground="White"/>
                    </Border>
                    <TextBlock Text="Journal d'activité - INFORSUD Technologies" FontSize="14" FontWeight="Bold" 
                               Foreground="White" VerticalAlignment="Center" Margin="12,0,0,0"/>
                    <Button x:Name="ClearLogBtn" Content="🧹 Effacer" Style="{StaticResource InforsudButtonSecondary}"
                            FontSize="11" Height="28" Width="80" Margin="20,0,0,0" Background="#4B5563"/>
                </StackPanel>
                
                <!-- Zone de logs -->
                <Border Grid.Row="1" Background="#1F2937" CornerRadius="8" BorderBrush="#374151" BorderThickness="1">
                    <TextBox x:Name="LogBox" 
                             Background="Transparent" Foreground="#F3F4F6" 
                             FontFamily="Consolas" FontSize="11"
                             IsReadOnly="True" TextWrapping="Wrap"
                             VerticalScrollBarVisibility="Auto"
                             BorderThickness="0" Padding="12"/>
                </Border>
            </Grid>
        </Border>
    </Grid>
</Window>
"@

# Chargement de l'interface
try {
    $reader = (New-Object System.Xml.XmlNodeReader $xaml)
    $window = [Windows.Markup.XamlReader]::Load($reader)
} catch {
    Write-Host "Erreur chargement interface : $_" -ForegroundColor Red
    return
}

# Récupération des contrôles
$searchBox = $window.FindName("SearchBox")
$searchBtn = $window.FindName("SearchBtn")
$categoryCombo = $window.FindName("CategoryCombo")
$newCategoryBtn = $window.FindName("NewCategoryBtn")
$addSelectedBtn = $window.FindName("AddSelectedBtn")
$clearSearchBtn = $window.FindName("ClearSearchBtn")
$searchResults = $window.FindName("SearchResults")
$resultCount = $window.FindName("ResultCount")
$selectAllSearchBtn = $window.FindName("SelectAllSearchBtn")
$clearAllSearchBtn = $window.FindName("ClearAllSearchBtn")
$configTree = $window.FindName("ConfigTree")
$configCount = $window.FindName("ConfigCount")
$removeSelectedBtn = $window.FindName("RemoveSelectedBtn")
$clearConfigBtn = $window.FindName("ClearConfigBtn")
$createXmlBtn = $window.FindName("CreateXmlBtn")
$logBox = $window.FindName("LogBox")
$clearLogBtn = $window.FindName("ClearLogBtn")
$statusText = $window.FindName("StatusText")
$removeMenuItem = $window.FindName("RemoveMenuItem")
$removeCategoryMenuItem = $window.FindName("RemoveCategoryMenuItem")

# Variables globales
$script:searchCheckboxes = @()
$script:configData = @{}  # Structure: Category -> Array of Software Objects
$script:logEntries = @()

# Fonction de logging améliorée Inforsud
function Write-Log {
    param(
        [string]$Message,
        [ValidateSet("Info", "Success", "Warning", "Error", "Tech")]
        [string]$Type = "Info"
    )
    
    $timestamp = Get-Date -Format "HH:mm:ss"
    $emoji = @{
        "Info" = "ℹ️"
        "Success" = "✅"
        "Warning" = "⚠️"
        "Error" = "❌"
        "Tech" = "⚡"
    }[$Type]
    
    $logEntry = "[$timestamp] $emoji INFORSUD | $Message"
    $script:logEntries += $logEntry
    
    $logBox.AppendText("$logEntry`n")
    $logBox.ScrollToEnd()
    
    # Mise à jour du statut avec branding Inforsud
    switch ($Type) {
        "Success" { $statusText.Text = "✅ $Message" }
        "Error" { $statusText.Text = "❌ $Message" }
        "Warning" { $statusText.Text = "⚠️ $Message" }
        "Tech" { $statusText.Text = "⚡ $Message" }
        default { $statusText.Text = "🔧 $Message" }
    }
    
    [System.Windows.Forms.Application]::DoEvents()
}

# Initialisation des catégories métier Inforsud
function Initialize-Categories {
    $inforsudCategories = @(
        "Infrastructure & Réseaux", 
        "Cybersécurité", 
        "Développement", 
        "Cloud & Virtualisation", 
        "Bureautique & Productivité", 
        "Gestion & ERP", 
        "Communication", 
        "Multimédia", 
        "Outils Système",
        "Solutions Métier"
    )
    foreach ($cat in $inforsudCategories) {
        $categoryCombo.Items.Add($cat)
    }
    $categoryCombo.SelectedIndex = 0
}

# Fonction de recherche WinGet améliorée
function Search-WinGetPackages {
    param([string]$SearchTerm)
    
    if ([string]::IsNullOrWhiteSpace($SearchTerm)) {
        Write-Log "Terme de recherche requis pour lancer l'analyse" -Type "Warning"
        return
    }
    
    Write-Log "Analyse WinGet en cours pour : '$SearchTerm'" -Type "Tech"
    $searchBtn.IsEnabled = $false
    $searchBtn.Content = "⏳ Analyse..."
    
    try {
        # Exécution de winget search en mode invisible
        $processInfo = New-Object System.Diagnostics.ProcessStartInfo
        $processInfo.FileName = "cmd.exe"
        $processInfo.Arguments = "/c winget search `"$SearchTerm`" --accept-source-agreements"
        $processInfo.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
        $processInfo.CreateNoWindow = $true
        $processInfo.UseShellExecute = $false
        $processInfo.RedirectStandardOutput = $true
        $processInfo.RedirectStandardError = $true
        
        $process = New-Object System.Diagnostics.Process
        $process.StartInfo = $processInfo
        $process.Start() | Out-Null
        
        $wingetResults = $process.StandardOutput.ReadToEnd()
        $errorOutput = $process.StandardError.ReadToEnd()
        $process.WaitForExit()
        
        Write-Log "Données WinGet récupérées - Analyse en cours..." -Type "Tech"
        
        if (-not $wingetResults -or $wingetResults.Trim() -eq "" -or $wingetResults -match "No package found matching input criteria") {
            Write-Log "Aucun package trouvé pour '$SearchTerm' dans les dépôts WinGet" -Type "Warning"
            Display-SearchResults -Packages @() -SearchTerm $SearchTerm
            return
        }
        
        # Parsing des résultats avec logique améliorée
        $lines = $wingetResults -split "`r?`n" | Where-Object { $_ -and $_.Trim() -ne "" }
        $packages = @()
        
        Write-Log "Parsing de $($lines.Count) lignes de résultats WinGet" -Type "Tech"
        
        # Recherche plus flexible de l'en-tête
        $headerLineIndex = -1
        $separatorLineIndex = -1
        
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $line = $lines[$i]
            # Recherche de l'en-tête
            if ($line -match "Name.*Id.*Version" -or 
                $line -match "Nom.*Id.*Version" -or
                $line -match "^Name\s+Id" -or
                $line -match "^Nom\s+Id") {
                $headerLineIndex = $i
                Write-Log "En-tête WinGet détecté ligne $i" -Type "Tech"
                break
            }
        }
        
        # Recherche de la ligne de séparation après l'en-tête
        if ($headerLineIndex -ge 0) {
            for ($i = $headerLineIndex + 1; $i -lt $lines.Count; $i++) {
                if ($lines[$i] -match "^-+") {
                    $separatorLineIndex = $i
                    Write-Log "Séparateur de données trouvé ligne $i" -Type "Tech"
                    break
                }
            }
        }
        
        # Parsing des packages
        if ($headerLineIndex -eq -1) {
            Write-Log "Format WinGet non standard détecté - Application parsing alternatif" -Type "Warning"
            
            foreach ($line in $lines) {
                if ($line -match '^\s*$' -or $line -match '^-+' -or $line -match 'Found' -or $line -match 'More help') {
                    continue
                }
                
                if ($line.Length -gt 10 -and $line -notmatch '^Name' -and $line -notmatch '^Nom') {
                    $parts = $line -split '\s{2,}' | Where-Object { $_.Trim() -ne "" }
                    
                    if ($parts.Count -ge 2) {
                        $name = $parts[0].Trim()
                        $potentialId = $parts[1].Trim()
                        $restOfLine = if ($parts.Count -gt 2) { ($parts[2..($parts.Count-1)] -join " ").Trim() } else { "Dernière version" }
                        
                        $cleanId = $potentialId
                        $version = $restOfLine
                        
                        if ($potentialId -match '\s') {
                            if ($line -match '(\w+\.\w+(?:\.\w+)*)') {
                                $cleanId = $matches[1]
                                if ($line -match '(\d+\.\d+(?:\.\d+)*(?:\.\d+)*)') {
                                    $version = $matches[1]
                                }
                            }
                        }
                        
                        if ($name -ne "Name" -and $name -ne "Nom" -and $cleanId -ne "Id" -and $name.Length -lt 100) {
                            $packages += @{
                                Name = $name
                                Id = $cleanId
                                Version = $version
                            }
                        }
                    }
                }
            }
        } else {
            $startLine = if ($separatorLineIndex -ge 0) { $separatorLineIndex + 1 } else { $headerLineIndex + 1 }
            
            for ($i = $startLine; $i -lt $lines.Count; $i++) {
                $line = $lines[$i]
                
                if ($line -match '^\s*$' -or $line -match 'More help' -or $line -match 'Found') {
                    continue
                }
                
                $parts = $line -split '\s{2,}' | Where-Object { $_.Trim() -ne "" }
                
                if ($parts.Count -ge 2) {
                    $name = $parts[0].Trim()
                    $potentialId = $parts[1].Trim()
                    $restOfLine = if ($parts.Count -gt 2) { ($parts[2..($parts.Count-1)] -join " ").Trim() } else { "Dernière version" }
                    
                    $cleanId = $potentialId
                    $version = $restOfLine
                    
                    if ($potentialId -match '\s') {
                        if ($line -match '(\w+\.\w+(?:\.\w+)*)') {
                            $cleanId = $matches[1]
                        } else {
                            $cleanId = ($potentialId -split '\s')[0]
                        }
                    }
                    
                    if ($version -match '^(.+?)\s+Tag:') {
                        $version = $matches[1].Trim()
                    }
                    
                    if ($name.Length -lt 100 -and $cleanId.Length -lt 100 -and $cleanId -notmatch 'Tag:') {
                        $packages += @{
                            Name = $name
                            Id = $cleanId
                            Version = $version
                        }
                    }
                }
            }
        }
        
        Write-Log "Analyse terminée : $($packages.Count) packages WinGet identifiés" -Type "Success"
        Display-SearchResults -Packages $packages -SearchTerm $SearchTerm
        
    } catch {
        Write-Log "Erreur technique lors de l'analyse WinGet : $_" -Type "Error"
        Write-Log "Détails erreur : $($_.Exception.Message)" -Type "Error"
    } finally {
        $searchBtn.IsEnabled = $true
        $searchBtn.Content = "🔍 Rechercher"
    }
}

# Affichage des résultats avec style Inforsud
function Display-SearchResults {
    param(
        [array]$Packages,
        [string]$SearchTerm
    )
    
    $searchResults.Children.Clear()
    $script:searchCheckboxes = @()
    
    if ($Packages.Count -eq 0) {
        $noResults = New-Object System.Windows.Controls.StackPanel
        $noResults.Orientation = "Vertical"
        $noResults.HorizontalAlignment = "Center"
        $noResults.Margin = "20"
        
        $iconText = New-Object System.Windows.Controls.TextBlock
        $iconText.Text = "🔍"
        $iconText.FontSize = 48
        $iconText.HorizontalAlignment = "Center"
        $iconText.Foreground = "#9CA3AF"
        
        $messageText = New-Object System.Windows.Controls.TextBlock
        $messageText.Text = "Aucun package trouvé pour : $SearchTerm"
        $messageText.FontSize = 14
        $messageText.FontWeight = "SemiBold"
        $messageText.HorizontalAlignment = "Center"
        $messageText.Foreground = "#6B7280"
        $messageText.Margin = "0,10,0,0"
        
        $helpText = New-Object System.Windows.Controls.TextBlock
        $helpText.Text = "Essayez avec des termes différents ou plus génériques"
        $helpText.FontSize = 12
        $helpText.HorizontalAlignment = "Center"
        $helpText.Foreground = "#9CA3AF"
        $helpText.Margin = "0,5,0,0"
        
        $noResults.Children.Add($iconText)
        $noResults.Children.Add($messageText)
        $noResults.Children.Add($helpText)
        
        $searchResults.Children.Add($noResults)
        $resultCount.Text = "Aucun résultat pour '$SearchTerm'"
        return
    }
    
    Write-Log "$($Packages.Count) packages analysés et prêts pour sélection" -Type "Success"
    $resultCount.Text = "$($Packages.Count) packages disponibles"
    
    foreach ($package in $Packages) {
        $border = New-Object System.Windows.Controls.Border
        $border.Background = "#FAFAFA"
        $border.BorderBrush = "#E5E7EB"
        $border.BorderThickness = 1
        $border.CornerRadius = 8
        $border.Margin = "0,0,0,8"
        $border.Padding = "12"
        
        $border.Add_MouseEnter({
            $this.Background = "#F3F4F6"
            $this.BorderBrush = "#3B82F6"
        })
        
        $border.Add_MouseLeave({
            $this.Background = "#FAFAFA"
            $this.BorderBrush = "#E5E7EB"
        })
        
        $grid = New-Object System.Windows.Controls.Grid
        $col1 = New-Object System.Windows.Controls.ColumnDefinition
        $col1.Width = "Auto"
        $col2 = New-Object System.Windows.Controls.ColumnDefinition
        $col2.Width = "*"
        $grid.ColumnDefinitions.Add($col1)
        $grid.ColumnDefinitions.Add($col2)
        
        $checkbox = New-Object System.Windows.Controls.CheckBox
        $checkbox.VerticalAlignment = "Top"
        $checkbox.Margin = "0,2,12,0"
        $checkbox.Tag = @{
            Name = $package.Name
            Id = $package.Id
            Version = $package.Version
        }
        [System.Windows.Controls.Grid]::SetColumn($checkbox, 0)
        
        $infoPanel = New-Object System.Windows.Controls.StackPanel
        
        $nameText = New-Object System.Windows.Controls.TextBlock
        $nameText.Text = $package.Name
        $nameText.FontWeight = "SemiBold"
        $nameText.FontSize = 13
        $nameText.Foreground = "#1E3A8A"
        
        $idText = New-Object System.Windows.Controls.TextBlock
        $idText.Text = "ID: $($package.Id)"
        $idText.FontSize = 11
        $idText.Foreground = "#6B7280"
        $idText.Margin = "0,2,0,0"
        
        $versionText = New-Object System.Windows.Controls.TextBlock
        $versionText.Text = "Version: $($package.Version)"
        $versionText.FontSize = 11
        $versionText.Foreground = "#6B7280"
        $versionText.Margin = "0,1,0,0"
        
        $infoPanel.Children.Add($nameText)
        $infoPanel.Children.Add($idText)
        $infoPanel.Children.Add($versionText)
        [System.Windows.Controls.Grid]::SetColumn($infoPanel, 1)
        
        $grid.Children.Add($checkbox)
        $grid.Children.Add($infoPanel)
        $border.Child = $grid
        
        $searchResults.Children.Add($border)
        $script:searchCheckboxes += $checkbox
        
        $checkbox.Add_Checked({ Update-AddButton })
        $checkbox.Add_Unchecked({ Update-AddButton })
    }
    
    Update-AddButton
}

# Mise à jour du bouton d'ajout avec style Inforsud
function Update-AddButton {
    $selectedCount = ($script:searchCheckboxes | Where-Object { $_.IsChecked -eq $true }).Count
    $addSelectedBtn.IsEnabled = $selectedCount -gt 0
    if ($selectedCount -gt 0) {
        $addSelectedBtn.Content = "➕ Ajouter ($selectedCount)"
    } else {
        $addSelectedBtn.Content = "➕ Ajouter sélection"
    }
}

# Ajout des logiciels sélectionnés à la configuration
function Add-SelectedToConfig {
    $selectedPackages = $script:searchCheckboxes | Where-Object { $_.IsChecked -eq $true }
    $category = $categoryCombo.Text.Trim()
    
    if ([string]::IsNullOrWhiteSpace($category)) {
        Write-Log "Catégorie requise pour organiser la configuration" -Type "Warning"
        return
    }
    
    if ($selectedPackages.Count -eq 0) {
        Write-Log "Sélectionnez au moins un package à ajouter" -Type "Warning"
        return
    }
    
    if (-not $script:configData.ContainsKey($category)) {
        $script:configData[$category] = @()
    }
    
    $addedCount = 0
    foreach ($checkbox in $selectedPackages) {
        $package = $checkbox.Tag
        
        $exists = $script:configData[$category] | Where-Object { $_.Id -eq $package.Id }
        if (-not $exists) {
            $script:configData[$category] += @{
                Name = $package.Name
                Id = $package.Id
                Version = $package.Version
            }
            $addedCount++
        }
    }
    
    if ($addedCount -gt 0) {
        Write-Log "$addedCount packages ajoutés à la catégorie '$category'" -Type "Success"
        Update-ConfigTree
        
        $selectedPackages | ForEach-Object { $_.IsChecked = $false }
        Update-AddButton
    } else {
        Write-Log "Packages déjà présents dans la configuration" -Type "Warning"
    }
}

# Mise à jour de l'arbre de configuration avec style Inforsud
function Update-ConfigTree {
    $configTree.Items.Clear()
    $totalCount = 0
    
    foreach ($category in $script:configData.Keys | Sort-Object) {
        $categoryItem = New-Object System.Windows.Controls.TreeViewItem
        $categoryItem.Header = "📁 $category ($($script:configData[$category].Count) packages)"
        $categoryItem.FontWeight = "SemiBold"
        $categoryItem.Foreground = "#1E3A8A"
        $categoryItem.IsExpanded = $true
        $categoryItem.Tag = @{ Type = "Category"; Name = $category }
        
        foreach ($software in $script:configData[$category]) {
            $softwareItem = New-Object System.Windows.Controls.TreeViewItem
            $softwareItem.Header = "📦 $($software.Name) [$($software.Id)]"
            $softwareItem.FontSize = 11
            $softwareItem.Foreground = "#374151"
            $softwareItem.Tag = @{ 
                Type = "Software"; 
                Category = $category; 
                Software = $software 
            }
            $categoryItem.Items.Add($softwareItem)
            $totalCount++
        }
        
        $configTree.Items.Add($categoryItem)
    }
    
    $configCount.Text = "$totalCount packages configurés"
    $createXmlBtn.IsEnabled = $totalCount -gt 0
    $removeSelectedBtn.IsEnabled = $false
}

# Fonction pour supprimer un élément sélectionné
function Remove-SelectedItem {
    $selectedItem = $configTree.SelectedItem
    if (-not $selectedItem -or -not $selectedItem.Tag) {
        Write-Log "Sélectionnez un élément à supprimer" -Type "Warning"
        return
    }
    
    $tag = $selectedItem.Tag
    
    if ($tag.Type -eq "Software") {
        $category = $tag.Category
        $software = $tag.Software
        
        $script:configData[$category] = $script:configData[$category] | Where-Object { $_.Id -ne $software.Id }
        
        if ($script:configData[$category].Count -eq 0) {
            $script:configData.Remove($category)
            Write-Log "Package '$($software.Name)' supprimé - Catégorie '$category' vidée" -Type "Success"
        } else {
            Write-Log "Package '$($software.Name)' retiré de '$category'" -Type "Success"
        }
        
    } elseif ($tag.Type -eq "Category") {
        $category = $tag.Name
        $softwareCount = $script:configData[$category].Count
        
        $result = [System.Windows.MessageBox]::Show(
            "Confirmer la suppression de la catégorie '$category' et ses $softwareCount package(s) ?`n`nCette action est irréversible.",
            "INFORSUD Technologies - Confirmation",
            'YesNo',
            'Question'
        )
        
        if ($result -eq 'Yes') {
            $script:configData.Remove($category)
            Write-Log "Catégorie '$category' supprimée ($softwareCount packages)" -Type "Success"
        } else {
            return
        }
    }
    
    Update-ConfigTree
}

# Création du fichier XML avec dialogue de sauvegarde
function Create-XmlConfig {
    if ($script:configData.Count -eq 0) {
        Write-Log "Configuration vide - Ajoutez des packages avant génération" -Type "Warning"
        return
    }
    
    $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveDialog.Title = "INFORSUD Technologies - Enregistrer la configuration XML"
    $saveDialog.Filter = "Fichiers XML (*.xml)|*.xml|Tous les fichiers (*.*)|*.*"
    $saveDialog.DefaultExt = "xml"
    $saveDialog.AddExtension = $true
    $saveDialog.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
    $saveDialog.FileName = "Configuration_INFORSUD_$(Get-Date -Format 'yyyyMMdd_HHmmss').xml"
    
    $dialogResult = $saveDialog.ShowDialog()
    
    if ($dialogResult -eq [System.Windows.Forms.DialogResult]::Cancel) {
        Write-Log "Génération XML annulée par l'utilisateur" -Type "Warning"
        return
    }
    
    $outputPath = $saveDialog.FileName
    Write-Log "Génération de la configuration XML INFORSUD vers : $outputPath" -Type "Tech"
    
    try {
        $xmlDoc = New-Object System.Xml.XmlDocument
        $xmlDoc.AppendChild($xmlDoc.CreateXmlDeclaration("1.0", "UTF-8", $null))
        
        $headerComment = $xmlDoc.CreateComment(" Configuration générée par INFORSUD Technologies - WinGet Manager $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') ")
        $xmlDoc.AppendChild($headerComment)
        
        $rootNode = $xmlDoc.CreateElement("logiciels")
        $rootNode.SetAttribute("generateur", "INFORSUD Technologies")
        $rootNode.SetAttribute("version", "2.0")
        $rootNode.SetAttribute("date", (Get-Date -Format "yyyy-MM-dd"))
        $rootNode.SetAttribute("heure", (Get-Date -Format "HH:mm:ss"))
        $rootNode.SetAttribute("utilisateur", $env:USERNAME)
        $rootNode.SetAttribute("machine", $env:COMPUTERNAME)
        $xmlDoc.AppendChild($rootNode)
        
        foreach ($category in $script:configData.Keys | Sort-Object) {
            $categoryNode = $xmlDoc.CreateElement("categorie")
            $categoryNode.SetAttribute("nom", $category)
            $categoryNode.SetAttribute("count", $script:configData[$category].Count)
            
            foreach ($software in $script:configData[$category]) {
                $softwareNode = $xmlDoc.CreateElement("logiciel")
                $softwareNode.SetAttribute("nom", $software.Name)
                $softwareNode.SetAttribute("id", $software.Id)
                $softwareNode.SetAttribute("version", $software.Version)
                $categoryNode.AppendChild($softwareNode)
            }
            
            $rootNode.AppendChild($categoryNode)
        }
        
        $xmlWriterSettings = New-Object System.Xml.XmlWriterSettings
        $xmlWriterSettings.Indent = $true
        $xmlWriterSettings.IndentChars = "  "
        $xmlWriterSettings.NewLineChars = "`r`n"
        $xmlWriterSettings.Encoding = [System.Text.Encoding]::UTF8
        
        $xmlWriter = [System.Xml.XmlWriter]::Create($outputPath, $xmlWriterSettings)
        $xmlDoc.Save($xmlWriter)
        $xmlWriter.Close()
        
        $totalSoftware = ($script:configData.Values | Measure-Object -Property Count -Sum).Sum
        $fileInfo = Get-Item $outputPath
        $fileSizeKB = [Math]::Round($fileInfo.Length / 1024, 2)
        
        Write-Log "Configuration XML générée avec succès : $($fileInfo.Name)" -Type "Success"
        Write-Log "Emplacement : $($fileInfo.DirectoryName)" -Type "Tech"
        Write-Log "Structure : $($script:configData.Count) catégories | $totalSoftware packages | $fileSizeKB KB" -Type "Tech"
        
        $result = [System.Windows.MessageBox]::Show(
            "Configuration XML générée avec succès !`n`nFichier : $($fileInfo.Name)`nEmplacement : $($fileInfo.DirectoryName)`nContenu : $($script:configData.Count) catégories, $totalSoftware packages`nTaille : $fileSizeKB KB`nGénérateur : INFORSUD Technologies`n`nVoulez-vous ouvrir le fichier pour vérification ?",
            "INFORSUD Technologies - Configuration Créée",
            'YesNo',
            'Information'
        )
        
        if ($result -eq 'Yes') {
            Start-Process "notepad.exe" -ArgumentList $outputPath
        }
        
        $openFolderResult = [System.Windows.MessageBox]::Show(
            "Voulez-vous ouvrir le dossier contenant le fichier généré ?",
            "INFORSUD Technologies - Ouvrir le dossier",
            'YesNo',
            'Question'
        )
        
        if ($openFolderResult -eq 'Yes') {
            Start-Process "explorer.exe" -ArgumentList "/select,`"$outputPath`""
        }
        
    } catch {
        Write-Log "Erreur technique lors de la génération XML : $_" -Type "Error"
        [System.Windows.MessageBox]::Show(
            "Erreur lors de la génération du fichier XML :`n`n$_`n`nVérifiez les permissions d'écriture sur le dossier de destination.",
            "INFORSUD Technologies - Erreur",
            'OK',
            'Error'
        )
    }
}

# Gestionnaires d'événements
$searchBtn.Add_Click({ Search-WinGetPackages -SearchTerm $searchBox.Text })

$searchBox.Add_KeyDown({
    if ($_.Key -eq "Return") {
        Search-WinGetPackages -SearchTerm $searchBox.Text
    }
})

$newCategoryBtn.Add_Click({
    $newCategory = [Microsoft.VisualBasic.Interaction]::InputBox("Nom de la nouvelle catégorie :", "INFORSUD Technologies - Nouvelle Catégorie", "")
    if (-not [string]::IsNullOrWhiteSpace($newCategory)) {
        if ($categoryCombo.Items -notcontains $newCategory) {
            $categoryCombo.Items.Add($newCategory)
            $categoryCombo.SelectedItem = $newCategory
            Write-Log "Catégorie '$newCategory' créée et activée" -Type "Success"
        } else {
            Write-Log "Catégorie '$newCategory' déjà existante" -Type "Warning"
        }
    }
})

$addSelectedBtn.Add_Click({ Add-SelectedToConfig })

$clearSearchBtn.Add_Click({
    $searchResults.Children.Clear()
    $script:searchCheckboxes = @()
    $resultCount.Text = "Lancez une recherche pour voir les résultats"
    $addSelectedBtn.IsEnabled = $false
    Write-Log "Résultats de recherche nettoyés" -Type "Info"
})

$selectAllSearchBtn.Add_Click({
    $script:searchCheckboxes | ForEach-Object { $_.IsChecked = $true }
    Write-Log "Tous les packages sélectionnés" -Type "Info"
})

$clearAllSearchBtn.Add_Click({
    $script:searchCheckboxes | ForEach-Object { $_.IsChecked = $false }
    Write-Log "Sélection annulée" -Type "Info"
})

$clearConfigBtn.Add_Click({
    $result = [System.Windows.MessageBox]::Show(
        "Confirmer la suppression complète de la configuration ?`n`nToutes les catégories et packages seront perdus.",
        "INFORSUD Technologies - Confirmation", 
        'YesNo', 
        'Question'
    )
    if ($result -eq 'Yes') {
        $script:configData = @{}
        Update-ConfigTree
        Write-Log "Configuration entièrement réinitialisée" -Type "Warning"
    }
})

$removeSelectedBtn.Add_Click({ Remove-SelectedItem })

$configTree.Add_SelectedItemChanged({ 
    $selectedItem = $configTree.SelectedItem
    $removeSelectedBtn.IsEnabled = ($selectedItem -ne $null -and $selectedItem.Tag -ne $null)
    
    if ($selectedItem -and $selectedItem.Tag) {
        $tag = $selectedItem.Tag
        if ($tag.Type -eq "Software") {
            $removeSelectedBtn.Content = "➖ Retirer package"
        } elseif ($tag.Type -eq "Category") {
            $removeSelectedBtn.Content = "➖ Supprimer catégorie"
        }
    } else {
        $removeSelectedBtn.Content = "➖ Retirer"
    }
})

$removeMenuItem.Add_Click({ Remove-SelectedItem })

$removeCategoryMenuItem.Add_Click({ 
    $selectedItem = $configTree.SelectedItem
    if ($selectedItem -and $selectedItem.Tag -and $selectedItem.Tag.Type -eq "Category") {
        Remove-SelectedItem
    } elseif ($selectedItem -and $selectedItem.Tag -and $selectedItem.Tag.Type -eq "Software") {
        $category = $selectedItem.Tag.Category
        $categoryItems = $configTree.Items | Where-Object { $_.Tag -and $_.Tag.Name -eq $category }
        if ($categoryItems) {
            $configTree.SelectedItem = $categoryItems[0]
            Remove-SelectedItem
        }
    }
})

$createXmlBtn.Add_Click({ Create-XmlConfig })

$clearLogBtn.Add_Click({
    $logBox.Clear()
    $script:logEntries = @()
    Write-Log "Journal d'activité réinitialisé" -Type "Info"
})

$window.Add_Closing({
    if ($script:logEntries.Count -gt 0) {
        Write-Log "Session terminée - INFORSUD Technologies" -Type "Info"
    }
})

# Initialisation avec message Inforsud
Initialize-Categories
Write-Log "INFORSUD Technologies - WinGet Manager initialisé" -Type "Tech"
Write-Log "Solution prête pour la gestion de configurations logicielles" -Type "Success"

# Affichage de la fenêtre
$window.ShowDialog()