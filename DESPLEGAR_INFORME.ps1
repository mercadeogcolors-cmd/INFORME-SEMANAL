# Script de Despliegue Automático para Informe Semanal Grupo Colors
Set-Location "f:\INDICADORES SEMESTRE\informe_semanal_extracted"

Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "   DESPLIEGUE EN FIREBASE HOSTING - INFORME SEMANAL     " -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Login check
Write-Host "[1/3] Verificando sesión en Firebase..." -ForegroundColor Yellow
$check = firebase projects:list 2>&1
if ($check -match "Failed to authenticate") {
    Write-Host "No se ha detectado una sesión activa." -ForegroundColor Red
    Write-Host "Iniciando sesión en el navegador..." -ForegroundColor Yellow
    firebase login
} else {
    Write-Host "¡Sesión autenticada correctamente!" -ForegroundColor Green
}

# Step 2: List projects
Write-Host ""
Write-Host "[2/3] Proyectos disponibles en tu cuenta Firebase:" -ForegroundColor Yellow
firebase projects:list

Write-Host ""
$projectId = Read-Host "Ingresa el ID del proyecto Firebase donde deseas publicar (o presiona Enter si ya configuraste .firebaserc)"

if ($projectId -ne "") {
    firebase use --add $projectId
}

# Step 3: Deploy
Write-Host ""
Write-Host "[3/3] Publicando informe semanal en la web..." -ForegroundColor Yellow
firebase deploy --only hosting

Write-Host ""
Write-Host "========================================================" -ForegroundColor Green
Write-Host " ¡DESPLIEGUE COMPLETADO EXITOSAMENTE!                   " -ForegroundColor Green
Write-Host " Tu informe ya es accesible desde cualquier navegador.   " -ForegroundColor Green
Write-Host "========================================================" -ForegroundColor Green
Write-Host ""
Read-Host "Presiona Enter para cerrar esta ventana"
