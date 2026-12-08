# VYRAI — loja virtual (base inicial)

Este repositório contém a primeira base de código da loja VYRAI, em Next.js.

## O que já funciona
- Layout responsivo para celular e computador.
- Catálogo demonstrativo, pesquisa e filtros.
- Sacola local de demonstração.
- Janela de assistente com respostas demonstrativas.

## O que ainda NÃO funciona
- Não há domínio ou hospedagem configurados.
- Produtos e preços são fictícios.
- Sacola não cria pedidos nem salva dados.
- Assistente não está conectado a um modelo de IA.
- Não há login, pagamentos, frete ou painel administrativo ativo.

## Rodar localmente
Requer Node.js 20.9 ou superior.

```bash
npm install
npm run dev
```
Abra http://localhost:3000.

## Supabase
1. Um adulto responsável deve acompanhar a criação e gestão das contas e credenciais.
2. Crie um projeto Supabase.
3. Abra o SQL Editor e execute `supabase/schema.sql`.
4. Copie `.env.example` para `.env.local` e preencha a URL do projeto e a chave pública (anon/publishable).
5. Nunca coloque `service_role` ou segredos privados em variáveis `NEXT_PUBLIC_*` ou no navegador.

A integração do catálogo com o banco ainda precisa ser implementada. Não publique nem aceite pedidos antes de revisar autenticação, autorização, privacidade, termos, política de troca e segurança.

## Publicação
A base pode ser implantada na Vercel após revisão. Configure as variáveis de ambiente no painel da hospedagem. Um domínio próprio pode ser conectado depois de registrado por um responsável adulto.

## Próximas etapas técnicas
1. Integrar leitura do catálogo Supabase.
2. Criar autenticação e perfis com políticas RLS revisadas.
3. Criar rotas administrativas protegidas por autorização no servidor.
4. Implementar pedidos e estoque com transações seguras.
5. Integrar provedor de pagamento somente após revisão jurídica e técnica.
6. Conectar IA via API no servidor, restringindo respostas ao catálogo.

Não insira dados pessoais reais de clientes neste protótipo.
