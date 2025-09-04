programa {
  funcao inicio() {
    // Declaração do vetor fixo
    inteiro vetor[10] = {2, 5, 1, 3, 4, 9, 7, 8, 10, 6}
    inteiro i, j, aux

    // Laço externo: controla quantas passagens serão feitas (indíce 0 á 9)
    para (i = 0; i < 9; i++) {

      // Laço interno: percorre os elementos que ainda precisam ser comparados
      para (j = 0; j < 9 - i; j++) {
        // vetor[j] é o número atual (entrada), que será comparado com o próximo

        se (vetor[j] < vetor[j + 1]) {
          // Se o número atual é menor que o próximo, precisa trocar de lugar

          // aux recebe o número atual (guarda temporariamente)
          aux = vetor[j]

          // número atual recebe o próximo
          vetor[j] = vetor[j + 1]

          // próximo recebe o valor guardado em aux (número atual antigo)
          vetor[j + 1] = aux
        }
      }
    }

    // Saída de dados
    escreva("\nVetor em ordem decrescente:\n")
    para (i = 0; i < 10; i++) {
      escreval(vetor[i])
    }

    /* 
    o i roda de 0 até 8 → total de 9 passagens

    o j roda assim:

          quando i=0 → j=0..8 → 9 comparações - j - i = 9 

          quando i=1 → j=0..7 → 8 comparações j - i = 8

          quando i=2 → j=0..6 → 7 comparações ...

          quando i=3 → j=0..5 → 6 comparações

          quando i=4 → j=0..4 → 5 comparações

          quando i=5 → j=0..3 → 4 comparações

          quando i=6 → j=0..2 → 3 comparações

          quando i=7 → j=0..1 → 2 comparações

          quando i=8 → j=0 → 1 comparação


        Teste de mesa
        Inicial             {2,5,1,3,4,9,7,8,10,6} -- if entrará - 5 > 2 - troca 2 ↔ 5
        i=0 | j=0 | aux=2 | {5,2,1,3,4,9,7,8,10,6} -- if não entrará 1 < 2 - pula
        i=0 | j=1 | aux=  | {5,2,1,3,4,9,7,8,10,6} -- if entrará  | 3 > 1 - troca 1 ↔ 3
        i=0 | j=2 | aux=1 | {5,2,3,1,4,9,7,8,10,6} -- if entrará  | 4 > 1 - troca 1 ↔ 4
        i=0 | j=3 | aux=1 | {5,2,3,4,1,9,7,8,10,6} -- if entrará  | 9 > 1 - troca 1 ↔ 9
        i=0 | j=4 | aux=1 | {5,2,3,4,9,1,7,8,10,6} -- if entrará  | 7 > 1 - troca 1 ↔ 7
        i=0 | j=5 | aux=1 | {5,2,3,4,9,7,1,8,10,6} -- if entrará  | 8 > 1 - troca 1 ↔ 8
        i=0 | j=6 | aux=1 | {5,2,3,4,9,7,8,1,10,6} -- if entrará  | 10 > 1 - troca 1 ↔ 10
        i=0 | j=7 | aux=1 | {5,2,3,4,9,7,8,10,1,6} -- if entrará  | 6 > 1 - troca 1 ↔ 6
        i=0 | j=8 | aux=1 | {5,2,3,4,9,7,8,10,6,1} -- lista final após rodada de i = 0

    */
  }
}

