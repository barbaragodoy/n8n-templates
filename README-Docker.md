# 🐳 N8N Workflows - Docker Setup

Este guia mostra como executar o N8N Workflows Search Engine usando Docker.

## 📋 Pré-requisitos

- Docker Desktop instalado e rodando
- Docker Compose (incluído no Docker Desktop)

## 🚀 Execução Rápida

### Windows (PowerShell)
```powershell
# Navegue para o diretório do projeto
cd n8n-workflows

# Execute o script PowerShell
.\run-docker.ps1
```

### Linux/macOS (Bash)
```bash
# Navegue para o diretório do projeto
cd n8n-workflows

# Torne o script executável
chmod +x run-as-docker-container.sh

# Execute o script
./run-as-docker-container.sh
```

### Comandos Docker Manuais

```bash
# Build e start
docker compose up -d --build

# Ver logs
docker compose logs -f

# Parar o serviço
docker compose down

# Reiniciar
docker compose restart
```

## 🌐 Acesso

Após iniciar o container, acesse:

- **Interface Principal**: http://localhost:8000
- **Documentação da API**: http://localhost:8000/docs
- **API de Busca**: http://localhost:8000/api/workflows

## 📁 Volumes Persistentes

O Docker Compose está configurado para persistir:

- `./database` → `/app/database` (banco de dados SQLite)
- `./workflows` → `/app/workflows` (arquivos de workflow)
- `./static` → `/app/static` (arquivos estáticos)

## 🔧 Configurações

### Porta
Por padrão, o serviço roda na porta 8000. Para alterar:

```yaml
# docker-compose.yml
ports:
  - "3000:8000"  # Muda para porta 3000
```

### Variáveis de Ambiente
```yaml
# docker-compose.yml
environment:
  - WORKFLOW_DB_PATH=/app/database/workflows.db
  - PYTHONUNBUFFERED=1
```

## 🐛 Troubleshooting

### Container não inicia
```bash
# Ver logs detalhados
docker compose logs

# Rebuild completo
docker compose down
docker compose build --no-cache
docker compose up -d
```

### Porta já em uso
```bash
# Verificar o que está usando a porta
netstat -ano | findstr :8000

# Parar outros serviços ou mudar a porta no docker-compose.yml
```

### Problemas de permissão (Linux/macOS)
```bash
# Ajustar permissões dos volumes
sudo chown -R $USER:$USER ./database ./workflows ./static
```

## 📊 Monitoramento

### Health Check
O container inclui um health check que verifica se o serviço está respondendo:

```bash
# Ver status do health check
docker compose ps
```

### Logs em Tempo Real
```bash
# Seguir logs
docker compose logs -f

# Logs de um serviço específico
docker compose logs -f n8n-workflows
```

## 🔄 Atualizações

Para atualizar o código:

```bash
# Parar o serviço
docker compose down

# Rebuild com código atualizado
docker compose up -d --build
```

## 🗑️ Limpeza

Para remover tudo:

```bash
# Parar e remover containers
docker compose down

# Remover volumes (CUIDADO: apaga dados!)
docker compose down -v

# Remover imagens
docker rmi n8n-workflows:latest
```
