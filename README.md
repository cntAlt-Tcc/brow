# Brow: Navegador Virtual Persistente no Codespaces

## O que está incluído

- `docker-compose.yml` com serviço Chrome + X11 + VNC + noVNC
- `.devcontainer/devcontainer.json` para abrir no GitHub Codespaces
- `scripts/start-browser.sh` para inicializar o container e corrigir permissões
- `README.md` instruções de uso e troubleshooting
- `browser-profile` volume Docker para persistência de perfil e extensões

## Visão geral

Esta solução usa uma imagem Open Source com Chrome, X11, VNC e noVNC.
O browser roda isolado em `brow-browser` e a interface é acessada via noVNC em `127.0.0.1:5800`.
Os dados do perfil são preservados no volume Docker nomeado `browser-profile` montado em `/config`.

## Como usar no GitHub Codespaces

1. Abra este repositório no Codespaces.
2. O `.devcontainer/devcontainer.json` já configura o serviço de workspace e o serviço `brow-browser`.
3. Quando o Codespace terminar de inicializar, abra o port forwarding para a porta:
   - `5800`
4. Acesse o navegador virtual no preview do Codespaces ou diretamente no URL fornecido pelo port forwarding.

## Como usar localmente

1. Copie o arquivo de exemplo:
   ```bash
   cp .env.example .env
   ```
2. Edite `.env` e defina uma senha forte:
   ```env
   BROW_PASSWORD=SENHA_COMPLEXA_AQUI
   ```
3. Torne o script executável:
   ```bash
   chmod +x scripts/start-browser.sh
   ```
4. Inicie o browser virtual:
   ```bash
   ./scripts/start-browser.sh
   ```
5. Abra `http://127.0.0.1:5800` no navegador local.

## Como instalar extensões e garantir persistência

1. Acesse o Firefox dentro do ambiente noVNC.
2. Instale extensões pela Add-ons Store ou use o modo desenvolvedor.
3. O perfil do navegador fica em `browser-profile` (volume Docker montado em `/config`).
4. Após reiniciar o container, o navegador deve reabrir com a mesma sessão, extensões e histórico.

## Recomendações de recursos

- Recomendado: pelo menos **4GB de RAM** no Codespace.
- Ideal: **8GB de RAM** para navegar com várias abas e extensões.
- Feche abas desnecessárias para reduzir uso de CPU e memória.

## Troubleshooting

### A página noVNC não abre

- Verifique se o serviço está ativo:
  ```bash
  docker compose ps
  ```
- Verifique a porta:
  ```bash
  docker ps --filter "name=brow-browser"
  ```
- No Codespaces, confirme se a porta `5800` está encaminhada.

### Tela preta ou conexão sem resposta

- Reinicie o serviço:
  ```bash
  docker compose down
  docker compose up -d brow-browser
  ```
- Verifique logs:
  ```bash
  docker compose logs -f brow-browser
  ```

### Erro de permissão ou perfil não grava

- Verifique se `.env` existe e `BROW_PASSWORD` não está vazio.
- O script `scripts/start-browser.sh` ajusta permissões no volume nomeado.
- Se necessário, remova o volume e reinicie (isso limpa dados):
  ```bash
  docker compose down
  docker volume rm browser-profile
  ./scripts/start-browser.sh
  ```

### Se houver problemas com proxy/headers do Codespaces

- O noVNC roda dentro do container e deve se conectar localmente ao VNC.
- Se houver falha no Codespaces, use a porta `6901` disponível no painel de portas do workspace.
- Se o navegador não carregar, tente abrir a URL no browser preview do Codespaces.

## Comandos úteis

- Parar o serviço:
  ```bash
  docker compose down
  ```
- Reiniciar apenas o browser:
  ```bash
  docker compose up -d brow-browser
  ```
- Ver logs:
  ```bash
  docker compose logs -f brow-browser
  ```
