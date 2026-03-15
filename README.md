# Curso HTTP Request (com Postman)

Repositório de apoio para um curso prático de HTTP Requests usando Postman, focado em quem trabalha com integrações. Aqui você vai clonar o projeto, instalar o PHP (sem XAMPP) e subir um servidor local para testar os endpoints no Postman.

## Cronograma (resumido e eficiente)

### Aula 1 — Fundamentos e arquitetura
- Arquitetura cliente-servidor: papéis, responsabilidades e limites.
- O que é HTTP: protocolo, recursos, URI/URL, métodos.
- O “ciclo” request/response e onde as integrações quebram.
- Ferramentas: Postman (coleções, environments) e servidor local em PHP.

### Aula 2 — Anatomia da requisição (Request)
- Linha da requisição: método + caminho + versão.
- Headers: `Content-Type`, `Accept`, `Authorization`, `User-Agent`, `Cache-Control`.
- Query params vs path params.
- Body: JSON, form-data, x-www-form-urlencoded, raw.
- Boas práticas: validação, encoding, tamanho de payload e versionamento (`/v1`).

### Aula 3 — Anatomia da resposta (Response)
- Status codes na prática: 2xx, 3xx, 4xx, 5xx.
- Headers de resposta: `Content-Type`, `Location`, `ETag`, `Cache-Control`, `Retry-After`.
- Resposta consistente: envelope, mensagens, e formatos de erro.
- Debug: como ler uma resposta rapidamente e achar o “ponto de falha”.

### Aula 4 — Métodos HTTP e semântica (integrações reais)
- GET, POST, PUT, PATCH, DELETE: quando usar cada um.
- Idempotência, segurança, caching e efeitos colaterais.
- Paginação, filtros, ordenação e versionamento.

### Aula 5 — Autenticação e autorização
- Basic, API Key, Bearer/JWT (conceitos e uso no Postman).
- Rotação de credenciais, escopos e boas práticas de segurança.
- Erros comuns: 401 vs 403, expiração, clock skew.

### Aula 6 — Postman para produtividade
- Collections e folders.
- Environments e variáveis (globals/collection/environment).
- Pre-request scripts e testes simples (asserts).
- Collection Runner (rodar cenários e regressão rápida).

### Aula 7 — Resiliência e detalhes técnicos que fazem diferença
- Timeouts, retries, backoff, rate limiting (429) e circuit breaker (conceito).
- CORS (quando aparece e por quê), proxies e SSL/TLS (visão prática).
- Caching (ETag/If-None-Match) e concorrência.

### Aula 8 — Projeto final (hands-on)
- Modelar um mini contrato de API (endpoints + payloads + erros).
- Implementar endpoints simples em PHP para simular uma API.
- Criar coleção Postman completa (cenários ok e cenários de erro).

## Conceitos-chave que você vai dominar

### Cliente-servidor (mentalidade)
- Cliente “pede”, servidor “responde”. A integração é a combinação de contrato + transporte + dados.
- O contrato é tão importante quanto o código: método, rota, headers, body, status codes e erros.

### Requisição sempre “fecha” com uma resposta
No HTTP, toda requisição precisa terminar com algum tipo de resposta válida do ponto de vista do protocolo: sucesso, erro, redirecionamento ou timeout/conexão encerrada.

- O que muda na prática é a estratégia do servidor:
  - “Responder depois de processar”: retorna 200/201 com o resultado pronto.
  - “Responder antes e processar em segundo plano”: retorna 202 Accepted com um identificador, e o cliente consulta o status depois (polling) ou recebe um callback (webhook).
- No cliente, você pode programar de forma bloqueante ou não-bloqueante, mas o modelo HTTP continua sendo request/response.

## Pré-requisitos
- Git
- Postman (Desktop recomendado)
- PHP 8.1+ (CLI)

## Instalar PHP sem XAMPP

### Windows (instalação manual)
1. Baixe o PHP para Windows (Thread Safe ou Non Thread Safe funcionam para CLI; prefira a versão estável) em: https://windows.php.net/download/
2. Extraia o `.zip` para um diretório, por exemplo: `C:\php`
3. Adicione `C:\php` ao PATH:
   - Painel de Controle → Sistema → Configurações avançadas → Variáveis de ambiente → `Path` → Adicionar `C:\php`
4. (Opcional) Crie `php.ini`:
   - Copie `php.ini-development` para `php.ini`
5. Verifique no PowerShell:

```powershell
php -v
php -m
```

### Linux (Ubuntu/Debian)

```bash
sudo apt update
sudo apt install -y php php-cli
php -v
```

Se sua distro não for baseada em Debian, instale pelos pacotes equivalentes (ex.: `dnf install php-cli`, `pacman -S php`).

### macOS (Homebrew)

```bash
brew update
brew install php
php -v
```

## Clonar o repositório e iniciar o servidor PHP (porta 9000)

1. Clone o repositório:

```bash
git clone <URL_DO_SEU_REPOSITORIO>
```

2. Entre na pasta clonada:

```bash
cd Curso-HTTP-Request
```

3. Inicie o servidor embutido do PHP na porta 9000:

Se os arquivos PHP (por exemplo `index.php`) estiverem na raiz do projeto:

```bash
php -S localhost:9000
```

Se existir uma pasta pública (ex.: `public/`) com o arquivo inicial:

```bash
php -S localhost:9000 -t public
```

4. Acesse no navegador para conferir que está de pé:
- http://localhost:9000

## Como testar no Postman (fluxo sugerido)
- Crie uma Collection “Curso HTTP”.
- Crie um Environment “Local” com a variável `baseUrl = http://localhost:9000`.
- Monte as requests usando `{{baseUrl}}/sua-rota`.
- Para cada endpoint, teste:
  - Caso de sucesso (2xx)
  - Erros de validação (400/422)
  - Não autenticado (401) e sem permissão (403), quando aplicável
  - Não encontrado (404)
  - Erro inesperado (500) para aprender a identificar sinais no response

## Guia rápido de status codes (para integrações)
- 200 OK: sucesso com retorno
- 201 Created: recurso criado (ideal com header `Location`)
- 204 No Content: sucesso sem body (comum em DELETE)
- 301/302: redirecionamento (muito comum em URL antiga)
- 400 Bad Request: request inválida (formato/param faltando)
- 401 Unauthorized: faltou credencial ou é inválida
- 403 Forbidden: credencial ok, mas sem permissão
- 404 Not Found: rota/recurso não existe
- 409 Conflict: conflito de estado (ex.: duplicidade)
- 422 Unprocessable Entity: validação semântica falhou
- 429 Too Many Requests: rate limit
- 500/502/503: erro no servidor/infra

## Resultado esperado do curso
- Ler e montar requests rapidamente (método, rota, headers e body).
- Diagnosticar integração por status code + headers + payload.
- Montar uma coleção Postman reutilizável (com variáveis e testes).
- Entender padrões de API que evitam retrabalho: idempotência, paginação, erros consistentes e resiliência.
