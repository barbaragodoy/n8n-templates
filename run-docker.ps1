# PowerShell script para executar o N8N Workflows no Docker
# Execute com: .\run-docker.ps1

Write-Host "🚀 Iniciando N8N Workflows Search Engine no Docker..." -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green

# Build and start the container
Write-Host "📦 Construindo e iniciando o container..." -ForegroundColor Yellow
docker compose up -d --build

# Wait for the service to be ready
Write-Host "⏳ Aguardando o serviço ficar pronto..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Check if the service is running
$containerStatus = docker compose ps --format "table {{.Name}}\t{{.Status}}" | Select-String "Up"

if ($containerStatus) {
    Write-Host "✅ Serviço iniciado com sucesso!" -ForegroundColor Green
    Write-Host "🌐 Acesse: http://localhost:8000" -ForegroundColor Cyan
    Write-Host "📊 API Docs: http://localhost:8000/docs" -ForegroundColor Cyan
    Write-Host "🔍 API Search: http://localhost:8000/api/workflows" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Para parar o serviço: docker compose down" -ForegroundColor Yellow
    Write-Host "Para ver logs: docker compose logs -f" -ForegroundColor Yellow
    
    # Open browser
    try {
        Start-Process "http://localhost:8000"
        Write-Host "🌐 Navegador aberto automaticamente!" -ForegroundColor Green
    } catch {
        Write-Host "⚠️  Não foi possível abrir o navegador automaticamente." -ForegroundColor Yellow
        Write-Host "   Abra manualmente: http://localhost:8000" -ForegroundColor Cyan
    }
} else {
    Write-Host "❌ Erro ao iniciar o serviço. Verificando logs..." -ForegroundColor Red
    docker compose logs
}

Write-Host ""
Write-Host "Comandos úteis:" -ForegroundColor Magenta
Write-Host "  docker compose down          - Parar o serviço" -ForegroundColor White
Write-Host "  docker compose logs -f       - Ver logs em tempo real" -ForegroundColor White
Write-Host "  docker compose restart       - Reiniciar o serviço" -ForegroundColor White
Write-Host "  docker compose ps            - Ver status dos containers" -ForegroundColor White
