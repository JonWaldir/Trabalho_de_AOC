.data
	msg1:        .asciiz "Digite um numero (1 < numero <= 50000) : "
	msg_antes:   .asciiz "\nO numero primo antes : "
	msg_depois:  .asciiz "\nO numero primo depois: "
	nenhum:      .asciiz "\nNao existe primo antes! "
	
.text
main:
loop:
	# Solicita o número
	li $v0 4
	la $a0 msg1
	syscall
	
	# Lê o número
	li $v0 5
	syscall
	move $t0 $v0                # $t0 guarda o número digitado
	
	# Valida o intervalo
	ble $t0 1 loop
	bgt $t0 50000 loop
	
	
	sub $t1 $t0 1            # t1 recebe o número digitado menos 1
loop_antes:
	beq $t1 1 sem_primo_antes  # se o t1 for igual a 1 ele nao é primo , ou sseja, sem primo antes
	li $t3 2                    # Contador i = 2
loop_valida_antes:
	#o contador ira ate o t1 e fazer a divisao
	#tipo um for no python
	beq $t3 $t1 fim_primo      
	
	rem $t4 $t1 $t3            # $t4 = resto da divisão de t1 / t3
	beq $t4 0 numero_antes_naoprimo # Se dividiu por alguém no caminho, não é primo
	
	add $t3 $t3 1             # i++
	j loop_valida_antes

numero_antes_naoprimo: 
	addi $t1, $t1, -1            #  Tenta outro numero antes
	j loop_antes
	
sem_primo_antes:
	li $t1 -1     
	j fim_primo              # caso nao exista numero primo antes 
				    #obs: so vai ocorrer se ele digitar 2 

fim_primo: 
	# --- BUSCA PRIMO DEPOIS ---
	add $t2 $t0 1            # $t2 começa testando o número logo depois
loop_depois:
	li $t3 2                    # Contador i = 2
loop_valida_depois:
	# Se o contador i chegar no próprio número ($t2), ele é primo
	beq $t3 $t2 fim_depois     
	
	rem $t4 $t2 $t3            # $t4 = resto da divisão
	beq $t4  0 numero_depois_naoprimo # Se dividiu por alguém no caminho, não é primo
	
	add $t3 $t3 1             # i++
	j loop_valida_depois         # Volta pro seu próprio loop

numero_depois_naoprimo: 
	add $t2 $t2 1            # Rejeitado! Tenta o próximo número acima
	j loop_depois
	
fim_depois:
	# --- EXIBIÇÃO DOS RESULTADOS ---
	bne $t1 -1, exibe_antes
    
	li $v0 4
	la $a0 nenhum
	syscall
	j print_depois

exibe_antes:
	li $v0 4
	la $a0 msg_antes
	syscall
	
	li $v0 1
	add $a0 $t1 0
	syscall

print_depois:
	li $v0 4
	la $a0 msg_depois
	syscall
	
	li $v0 1
	add $a0 $t2 0
	syscall
	
	li $v0, 10
	syscall
	
	