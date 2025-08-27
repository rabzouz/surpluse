# surpluse.ps1 - Outil de test de charge réseau

param (
    [string]$target = "127.0.0.1",  # IP cible (test local uniquement)
    [int]$port = 80,
    [string]$method = "http",      # Méthodes : syn, http
    [int]$threads = 10,            # Nombre de threads
    [int]$duration = 60            # Durée en secondes
)

function Send-HttpFlood {
    for ($i = 0; $i -lt $threads; $i++) {
        Start-Job -ScriptBlock {
            $endTime = (Get-Date).AddSeconds($using:duration)
            while ((Get-Date) -lt $endTime) {
                try {
                    Invoke-WebRequest -Uri "http://$($using:target):$($using:port)" -Method Get -TimeoutSec 1 | Out-Null
                } catch {}
            }
        }
    }
    Get-Job | Wait-Job
}

function Send-SynFlood {
    # Implémentation basique de SYN flood (nécessite droits admin et modules réseau)
    # Note : PowerShell n'a pas de support natif pour raw sockets ; utilisez cela comme base et étendez avec .NET si needed.
    Write-Host "SYN flood simulation (implémentation placeholder)."
    # Ajoutez du code .NET pour sockets ici si vous étendez.
}

Write-Host "Lancement de surpluse sur ${target}:${port} avec méthode $method pour $duration secondes."

if ($method -eq "http") {
    Send-HttpFlood
} elseif ($method -eq "syn") {
    Send-SynFlood
} else {
    Write-Host "Méthode non supportée."
}

Write-Host "Test terminé."
