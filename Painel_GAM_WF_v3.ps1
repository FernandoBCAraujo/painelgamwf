Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Suporte a acentos (UTF-8)
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# --- Janela Principal ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "Painel Administrativo GAM - SEE-PE v3.0"
$form.Size = New-Object System.Drawing.Size(600,520)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"

$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Size = New-Object System.Drawing.Size(580, 390) # Ajustado para sobrar espaço embaixo
$tabControl.Location = New-Object System.Drawing.Point(5, 5)
$form.Controls.Add($tabControl)


# --- Barra de Progresso ---
$progressBar = New-Object System.Windows.Forms.ProgressBar
$progressBar.Location = "20, 415"
$progressBar.Size = "545, 20"
$progressBar.Style = "Continuous"
$form.Controls.Add($progressBar)

# --- Bot�o Parar A��o ---
$global:pararProcesso = $false
$btnStop = New-Object System.Windows.Forms.Button
$btnStop.Text = "PARAR AÇÃO"
$btnStop.Location = "20, 445"
$btnStop.Size = "545, 30"
$btnStop.BackColor = "Tomato"
$btnStop.Font = New-Object System.Drawing.Font("Arial", 9, [System.Drawing.FontStyle]::Bold)
$btnStop.Add_Click({ 
    $global:pararProcesso = $true 
    [System.Windows.Forms.MessageBox]::Show("Interrupção solicitada. Aguardando fim do ciclo atual...")
})
$form.Controls.Add($btnStop)

# --- ABA 1: REDEFINIR SENHA ---
$tabSenha = New-Object System.Windows.Forms.TabPage
$tabSenha.Text = "Redefinir Senha"
$tabControl.TabPages.Add($tabSenha)

$lblS1 = New-Object System.Windows.Forms.Label
$lblS1.Text = "Redefinir senha para:"; $lblS1.Location = "20,20"; $lblS1.AutoSize = $true
$tabSenha.Controls.Add($lblS1)

# Busca a senha do config.ini ou usa vazio se não encontrar
# Busca a senha do config.ini de forma segura
$configPath = Join-Path $PSScriptRoot "config.ini"
$defaultPass = ""

if (Test-Path $configPath) {
    # Filtra apenas linhas que possuem '=' para não dar erro no ConvertFrom-StringData
    $content = Get-Content $configPath | Where-Object { $_ -match '=' }
    if ($content) {
        $ini = $content | ConvertFrom-StringData
        $defaultPass = $ini["DefaultPassword"]
    }
}

# Agora o campo de texto usa a variável
$txtSenhaValor = New-Object System.Windows.Forms.TextBox
$txtSenhaValor.Text = $defaultPass # <-- Senha lida do arquivo externo
$txtSenhaValor.Location = "20,40"
$txtSenhaValor.Width = 540
$tabSenha.Controls.Add($txtSenhaValor)

$lblS2 = New-Object System.Windows.Forms.Label
$lblS2.Text = "Caminho do CSV (Arraste aqui):"; $lblS2.Location = "20,80"; $lblS2.AutoSize = $true
$tabSenha.Controls.Add($lblS2)

$txtPathSenha = New-Object System.Windows.Forms.TextBox
$txtPathSenha.Location = "20,100"; $txtPathSenha.Width = 430; $txtPathSenha.ReadOnly = $true; $txtPathSenha.AllowDrop = $true
$tabSenha.Controls.Add($txtPathSenha)

$btnSelSenha = New-Object System.Windows.Forms.Button
$btnSelSenha.Text = "Buscar..."; $btnSelSenha.Location = "460,98"; $btnSelSenha.Width = 100
$tabSenha.Controls.Add($btnSelSenha)

$btnRunSenha = New-Object System.Windows.Forms.Button
$btnRunSenha.Text = "EXECUTAR REDEFINIÇÃO DE SENHA"; $btnRunSenha.Location = "20,280"; $btnRunSenha.Size = "540,50"; $btnRunSenha.BackColor = "LightGreen"; $btnRunSenha.Font = New-Object System.Drawing.Font("Arial", 10, [System.Drawing.FontStyle]::Bold)
$tabSenha.Controls.Add($btnRunSenha)

# --- ABA 2: ATUALIZAR OU ---
$tabUO = New-Object System.Windows.Forms.TabPage
$tabUO.Text = "Atualizar OU"
$tabControl.TabPages.Add($tabUO)

$lblU1 = New-Object System.Windows.Forms.Label
$lblU1.Text = "Caminho da OU (Ex: /Alunos/Escola):"; $lblU1.Location = "20,20"; $lblU1.AutoSize = $true
$tabUO.Controls.Add($lblU1)

$txtUOValor = New-Object System.Windows.Forms.TextBox
$txtUOValor.Text = "/Aluno/"; $txtUOValor.Location = "20,40"; $txtUOValor.Width = 540
$tabUO.Controls.Add($txtUOValor)

$lblU2 = New-Object System.Windows.Forms.Label
$lblU2.Text = "Caminho do CSV (Arraste aqui):"; $lblU2.Location = "20,80"; $lblU2.AutoSize = $true
$tabUO.Controls.Add($lblU2)

$txtPathUO = New-Object System.Windows.Forms.TextBox
$txtPathUO.Location = "20,100"; $txtPathUO.Width = 430; $txtPathUO.ReadOnly = $true; $txtPathUO.AllowDrop = $true
$tabUO.Controls.Add($txtPathUO)

$btnSelUO = New-Object System.Windows.Forms.Button
$btnSelUO.Text = "Buscar..."; $btnSelUO.Location = "460,98"; $btnSelUO.Width = 100
$tabUO.Controls.Add($btnSelUO)

$btnRunUO = New-Object System.Windows.Forms.Button
$btnRunUO.Text = "EXECUTAR MUDANÇA DE OU"; $btnRunUO.Location = "20,280"; $btnRunUO.Size = "540,50"; $btnRunUO.BackColor = "DeepSkyBlue"; $btnRunUO.Font = New-Object System.Drawing.Font("Arial", 10, [System.Drawing.FontStyle]::Bold)
$tabUO.Controls.Add($btnRunUO)

# --- ABA 3: DESARQUIVAR ---
$tabDes = New-Object System.Windows.Forms.TabPage
$tabDes.Text = "Desarquivar"
$tabControl.TabPages.Add($tabDes)

$lblD1 = New-Object System.Windows.Forms.Label
$lblD1.Text = "Caminho do CSV (Arraste aqui):"; $lblD1.Location = "20,20"; $lblD1.AutoSize = $true
$tabDes.Controls.Add($lblD1)

$txtPathDes = New-Object System.Windows.Forms.TextBox
$txtPathDes.Location = "20,40"; $txtPathDes.Width = 430; $txtPathDes.ReadOnly = $true; $txtPathDes.AllowDrop = $true
$tabDes.Controls.Add($txtPathDes)

$btnSelDes = New-Object System.Windows.Forms.Button
$btnSelDes.Text = "Buscar..."; $btnSelDes.Location = "460,38"; $btnSelDes.Width = 100
$tabDes.Controls.Add($btnSelDes)

$btnRunDes = New-Object System.Windows.Forms.Button
$btnRunDes.Text = "EXECUTAR DESARQUIVAMENTO"; $btnRunDes.Location = "20,280"; $btnRunDes.Size = "540,50"; $btnRunDes.BackColor = "MediumSeaGreen"; $btnRunDes.Font = New-Object System.Drawing.Font("Arial", 10, [System.Drawing.FontStyle]::Bold)
$tabDes.Controls.Add($btnRunDes)

# --- ABA 4: VERIFICAR EXISTÊNCIA ---
$tabCheck = New-Object System.Windows.Forms.TabPage
$tabCheck.Text = "Verificar Existência"
$tabControl.TabPages.Add($tabCheck)

$lblC1 = New-Object System.Windows.Forms.Label
$lblC1.Text = "Caminho do CSV (Arraste aqui):"; $lblC1.Location = "20,20"; $lblC1.AutoSize = $true
$tabCheck.Controls.Add($lblC1)

$txtPathCheck = New-Object System.Windows.Forms.TextBox
$txtPathCheck.Location = "20,40"; $txtPathCheck.Width = 430; $txtPathCheck.ReadOnly = $true; $txtPathCheck.AllowDrop = $true
$tabCheck.Controls.Add($txtPathCheck)

$btnSelCheck = New-Object System.Windows.Forms.Button
$btnSelCheck.Text = "Buscar..."; $btnSelCheck.Location = "460,38"; $btnSelCheck.Width = 100
$tabCheck.Controls.Add($btnSelCheck)

$btnRunCheck = New-Object System.Windows.Forms.Button
$btnRunCheck.Text = "INICIAR VERIFICAÇÃO DE E-MAILS"; $btnRunCheck.Location = "20,280"; $btnRunCheck.Size = "540,50"; $btnRunCheck.BackColor = "Gold"; $btnRunCheck.Font = New-Object System.Drawing.Font("Arial", 10, [System.Drawing.FontStyle]::Bold)
$tabCheck.Controls.Add($btnRunCheck)

# --- LÓGICA DE DRAG & DROP (Geral) ---
$dragHandler = { if ($_.Data.GetDataPresent([Windows.Forms.DataFormats]::FileDrop)) { $_.Effect = "Copy" } }
$dropHandler = { param($target) $target.Text = ($_.Data.GetData([Windows.Forms.DataFormats]::FileDrop))[0] }

$txtPathSenha.Add_DragEnter($dragHandler); $txtPathSenha.Add_DragDrop({ $dropHandler.Invoke($txtPathSenha) })
$txtPathUO.Add_DragEnter($dragHandler); $txtPathUO.Add_DragDrop({ $dropHandler.Invoke($txtPathUO) })
$txtPathDes.Add_DragEnter($dragHandler); $txtPathDes.Add_DragDrop({ $dropHandler.Invoke($txtPathDes) })
$txtPathCheck.Add_DragEnter($dragHandler); $txtPathCheck.Add_DragDrop({ $dropHandler.Invoke($txtPathCheck) })

# --- LÓGICA DE SELEÇÃO DE ARQUIVO (Geral) ---
$btnSelSenha.Add_Click({ $d = New-Object System.Windows.Forms.OpenFileDialog; $d.Filter = "CSV|*.csv"; if($d.ShowDialog() -eq "OK") { $txtPathSenha.Text = $d.FileName } })
$btnSelUO.Add_Click({ $d = New-Object System.Windows.Forms.OpenFileDialog; $d.Filter = "CSV|*.csv"; if($d.ShowDialog() -eq "OK") { $txtPathUO.Text = $d.FileName } })
$btnSelDes.Add_Click({ $d = New-Object System.Windows.Forms.OpenFileDialog; $d.Filter = "CSV|*.csv"; if($d.ShowDialog() -eq "OK") { $txtPathDes.Text = $d.FileName } })
$btnSelCheck.Add_Click({ $d = New-Object System.Windows.Forms.OpenFileDialog; $d.Filter = "CSV|*.csv"; if($d.ShowDialog() -eq "OK") { $txtPathCheck.Text = $d.FileName } })


# --- FUNÇÃO DE PROCESSAMENTO CENTRAL ---
function Processar-Tarefa($tipo) {
    # Coleta de dados baseada no tipo
    $csv = ""; $extra = ""
    switch($tipo) {
        "SENHA" { $csv = $txtPathSenha.Text; $extra = $txtSenhaValor.Text }
        "UO"    { $csv = $txtPathUO.Text; $extra = $txtUOValor.Text.Trim() }
        "DES"   { $csv = $txtPathDes.Text }
        "CHECK" { $csv = $txtPathCheck.Text }
    }

    if ([string]::IsNullOrWhiteSpace($csv)) { [System.Windows.Forms.MessageBox]::Show("Selecione um CSV."); return }
    
    $lista = Import-Csv $csv -Encoding UTF8
    $totalCsv = ($lista | Measure-Object).Count
    $sucesso = 0; $erroCount = 0
    $dataInicio = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
    $logPath = Join-Path $PSScriptRoot "Log_$($tipo)_$(Get-Date -Format 'yyyyMMdd_HHmm').txt"

    "--- INÍCIO DO PROCESSAMENTO: $dataInicio ---" | Out-File $logPath -Encoding UTF8
    # Resetar barra de progresso
    $progressBar.Value = 0
    $progressBar.Maximum = $totalCsv
    $index = 0

    $global:pararProcesso = $false # Reseta o estado ao iniciar

    foreach ($linha in $lista) {
        
        if ($global:pararProcesso) {
            "--- PROCESSO INTERROMPIDO PELO USUARIO ---" | Out-File $logPath -Append -Encoding UTF8
            break 
        }

        $email = $linha.email
        $dataLog = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
        $res = ""; $msgS = ""; $msgF = ""

        switch ($tipo) {
            "SENHA" { 
                $res = & gam update user $email password $extra changepassword on 2>&1
                $msgS = "A senha do e-mail $email foi redefinida com sucesso."; $msgF = "A senha do e-mail $email não foi redefinida."
            }
            "UO" { 
                $res = & gam update user $email org "$extra" 2>&1
                $msgS = "O usuário $email foi movido para $extra."; $msgF = "O usuário $email não foi movido."
            }
            "DES" { 
                $res = & gam update user $email archived off 2>&1
                $msgS = "A conta $email foi desarquivada com sucesso."; $msgF = "A conta $email não foi desarquivada."
            }
            "CHECK" { 
                $res = & gam info user $email 2>&1
                $msgS = "O e-mail $email existe no sistema."; $msgF = "O e-mail $email não foi encontrado."
            }
        }

        if ($LASTEXITCODE -eq 0) {
            $sucesso++
            "$dataLog [SUCESSO] $msgS" | Out-File $logPath -Append -Encoding UTF8
        } else {
            $erroCount++
            $det = ($res | Out-String).Trim()
            "$dataLog [FALHA] $msgF ERRO: $det" | Out-File $logPath -Append -Encoding UTF8
        }
	# Atualizar progresso
        $index++
        $progressBar.Value = $index
        [System.Windows.Forms.Application]::DoEvents() # Força a interface a atualizar visualmente
    }

    $msgFinal = "Processo Finalizado!`n`nTotal no CSV: $totalCsv`nSucessos: $sucesso`nFalhas: $erroCount`n`nLog gerado na pasta do script."
    [System.Windows.Forms.MessageBox]::Show($msgFinal, "Concluído")
}

# --- Eventos dos Botões ---
$btnRunSenha.Add_Click({ Processar-Tarefa "SENHA" })
$btnRunUO.Add_Click({ Processar-Tarefa "UO" })
$btnRunDes.Add_Click({ Processar-Tarefa "DES" })
$btnRunCheck.Add_Click({ Processar-Tarefa "CHECK" })

$form.ShowDialog()