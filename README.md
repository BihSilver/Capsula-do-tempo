# Cápsula do Tempo 2027 — Time Conquista

Protótipo de site responsivo com cadastro por Unidade, objetivos anuais, planejamento trimestral e abertura animada. Feito em HTML/CSS/JS e API Node (Vercel Functions), sem dependências de npm.

## Teste imediatamente no Vercel

1. Descompacte o ZIP.
2. Crie um repositório GitHub e envie os arquivos **dentro** da pasta `capsula-tempo-2027` (não envie somente o ZIP). Inclua os arquivos ocultos .gitignore e .env.example, mas nunca um .env.local com segredos.
3. No Vercel, crie/importa um projeto a partir do repositório. Selecione a pasta raiz que contém package.json e vercel.json. A configuração de build já está no projeto.
4. Faça o Deploy. Sem variáveis, a página e a animação de exemplo estarão disponíveis, mas não haverá cadastro ou abertura real.
5. Em Settings > Environment Variables do projeto, configure:
   - `CAPSULE_PASSWORD`: a senha de abertura definida pelo responsável regional (use a senha que você informou na conversa; ela não está escrita no projeto).
   - `CAPSULE_KEY`: uma chave secreta aleatória forte, de pelo menos 32 caracteres, independente da senha. Exemplo de geração: `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`. Guarde a chave em local seguro; alterá-la torna as cápsulas anteriores ilegíveis.
6. Marque o ambiente desejado (Production e/ou Preview) e faça um novo deploy. Não coloque essas variáveis no frontend, nem as prefixe com PUBLIC.
7. Abra o site. O modo teste já permite lacrar cápsulas e testar a proteção, com armazenamento criptografado local **neste navegador**. As aberturas reais só ocorrem nas datas cadastradas. Para experimentar a animação sem esperar, use o botão **Ver exemplo de abertura** (dados totalmente fictícios).

## Banco de dados (necessário antes de enviar às unidades)

O teste sem Supabase guarda tokens criptografados no armazenamento local do navegador; eles não aparecem em outro dispositivo e podem ser perdidos ao limpar os dados do navegador. Para coleta real de todas as unidades, configure Supabase antes de distribuir o link:
1. Crie um projeto Supabase (ou use um projeto seu separado para esta dinâmica).
2. Execute o conteúdo de `supabase.sql` no SQL Editor.
3. Configure no Vercel: `SUPABASE_URL` e `SUPABASE_SERVICE_ROLE_KEY` com a URL e a chave service_role do projeto. A chave deve ficar exclusivamente no servidor.
4. Faça novo deploy. O formulário indicará banco compartilhado ativo. Uma cápsula por unidade; novo cadastro para a mesma unidade será bloqueado.
5. Não migre automaticamente os dados locais de testes para o banco. Comece a coleta real após configurar o banco.

A API criptografa registros com AES-256-GCM, verifica senha e data no servidor e retorna apenas o trimestre solicitado; a abertura anual inclui todo o planejamento. As datas são calculadas em horário de Brasília. As datas padrão são 31/03, 30/06, 30/09, 31/12 e abertura anual 31/12. As datas trimestrais podem ser adiadas dentro de 2027, mantendo a ordem; não podem antecipar o fim do trimestre. Abertura anual somente 31/12. Um exemplo fictício permite testar a revelação antecipadamente, sem abrir dados reais.

## Rodar localmente

Requer Node.js 22. Na pasta do projeto:

```bash
cp .env.example .env.local
# Preencha as duas variáveis CAPSULE_PASSWORD e CAPSULE_KEY.
npm run dev
```

Acesse http://localhost:3000. Sem preencher o arquivo, a prévia ainda funciona. Para testes automatizados: `npm test`.

## Personalizar Unidades, fotos e cidade

Edite `public/unidades.json`. A lista inicial foi montada com as unidades conhecidas do Escritório VTC; confirme a lista e os polos antes da divulgação. Adicione novos registros com identificador único sem espaços (não altere identificadores após cadastros):

```json
{
  "id": "camacan",
  "name": "Camacan",
  "city": "Camacan",
  "polo": "Sul",
  "photo": "/assets/unidades/camacan-equipe.jpg",
  "cityPhoto": "/assets/unidades/camacan-cidade.jpg"
}
```

Coloque as imagens na pasta `public/assets/unidades/`, mantenha as extensões e os nomes iguais aos caminhos definidos. O site apresentará as fotos ao escolher a Unidade e na abertura. Quando faltam fotos, exibe ilustração genérica (não representa aquela Unidade). Use imagens originais autorizadas. A identidade visual é uma proposta nas cores vinho, dourado e creme, sem logotipos oficiais incorporados; você poderá adicionar os arquivos das marcas autorizadas no cabeçalho posteriormente.

## Como funciona a revelação

A animação de varinha de condão e estrelas apresenta imagens ilustrativas originais em seis temas: clientes, trabalho em equipe, capacitação, organização, liderança e conquistas. O site identifica palavras-chave nas respostas para selecionar os temas. Não usa IA externa nem chama APIs de geração de imagens em tempo real. O texto original aparece junto às ilustrações. É possível imprimir ou salvar a página de abertura em PDF. A área de reflexão é temporária e só permanece no documento impresso/salvo; não representa um resultado confirmado automaticamente.

## Antes de uso definitivo

- A senha compartilhada restringe apenas a abertura; quem conhece a mesma senha pode abrir qualquer Unidade após a data. Para autenticação individual e distribuição seletiva, adicione login por coordenador e administrador.
- O cadastro é aberto a qualquer pessoa com o link; a regra de uma cápsula por Unidade protege contra sobrescrita, mas não valida identidade. Distribua o link em grupo restrito no piloto. Antes da coleta real, implemente controle de acesso e rate limiting contra tentativas de senha.
- As fotos são públicas no site. Não inclua conteúdo que precise de acesso restrito.
- Não exponha chaves de serviço ou de criptografia. Faça backups do banco e da chave. Sem recuperação automática no formulário; correções por responsável técnico.
- Reconhecimentos/divulgação precisam de autorização separada e conferência do realizado.
