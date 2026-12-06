# Sistema de Biblioteca — Trabalho de Lógica

## Tema e objetivo

Sistema de gestão de um pequeno acervo, desenvolvido em Portugol para a disciplina de Lógica de Programação. O programa permite cadastrar e consultar livros pelo console, controlar empréstimos e devoluções e acompanhar o total de exemplares emprestados.

O sistema inicia com 10 livros, dos quais um já está emprestado, e comporta até 15 registros. Os dados ficam em memória durante a execução.

## Integrantes e contribuições

A divisão técnica abaixo foi sugerida com base no código em Portugol e deve ser confirmada pela equipe.

**Rômero Cesar** — Menu principal e integração das opções do programa, incluindo a repetição do menu, o tratamento de opções numéricas inválidas e o encerramento do sistema. O histórico do GitHub registra a publicação do código e atualizações do README por Rômero.

**Sara Nascimento** — Organização dos vetores de títulos, autores e situação dos livros, além do cadastro e da listagem do acervo, com limite de 15 registros.

**Vitoria Eugênio** — Empréstimos e devoluções, com regras para impedir um novo empréstimo de livro já emprestado e a devolução de livro que já está disponível.

**Eduarda Fraga** — Pesquisa de livros por título, contagem dos exemplares emprestados e exclusão de livros disponíveis.

## Funcionalidades

- **Opção 1 — Listar livros.** Exibe os títulos e autores de todo o acervo.
- **Opção 2 — Pesquisar livro.** Busca pelo título exato e informa se o livro está disponível ou emprestado.
- **Opção 3 — Cadastrar livro.** Registra o título e o autor, respeitando o limite de 15 livros.
- **Opção 4 — Emprestar livro.** Registra o empréstimo de um livro disponível.
- **Opção 5 — Devolver livro.** Registra a devolução de um livro emprestado.
- **Opção 6 — Mostrar total de empréstimos.** Exibe quantos livros estão emprestados.
- **Opção 7 — Excluir livro.** Remove um livro disponível e impede a exclusão se ele estiver emprestado.
- **Opção 0 — Sair.** Encerra o programa.

## Como executar

1. Baixe o arquivo [programa.por](programa.por) neste repositório.
2. Acesse o [Portugol Webstudio](https://beta.portugol.dev/), selecione **Abrir arquivo** e escolha o arquivo baixado.
3. Clique no botão de execução (▶) e digite no console o número da opção desejada.
4. Para pesquisar, emprestar, devolver ou excluir um livro, digite o título como aparece na listagem.
5. Digite `0` no menu para encerrar o programa.

## Casos de teste

Comece uma nova execução para cada caso. Os resultados abaixo são os esperados com base no código.

1. **Listagem do acervo.** Digite `1` ao iniciar. O sistema deve exibir os 10 livros e seus autores.
2. **Cadastro.** Na opção `3`, cadastre `Livro de Teste`, de `Autor de Teste`. Depois digite `1`. O sistema deve confirmar o cadastro e mostrar o novo livro na listagem.
3. **Pesquisa por título.** Na opção `2`, busque `Capitões de Areia`. O sistema deve encontrar o livro e informar que ele está emprestado.
4. **Empréstimo e devolução.** Empreste `Dom Casmurro` pela opção `4` e consulte o total pela opção `6`. Devolva o livro pela opção `5` e consulte o total novamente. O total deve passar de 1 para 2 e voltar a 1 após a devolução.
5. **Tentativa de novo empréstimo.** Na opção `4`, tente emprestar `Capitões de Areia`. O sistema deve informar que o livro já está emprestado e manter o total em 1.
6. **Tentativa de devolução indevida.** Na opção `5`, tente devolver `Dom Casmurro`. O sistema deve informar que o livro já está disponível e manter o total em 1.
7. **Título inexistente.** Na opção `2`, digite `Título inexistente`. O sistema deve informar que o livro não foi encontrado.
8. **Exclusão.** Na opção `7`, exclua `Dom Casmurro`. Em seguida, pesquise o título pela opção `2`. O sistema deve confirmar a exclusão e informar que o livro não foi encontrado na pesquisa.
9. **Limite de capacidade.** Cadastre cinco livros com títulos distintos e tente cadastrar um sexto. O sistema deve aceitar os cinco primeiros e informar que a biblioteca está cheia na sexta tentativa.
10. **Opção inválida e saída.** Digite `9` e, quando o menu reaparecer, digite `0`. O sistema deve informar que a primeira opção é inválida, voltar ao menu e encerrar ao receber `0`.

