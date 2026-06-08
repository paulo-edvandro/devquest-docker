# DevQuest Docker

Repositorio responsavel por subir o DevQuest completo com Docker: PostgreSQL, backend e frontend.

## Requisitos

- Docker Desktop instalado e aberto.
- Repositorios `devquest-docker`, `devquest-back` e `devquest-front` clonados localmente.

## Estrutura recomendada

Mantenha os tres repositorios como pastas irmas:

```text
DevQuest/
├── devquest-docker/
├── devquest-back/
└── devquest-front/
```

Clone os repositorios:

```bash
git clone https://github.com/paulo-edvandro/devquest-docker.git devquest-docker
git clone https://github.com/paulo-edvandro/devquest-system-backend.git devquest-back
git clone https://github.com/Evertonalencard/TrabalhoWebDevQuest-.git devquest-front
```

## Setup

Entre no repositorio Docker:

```bash
cd devquest-docker
```

Crie o arquivo local de ambiente:

```bash
cp .env.docker.example .env.docker
```

No Windows PowerShell:

```powershell
Copy-Item .env.docker.example .env.docker
```

Se as pastas do backend ou frontend tiverem outros nomes, ajuste no `.env.docker`:

```env
BACKEND_PATH=../devquest-back
FRONTEND_PATH=../devquest-front
```

## Iniciar

Suba todos os servicos:

```bash
docker compose --env-file .env.docker up --build -d
```

Acesse:

```text
Frontend: http://localhost:5173
Backend health: http://localhost:3001/health
Swagger: http://localhost:3001/api-docs
API modules: http://localhost:3001/api/modules
```

Usuario de teste criado pelo seed:

```text
Email: test@devquest.com
Senha: 123456
```

## Verificar

Veja o estado dos containers:

```bash
docker compose --env-file .env.docker ps
```

Veja os logs:

```bash
docker compose --env-file .env.docker logs -f
```

## Parar

Parar sem apagar o banco:

```bash
docker compose --env-file .env.docker down
```

Parar e apagar o volume do banco:

```bash
docker compose --env-file .env.docker down -v
```

## Portas

Se alguma porta estiver ocupada, altere no `.env.docker`:

```env
DB_PORT=5433
BACKEND_PORT=3001
FRONTEND_PORT=5173
```

Exemplo: se `3001` estiver ocupada, use:

```env
BACKEND_PORT=3002
```

Nesse caso, o backend ficara acessivel em:

```text
http://localhost:3002/health
```

## Como funciona

- O `docker-compose.yml` fica neste repositorio.
- Os Dockerfiles tambem ficam neste repositorio, dentro de `docker/`.
- O backend e o frontend continuam em repositorios separados.
- O Compose usa `BACKEND_PATH` e `FRONTEND_PATH` para localizar os codigos dos apps.
- O frontend roda com Nginx e chama a API por `/api`.
- O backend executa `prisma db push`, roda o seed e inicia `node dist/server.js`.

