programa
{
  // vetores: a mesma posição é o mesmo livro
    cadeia titulos[15]
  cadeia autores[15]
  inteiro emprestado[15]   // 0 = disponível, 1 = emprestado
    inteiro qtdLivros = 10   // quantos livros já tem
  funcao inicio()
   {
   inteiro opcao = -1
   // começa com todos os livros disponíveis
    para (inteiro i = 0; i < 15; i++) {
       emprestado[i] = 0  }
    // os 10 primeiros livros
   titulos[0] = "Dom Casmurro"
    autores[0] = "Machado de Assis"
  titulos[1] = "O Cortiço"
  autores[1] = "Aluisio Azevedo"
  titulos[2] = "Capitões de Areia"
 autores[2] = "Jorge Amaral"
  titulos[3] = "Vidas Secas"
   autores[3] = "Graciliano Ramos"
      titulos[4] = "Iracema"
   autores[4] = "Jose de Alencar"
   titulos[5] = "O Guarandey"
  autores[5] = "Jose de Alencar"
      titulos[6] = "A Hora da Estrela"
        autores[6] = "Clarice Lispector"
    titulos[7] = "Quincas Borba"
   autores[7] = "Machado de Assis"
  titulos[8] = "Grande Sertao Veredas"
  autores[8] = "Guimaraes Rosa"
  titulos[9] = "Memorias Postumas de Bras Cubas"
   autores[9] = "Machado de Assis"

 emprestado[2] = 1   // emprestado
 // repete o menu até digitar 0
  enquanto (opcao != 0)
     {
      mostrarMenu()
         leia(opcao)
 se (opcao == 1)
  {
 listarLivros()
 }
  senao se (opcao == 2)
 {
 cadeia busca

 escreva("\nDigite o titulo do livro: ")
 leia(busca)

 buscarLivro(busca)
     }
    senao se (opcao == 3)
    {     se (qtdLivros < 15)
 {
   cadeia novoTitulo
  cadeia novoAutor

 escreva("\nDigite o titulo do livro: ")
   leia(novoTitulo)

    escreva("Digite o autor: ")
    leia(novoAutor)
  titulos[qtdLivros] = novoTitulo
   autores[qtdLivros] = novoAutor
           emprestado[qtdLivros] = 0
 qtdLivros = qtdLivros + 1
   escreva("\nLivro cadastrado com sucesso!\n")
   }
     senao
 {
 escreva("\nBiblioteca cheia!\n")
 }
  } 
  senao se (opcao == 4)
  {
   cadeia busca
 logico encontrado = falso
 escreva("\nDigite o titulo do livro: ")
  leia(busca)

   para (inteiro i = 0; i < qtdLivros; i++)
    {
     se (titulos[i] == busca)
       {
   encontrado = verdadeiro
  se (emprestado[i] == 0)
         {
   emprestado[i] = 1
 escreva("\nLivro emprestado com sucesso!\n")        } 
     senao
  {
   escreva("\nLivro ja esta emprestado!\n")
   }
   }  }
   se (encontrado == falso)
 {
    escreva("\nLivro nao encontrado!\n")
}
 } 
senao se (opcao == 5)
{
   cadeia busca
   logico encontrado = falso
   escreva("\nDigite o titulo do livro: ")
  leia(busca)

     para (inteiro i = 0; i < qtdLivros; i++)
     { se (titulos[i] == busca)
   {
   encontrado = verdadeiro
 se (emprestado[i] == 1)
    {  emprestado[i] = 0
 escreva("\nLivro devolvido com sucesso!\n")
 }
     senao
 {  escreva("\nLivro ja esta disponivel!\n")
  }
 }
    }
 se (encontrado == falso)
  {  escreva("\nLivro nao encontrado!\n")
   } 
    }  
   senao se (opcao == 6)
    {inteiro totalEmp
    
    totalEmp = contarEmprestados()
    
    escreva("\nTotal de livros emprestados: ", totalEmp, "\n")} 
    senao se (opcao == 7)
    {
   cadeia busca
   logico encontrado = falso
escreva("\nDigite o titulo do livro: ")
   leia(busca)
       para (inteiro i = 0; i < qtdLivros; i++)
  {
 se (titulos[i] == busca)
  {
 encontrado = verdadeiro
     se (emprestado[i] == 0)
 {
    para (inteiro j = i; j < qtdLivros - 1; j++)  {
titulos[j] = titulos[j + 1]
       autores[j] = autores[j + 1]
   emprestado[j] = emprestado[j + 1]
     }  qtdLivros = qtdLivros - 1
  escreva("\nLivro excluido\n")
      }   senao
  {
   escreva("\nNao pode excluir livro emprestado!\n")
    }
 pare
  }
 }
 se (encontrado == falso)
    {
escreva("\nLivro nao encontrado!\n")
       }
   }               
 senao se (opcao == 0)
 {
  escreva("Você Saiu,Volte Sempre\n")
  }
 senao
 {
 escreva("Essa opção n funciona\n")
  }
 }
 }
funcao vazio listarLivros()
{
    escreva("\n--- LIVROS ---\n")

    para (inteiro i = 0; i < qtdLivros; i++)
    {
    escreva(titulos[i], " - ", autores[i], "\n")
   }
    }
 funcao logico buscarLivro(cadeia busca)
 {
     para (inteiro i = 0; i < qtdLivros; i++)
         {
    se (titulos[i] == busca)
       {
   escreva("\nLivro encontrado!")
escreva("\nTitulo: ", titulos[i])
  escreva("\nAutor: ", autores[i]) 
   se (emprestado[i] == 0)
  {
    escreva("\nStatus: Disponivel\n")
  }senao
 {escreva("\nStatus: Emprestado\n")
   }
  retorne verdadeiro
    }
    }
escreva("\nLivro nao encontrado!\n")
      retorne falso
 }
  
    funcao inteiro contarEmprestados()
  {
inteiro totalEmp = 0
para (inteiro i = 0; i < qtdLivros; i++)
{ escreva(titulos[i], "-",autores[i])
 se (emprestado[i] == 1)
 {
totalEmp = totalEmp + 1
 }  
 }
retorne totalEmp
}
       funcao vazio mostrarMenu()
   {
   escreva("\n===== BIBLIOTECA =====\n")
   escreva("1 - Listar livros\n")
   escreva("2 - Pesquisar livro\n")
   escreva("3 - Cadastrar livro\n")
   escreva("4 - Emprestar livro\n")
   escreva("5 - Devolver o livro\n")
   escreva("6 - Mostrar total de livros emprestados\n")
   escreva("7 - Excluir livro\n")
   escreva("0 - Sair\n") 
     escreva("Escolha: ")  }
          }     
                                                                                                                                                                                                                                                                  
