#!/bin/bash

echo "🚀 Iniciando N8N Workflows Search Engine no Docker..."
echo "=================================================="

# Build and start the container
docker compose up -d --build

# Wait for the service to be ready
echo "⏳ Aguardando o serviço ficar pronto..."
sleep 10

# Check if the service is running
if docker compose ps | grep -q "Up"; then
    echo "✅ Serviço iniciado com sucesso!"
    echo "🌐 Acesse: http://localhost:8000"
    echo "📊 API Docs: http://localhost:8000/docs"
    echo "🔍 API Search: http://localhost:8000/api/workflows"
    echo ""
    echo "Para parar o serviço: docker compose down"
    echo "Para ver logs: docker compose logs -f"
    
    # Open browser based on OS
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        open http://localhost:8000
    elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OSTYPE" == "win32" ]]; then
        # Windows
        start http://localhost:8000
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux
        xdg-open http://localhost:8000 2>/dev/null || echo "Abra manualmente: http://localhost:8000"
    else
        echo "Abra manualmente no navegador: http://localhost:8000"
    fi
else
    echo "❌ Erro ao iniciar o serviço. Verifique os logs:"
    docker compose logs
fi