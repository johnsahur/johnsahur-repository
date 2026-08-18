programa
{
    inclua biblioteca Util --> u
    inclua biblioteca Texto --> t
    
    funcao inicio()
    {
    	inteiro opcao
    	
        faca
        {
            limpa()
            escreva("\n\t==============================")
            escreva("\n\t******* MENU PRINCIPAL *******")
            escreva("\n\t==============================\n")

		  escreva("\n\tFeito por Kauan e Caio M.\n")
            
            escreva("\n\t[1] Analisa Números\n")
            escreva("\t[2] Consultar Dia e Mês\n")
            escreva("\t[3] Consultar Estados\n")
            escreva("\t[4] Número por Extenso\n")
            escreva("\t[5] Sorteia Nomes\n")
            escreva("\t[6] Sorteia Duplas\n\n")
            
            escreva("\t[0] Sair\n")

            escreva("\n\tDigite uma opção: ")
            leia(opcao)

            escolha(opcao)
            {
                caso 1:
                    analisa_numeros()
                    pare

                caso 2:
                   consulta_diames()
                    pare

                caso 3:
                    consulta_estado()
                    pare

                caso 4:
                    numero_extenso()
                    pare

                caso 5:
                    sorteia_nome()
                    pare

                caso 6:
                    sorteia_duplas()
                    pare

                caso 0:
                    escreva("\nSaindo do programa...\n")
                    u.aguarde(350)
                    pare

                caso contrario:
                    escreva("\nOpção inválida!\n")
                    u.aguarde(500)
            }

        } enquanto(opcao != 7)
    }

    funcao analisa_numeros()
	{
		inteiro vetor[10] 
		inteiro par, impar, somatoria, maior, menor
		inteiro posMaior, posMenor
		real mediaArit
		cadeia pausa
	
		limpa()
		escreva("\n=== ANALISA NÚMEROS ===\n")
		par = 0
		impar = 0
		somatoria = 0
		maior = 0
		menor = 0
		posMaior = 0
		posMenor = 0
		
		para(inteiro i = 0; i < 10; i++)
		{
			escreva("Informe o ", i + 1, "º número: ")
			leia(vetor[i]) 

			se(vetor[i] % 2 == 0) 
			{
				par++ 
			} 
			senao 
			{ 
				impar++
			}

			se(i == 0)
			{
				maior = vetor[i]
				menor = vetor[i]
				posMaior = i + 1
				posMenor = i + 1
			}
			senao
			{
				se(vetor[i] > maior) {
					maior = vetor[i]
					posMaior = i + 1
				}
				se(vetor[i] < menor) {
					menor = vetor[i]
					posMenor = i + 1
				}
			}
			somatoria += vetor[i]
		}

		mediaArit = somatoria / 10.0

		escreva("\n===================================")
		escreva("\nO maior foi ", maior, " na posição ", posMaior)
		escreva("\nO menor foi ", menor, " na posição ", posMenor)
		escreva("\nA soma dos números é ", somatoria)
		escreva("\nQuantidade de números pares: ", par)
		escreva("\nQuantidade de números ímpares: ", impar)
		escreva("\nA média aritmética é: ", mediaArit)
		escreva("\n===================================\n")

		escreva("\n\nPressione Enter para retornar ao menu...")
		leia(pausa)
	}

    funcao consulta_diames()
	{
		inteiro opcao=0
		inteiro n
		cadeia pausa

		cadeia dia[]={"", "Domingo", "Segunda-feira", "Terça-feira", "Quarta-feira", "Quinta-feira", "Sexta-feira", "Sábado"}
		cadeia mes[]={"", "Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"}

		faca
		{
			limpa()
			escreva("\t\t============================\n")
			escreva("\t\t***** Consulta Dia/Mês *****\n")
			escreva("\t\t============================\n")
			escreva("\t\t[01] Consulta Dia\n")
			escreva("\t\t[02] Consulta Mês\n")
			
			escreva("\n\t\t[00] Sair\n")

			escreva("\n\t\tDigite sua opção: ")
			leia(opcao)

			escolha(opcao)
			{
				caso 1:
					limpa()
					escreva("Informe o dia da semana (número): ")
					leia(n)
			
					se(n<0 ou n>7)
					{
						escreva("\n[ * Dia inválido * ]")
					}
					senao
					{
						escreva("\n", n, " - corresponde a ", dia[n], ".")
					}
			
					escreva("\n\nPressione Enter para retornar ao menu...")
					
			       	leia(pausa)
					pare
					
				caso 2:
					limpa()
					escreva("Informe um número: ")
					leia(n)
			
					se(n<0 ou n>12)
					{
						escreva("\n[ * Mês inválido * ]")
					}
					senao
					{
						escreva("\n", n, " - corresponde a ", mes[n], ".")
					}
			
					escreva("\n\nPressione Enter para retornar ao menu...")
			       	leia(pausa)
					pare
			}
		}enquanto(opcao!=0)
	}

    funcao consulta_estado()
    {
    	   cadeia pausa
    	   cadeia texto
        cadeia estado[27][3]
        logico achou        
        
        estado[0][0] = "AC"  estado[0][1] = "Acre"                   estado[0][2] = "ALAGOAS" 
        estado[1][0] = "AL"  estado[1][1] = "Alagoas"                estado[1][2] = "ACRE"
        estado[2][0] = "AP"  estado[2][1] = "Amapá"                  estado[2][2] = "AMAPA"  
        estado[3][0] = "AM"  estado[3][1] = "Amazonas"               estado[3][2] = "AMAZONAS"
        estado[4][0] = "BA"  estado[4][1] = "Bahia"	              estado[4][2] = "BAHIA"
        estado[5][0] = "CE"  estado[5][1] = "Ceará"                  estado[5][2] = "CEARA"
        estado[6][0] = "ES"  estado[6][1] = "Espírito Santo"         estado[6][2] = "ESPIRITO SANTO"
        estado[7][0] = "GO"  estado[7][1] = "Goiás"                  estado[7][2] = "GOIAS"
        estado[8][0] = "MA"  estado[8][1] = "Maranhão"               estado[8][2] = "MARANHAO"
        estado[9][0] = "MT"  estado[9][1] = "Mato Grosso"            estado[9][2] = "MATO GROSSO"
        estado[10][0] = "MS" estado[10][1] = "Mato Grosso do Sul"    estado[10][2] = "MATO GROSSO DO SUL"
        estado[11][0] = "MG" estado[11][1] = "Minas Gerais"          estado[11][2] = "MINAS GERAIS"
        estado[12][0] = "PA" estado[12][1] = "Pará"                  estado[12][2] = "PARA"
        estado[13][0] = "PB" estado[13][1] = "Paraíba"			    estado[13][2] = "PARAIBA"
        estado[14][0] = "PR" estado[14][1] = "Paraná"			    estado[14][2] = "PARANA"
        estado[15][0] = "PE" estado[15][1] = "Pernambuco"		    estado[15][2] = "PERNAMBUCO"
        estado[16][0] = "PI" estado[16][1] = "Piauí"			    estado[16][2] = "PIAUI"
        estado[17][0] = "RJ" estado[17][1] = "Rio de Janeiro"        estado[17][2] = "RIO DE JANEIRO"
        estado[18][0] = "RN" estado[18][1] = "Rio Grande do Norte"   estado[18][2] = "RIO GRANDE DO NORTE"
        estado[19][0] = "RS" estado[19][1] = "Rio Grande do Sul"     estado[19][2] = "RIO GRANDE DO SUL"
        estado[20][0] = "RO" estado[20][1] = "Rondônia"		    estado[20][2] = "RONDONIA"
        estado[21][0] = "RR" estado[21][1] = "Roraima"			    estado[21][2] = "RORAIMA"
        estado[22][0] = "SC" estado[22][1] = "Santa Catarina"        estado[22][2] = "SANTA CATARINA"
        estado[23][0] = "SP" estado[23][1] = "São Paulo"		    estado[23][2] = "SAO PAULO"
        estado[24][0] = "SE" estado[24][1] = "Sergipe"			    estado[24][2] = "SERGIPE"
        estado[25][0] = "TO" estado[25][1] = "Tocantins"		    estado[25][2] = "TOCANTINS"
        estado[26][0] = "DF" estado[26][1] = "Distrito Federal"	    estado[26][2] = "DISTRITO FEDERAL"

        limpa()
        
        escreva("Informe o texto para a pesquisa: ")
        leia(texto)
        
        achou = falso

        para(inteiro i = 0; i < 27; i++) //Faz busca para procurar pelo estado (Nota: há 3 campos de busca, onde todos foram criados para realizar um tratamento de entrada e retorno de texto)
        {
            se(t.caixa_alta(texto) == estado[i][0])
            {
            	limpa()
            	escreva(texto, " corresponde a ", estado[i][1], ".") 
            	achou = verdadeiro
            	pare
            }
            senao se(t.caixa_alta(texto) == (t.caixa_alta(estado[i][1])))
            {
            	limpa()
            	escreva(texto, " corresponde a ", estado[i][0], ".")
            	achou = verdadeiro
            	pare
            }
            senao se(t.caixa_alta(texto) == t.caixa_alta(estado[i][2]))
            {
            	limpa()
            	escreva(texto, " corresponde a ", estado[i][0], ".")
            	achou = verdadeiro
            	pare
            }
        }
        
        se (nao achou)
        {
        	limpa()
          escreva("Estado não encontrado!!!")
          u.aguarde(500)
    	   }

    	   escreva("\n\nPressione Enter para retornar ao menu...")
	   leia(pausa)
    }

    funcao numero_extenso()
    {
    		cadeia pausa
    		cadeia unidade[] = {"Zero", "Um", "Dois", "Três", "Quatro", "Cinco", "Seis", "Sete", "Oito", "Nove", "Dez", "Onze", "Doze", "Treze", "Catorze", "Quinze", "Dezesseis", "Dezessete", "Dezoito", "Dezenove"}
		cadeia dezena[] = {"", "", "Vinte", "Trinta", "Quarenta", "Cinquenta", "Sessenta", "Setenta", "Oitenta", "Noventa"}
		cadeia centena[] = {"", "Cento", "Duzentos", "Trezentos", "Quatrocentos", "Quinhentos", "Seiscentos", "Setecentos", "Oitocentos", "Novecentos"}
		
		inteiro n, ne, nd, nc, resto
		cadeia extenso = ""
		
		limpa()
		escreva("Informe um número: ")
		leia(n)

		se(n < 0 ou n > 1000)
		{
			escreva("\n\n *** Número fora da faixa ***")
		}

		senao se (n < 20) // 0 - 19
		{
			extenso = unidade[n]
		}

		senao se (n < 100) // 20 - 99
		{
			ne = n / 10
			nd = n % 10
			
			extenso = dezena[ne]

			se(nd > 0)
			{
				extenso += " e " + unidade[nd]
			}
		}

		senao se (n == 100) // 100
		{
			extenso = "Cem"
		}
		
		senao se (n < 1000) // 101 - 999
		{
			nc = n / 100
			resto = n % 100

			extenso = centena[nc]

			se(resto > 0)
			{
				extenso += " e "

				se(resto < 20)
				{
					extenso += unidade[resto]
				}

				senao
				{
					ne = resto / 10
					nd = resto % 10

					extenso += dezena[ne]

					se(nd > 0)
					{
						extenso += " e " + unidade[nd]
					}
				}
			}
		}

		senao // 1000
		{
			extenso = "Mil"
		}
		
		escreva("\nNúmero por extenso: ", extenso)

		escreva("\n\nPressione Enter para retornar ao menu...")
		leia(pausa)	
    }
    
    funcao sorteia_nome()
    {
        	cadeia nome[5]
		cadeia nome_sorteado[5]
		inteiro n
		logico repetido

		limpa()

		para(inteiro i = 0; i < 5; i++)
		{
			faca
			{
				escreva("Informe o ", i + 1, "º nome: ")
				leia(nome[i])
				
				repetido = falso

				para(inteiro j = 0; j < i; j++)
				{
					se(nome[i] == nome[j])
					{
						repetido = verdadeiro
					}
				}

				se(repetido == verdadeiro)
				{
					escreva("\n!!! ERRO: Não repita nomes na entrada!")
					u.aguarde(1500)
					
					limpa()
					para(inteiro j = 0; j < i; j++)
					{
						escreva("Informe o ", j+1, "° nome: ", nome[j], "\n")
					}
				}

			} enquanto(repetido == verdadeiro)
		}

		escreva("\n\n======== NOMES SORTEADOS ========\n\n")

		para(inteiro i = 0; i < 5; i++)
		{
			faca
			{
				n = u.sorteia(0, 4)
				repetido = falso

				para(inteiro j = 0; j < i; j++)
				{
					se(nome_sorteado[j] == nome[n])
					{
						repetido = verdadeiro
					}
				}

			} enquanto(repetido == verdadeiro)

			nome_sorteado[i] = nome[n]
		}

		
		para(inteiro i = 0; i < 5; i++)
		{
			escreva(i + 1, "º nome sorteado: ", nome_sorteado[i], "\n")
			u.aguarde(500)
		}

		escreva("\n=================================")

        escreva("\n\nPressione ENTER para voltar...")
        cadeia pausa
        leia(pausa)
    }
	
    funcao sorteia_duplas()
	{
		cadeia nome[10]
		cadeia dupla[5][2]

		inteiro n
		logico repetido

		limpa() 

		para(inteiro i = 0; i < 10; i++)
		{
			faca
			{
				escreva("Informe o ", i+1, "° nome: ")
				leia(nome[i])
				
				repetido = falso

				para(inteiro j = 0; j < i; j++)
				{
					se(nome[i] == nome[j])
					{
						repetido = verdadeiro
					}
				}

				se(repetido == verdadeiro)
				{
					escreva("\n!!! ERRO: Não repita nomes na entrada!")
					u.aguarde(1500)
					
					limpa()
					para(inteiro j = 0; j < i; j++)
					{
						escreva("Informe o ", j+1, "° nome: ", nome[j], "\n")
					}
				}

			} enquanto(repetido == verdadeiro)
		}

		para(inteiro i = 0; i < 5; i++)
		{
			para(inteiro j = 0; j < 2; j++)
			{
				faca
				{
					n = u.sorteia(0, 9)
					repetido = falso
				 
					para(inteiro l = 0; l < 5; l++)
					{
						para(inteiro c = 0; c < 2; c++)
						{
							se(dupla[l][c] == nome[n])
							{
								repetido = verdadeiro
							}
						}
					}

				} enquanto(repetido == verdadeiro)

				dupla[i][j] = nome[n]
			}
		}

		limpa()
		
		escreva("\n===== DUPLAS SORTEADAS: =====\n")

		para(inteiro i = 0; i < 5; i++)
		{
			escreva("Dupla ", i+1, ": ", dupla[i][0], " e ", dupla[i][1], "\n")
			u.aguarde(400)
		}
		escreva("\n=============================")

		escreva("\n\nPressione ENTER para voltar...")
		cadeia pausa
		leia(pausa)
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 353; 
 * @DOBRAMENTO-CODIGO = [69, 137, 202, 317, 322, 280, 441];
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */