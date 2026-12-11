# StreamVerse - dados de exemplo (Dia 3)

## O que foi feito

- `DadosDeExemplo.java` adicionado em `src/main/java/com/Stream/Stream/`
  (mesma pasta da `StreamApplication`, com o pacote ajustado para `com.Stream.Stream`).
- 18 conteudos e 32 videos de exemplo cadastrados no Supabase.
- Imagens copiadas para `src/main/resources/static/imagens/`.
- `database/seed-exemplo.sql` gerado a partir do `DadosDeExemplo.java`.
- Backup dos dados anteriores em `database/backup-antes-dados-exemplo.sql`.

## Como a classe funciona

`DadosDeExemplo` e um `CommandLineRunner`: roda sozinha quando a API sobe e
so cadastra se a tabela `conteudo` estiver vazia.

Como o banco atual ja foi populado pelo SQL, ela vai encontrar 18 conteudos
e nao vai duplicar nada. Se voce limpar as tabelas e subir a API de novo,
ela cadastra tudo novamente.

## Imagens

As 16 imagens estao em:

```
src/main/resources/static/imagens/
```

Assim a API tambem consegue servir em:

```
http://localhost:8080/imagens/road-film.jpg
```

Se o seu front for um projeto separado (com `index.html`), copie a pasta
`imagens` para dentro dele, do lado do `index.html`:

```
streamverse-front/index.html
streamverse-front/imagens/road-film.jpg
```

## Banco de dados

O schema e a conexao estao documentados no `database/README.md`.

Resumo:

- `.env` com a connection string do Supabase
- `database/supabase.sql` - schema idempotente (ja executado)
- `database/seed-exemplo.sql` - 18 conteudos + 32 videos (ja executado)

## Endpoints

```
GET    /conteudos
GET    /conteudos/{id}
POST   /conteudos
PUT    /conteudos/{id}
DELETE /conteudos/{id}

GET    /videos?conteudoId=1
GET    /videos/{id}
POST   /videos?conteudoId=1
PUT    /videos/{id}
PUT    /videos/{id}/progresso
DELETE /videos/{id}
```
