# Cometa OS — como colocar no ar

Site estático + banco Supabase. Funciona no computador e no celular, com os
mesmos dados nos dois. Custo: R$ 0 nas faixas gratuitas.

---

## 1. Criar o banco (5 minutos)

1. Entre em <https://supabase.com> e crie um projeto (região: São Paulo).
2. Menu **SQL Editor › New query**, cole todo o conteúdo de `banco.sql` e clique em **Run**.
3. Menu **Project Settings › API** e copie dois valores:
   - **Project URL** (algo como `https://abcdxyz.supabase.co`)
   - **anon public** (chave longa)

## 2. Criar o usuário do cliente

Menu **Authentication › Users › Add user**:

- e-mail e senha do dono da agência
- marque **Auto Confirm User** (senão o login não passa)

Repita para cada pessoa da equipe que for usar. Não existe tela de cadastro
aberta no site — quem entra é só quem você criar aqui.

## 3. Ligar o site no banco

Abra `index.html`, primeiras linhas do `<head>`, e preencha:

```js
const SUPABASE_URL = 'https://abcdxyz.supabase.co';
const SUPABASE_KEY = 'chave anon public aqui';
```

> Deixando em branco, o sistema roda salvando só no navegador do aparelho —
> útil para demonstrar antes de contratar.

## 4. Publicar no GitHub Pages

1. Crie um repositório (pode ser privado; o Pages funciona igual em conta paga,
   ou use público — a chave `anon` é feita para ficar exposta, quem protege é a
   RLS que você criou no passo 1).
2. Suba todos os arquivos desta pasta na raiz do repositório.
3. **Settings › Pages › Source: Deploy from a branch › main /(root) › Save**.
4. Em um ou dois minutos o site fica em
   `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.

Quer domínio próprio (ex.: `sistema.cometadigital.com.br`)? Em **Settings ›
Pages › Custom domain**, e no provedor do domínio aponte um `CNAME` para
`SEU-USUARIO.github.io`.

## 5. Instalar como aplicativo

- **Android/Chrome:** abrir o site › menu ⋮ › *Adicionar à tela inicial*
- **iPhone/Safari:** botão compartilhar › *Adicionar à Tela de Início*
- **Windows/Mac:** ícone de instalar na barra de endereço

Fica com ícone próprio, abre em tela cheia e continua abrindo mesmo sem
internet (mostra os últimos dados baixados).

---

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | o sistema inteiro |
| `banco.sql` | estrutura e permissões do Supabase |
| `manifest.webmanifest` | faz virar aplicativo instalável |
| `sw.js` | cache para abrir offline |
| `icone*.png` / `icone.svg` | ícones do aplicativo |

## Como os dados são guardados

Tudo vive em uma linha da tabela `estado` (`id = 'principal'`), em JSON.
Toda alteração grava a base inteira meio segundo depois — para 15 clientes é
instantâneo. Os outros aparelhos abertos recebem o aviso na hora e atualizam
a tela sozinhos.

Se um dia a carteira passar de umas 300 atividades por mês, vale quebrar em
tabelas separadas (`clientes`, `atividades`, `pagamentos`). Até lá, não precisa.

## Cópia de segurança

Dentro do sistema: **Ajustes › Baixar backup** gera um `.json` com tudo.
Vale fazer uma vez por mês. **Restaurar backup** volta o arquivo.

## Manutenção

- A chave `anon` pode ficar visível: ela sozinha não abre nada, porque a RLS
  exige usuário logado.
- Trocar senha de alguém: Supabase › Authentication › Users.
- Tirar acesso de alguém: apagar o usuário lá.
