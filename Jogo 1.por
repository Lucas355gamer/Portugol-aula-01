programa
{
	inclua biblioteca Util --> u
	
	funcao inicio()
	{
		inteiro numero_secreto, palpite, tentativas = 0, limite_tentativas = 5
		logico acertou = falso

		// O computador sorteia um número entre 1 e 50
		numero_secreto = u.sorteia(1, 50)

		escreva("--- BEM-VINDO AO JOGO DE ADIVINHAÇÃO ---\n")
		escreva("Tente adivinhar o número secreto entre 1 e 50.\n")
		escreva("Você tem ", limite_tentativas, " tentativas!\n\n")

		enquanto (tentativas < limite_tentativas e acertou == falso)
		{
			tentativas++
			escreva("Tentativa ", tentativas, " de ", limite_tentativas, ". Digite seu palpite: ")
			leia(palpite)

			se (palpite == numero_secreto)
			{
				acertou = verdadeiro
			}
			senao se (palpite < numero_secreto)
			{
				escreva("Dica: O número secreto é MAIOR.\n\n")
			}
			senao
			{
				escreva("Dica: O número secreto é MENOR.\n\n")
			}
		}

		se (acertou)
		{
			escreva("PARABÉNS! Você descobriu o número ", numero_secreto, " em ", tentativas, " tentativas.")
		}
		senao
		{
			escreva("Que pena! Suas tentativas acabaram. O número era: ", numero_secreto)
		}
	}
}