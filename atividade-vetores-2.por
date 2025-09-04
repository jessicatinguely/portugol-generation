programa {
  funcao inicio() {
    // Declarações
    inteiro totalElementos = 10
    inteiro vetor[totalElementos], i, soma
    inteiro media


    soma = 0

    // Entrada dos números
    escreva("Digite ", totalElementos, " números inteiros:\n")
    para (i = 0; i < totalElementos; i++) {
      leia(vetor[i])
    }

    // --- Elementos nos índices ímpares ---
    escreva("\nElementos nos índices ímpares: ")
    para (i = 0; i < totalElementos; i++) {
      se (i % 2 != 0) {
        escreva(vetor[i], " ")
      }
    }

    // --- Elementos pares ---
    escreva("\nElementos pares do vetor: ")
    para (i = 0; i < totalElementos; i++) {
      se (vetor[i] % 2 == 0) {
        escreva(vetor[i], " ")
      }
    }

    // --- Soma e Média ---
    para (i = 0; i < totalElementos; i++) {
      soma = soma + vetor[i]
    }

    media = soma / totalElementos

    escreva("\nSoma de todos os elementos: ", soma, "\n")
    escreva("Média dos elementos: ", media, "\n")
  }
}

