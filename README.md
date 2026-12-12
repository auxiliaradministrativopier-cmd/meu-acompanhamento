# Meu acompanhamento

App web pessoal para acompanhar, em um só lugar:

- **Plano alimentar**: refeições do dia com as opções de substituição, água e lista de compras da semana
- **Mounjaro**: dia fixo da aplicação, rodízio do local, dose e efeitos
- **Bioimpedância**: medições e gráfico de evolução
- **Treino**: registro das sessões

Funciona no navegador e pode ser instalado no celular como um app. Os dados ficam no **Supabase**, com login: cada pessoa só enxerga os próprios registros.

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | O app inteiro (tela, estilos e lógica) |
| `config.js` | URL e chave pública do projeto Supabase |
| `supabase/schema.sql` | Cria a tabela e as regras de segurança no Supabase |
| `manifest.webmanifest`, `sw.js`, `icons/` | Permitem instalar o app no celular e abri-lo sem internet |

## Como colocar no ar

### 1. Supabase (banco de dados e login)

1. Crie um projeto em [supabase.com](https://supabase.com). A região *South America (São Paulo)* é a mais próxima.
2. Abra **SQL Editor → New query**, cole todo o conteúdo de `supabase/schema.sql` e clique em **Run**.
3. Em **Authentication → URL Configuration**, coloque em *Site URL* o endereço do app:
   `https://auxiliaradministrativopier-cmd.github.io/meu-acompanhamento/`
4. Em **Project Settings → API** (ou *API Keys*), copie a **Project URL** e a chave pública (**anon** ou **publishable**).
5. Cole as duas em `config.js`. Se deixar vazio, o app pede esses dados na primeira vez que abrir, e eles ficam salvos só naquele aparelho.

> A chave pública pode ficar no código: ela foi feita para isso. Quem protege os dados são as regras do `schema.sql`. **Nunca** coloque aqui a chave `service_role` ou a `secret`.

### 2. GitHub Pages (hospedagem)

No repositório, vá em **Settings → Pages**, escolha *Deploy from a branch*, a branch **main** e a pasta **/ (root)**, e salve. Em um ou dois minutos o app estará em:

`https://auxiliaradministrativopier-cmd.github.io/meu-acompanhamento/`

### 3. Primeiro acesso

1. Abra o endereço, toque em **Criar conta** e confirme pelo link que chega no seu e-mail.
2. Entre com seu e-mail e sua senha.
3. Depois de criar a sua conta, bloqueie novos cadastros no Supabase: **Authentication → Sign In / Providers** (ou *Settings*), desligue *Allow new users to sign up*. Assim ninguém mais consegue criar conta no seu projeto.
4. Para trazer os dados que você já tinha, vá em **Conta** (ícone no canto de cima) → **Importar backup** e escolha o arquivo `.json` de backup.

### 4. Instalar no celular

- **iPhone (Safari):** botão Compartilhar → *Adicionar à Tela de Início*.
- **Android (Chrome):** menu ⋮ → *Instalar app* ou *Adicionar à tela inicial*.

## Backup

Em **Conta → Baixar backup** você baixa um arquivo `.json` com todos os seus registros. O mesmo arquivo pode ser importado de volta a qualquer momento.

## Atualizações

Ao mudar qualquer arquivo e enviar para a branch `main`, o GitHub Pages publica sozinho. Se o celular continuar mostrando a versão antiga, feche e abra o app de novo. Se mudar a lista de arquivos guardados para uso sem internet, aumente o número de `CACHE` em `sw.js` (por exemplo, `ma-v2`).

## Aviso

Este app só **registra** informações. Doses, metas e o plano alimentar são definidos pelo seu médico e pela sua nutricionista.
