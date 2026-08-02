# Housi dbt com Docker

Este projeto sobe dois containers:

- `housi_postgres`: PostgreSQL 17 com o banco `housi_treino` restaurado pelo backup SQL.
- `housi_dbt`: executa `dbt run`, gera a documentação e mantém o site do dbt aberto na porta 8080.

## Iniciar

Na pasta do projeto:

```bash
docker compose up --build
```

Para executar em segundo plano:

```bash
docker compose up -d --build
```

A documentação do dbt ficará disponível em:

```text
http://localhost:8080
```

## Conferir os containers

```bash
docker compose ps
```

O PostgreSQL deve aparecer como `healthy`, e o dbt como `running` depois que a documentação iniciar.

## Ver os logs

```bash
docker compose logs -f
```

Somente os logs do dbt:

```bash
docker compose logs -f dbt
```

## Rodar um comando dbt manualmente

```bash
docker compose exec dbt dbt run
```

Exemplo para um único modelo:

```bash
docker compose exec dbt dbt run --select reservas_tratados
```

## Conectar pelo DBeaver

Use:

- Host: `localhost`
- Porta: `5433`
- Banco: `housi_treino`
- Usuário: `postgres`
- Senha: `root`

Dentro da rede Docker, o dbt usa `postgres:5432`, conforme definido em `profiles.yml`.

## Parar

```bash
docker compose down
```

Isso para os containers, mas conserva os dados no volume.

## Recriar o banco desde o backup

A restauração automática só acontece quando o volume é criado pela primeira vez. Para apagar o volume e restaurar novamente:

```bash
docker compose down -v
docker compose up -d --build
```

Atenção: `down -v` apaga os dados atuais do PostgreSQL desse projeto.
