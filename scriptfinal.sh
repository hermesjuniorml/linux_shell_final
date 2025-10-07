#!/bin/bash

ex1(){
	echo "Hello World!"
}

ex2(){
	local nome
	echo "Insira seu nome: "
	read nome
	echo "Bem vindo, feliz em te ver $nome"
}

ex3(){
	local num
	echo "Digite um número"
	read num
	if [ "$num" -eq "0" ]; then
		echo "$num é zero!"
	elif [ "$num" -lt "0" ]; then
		echo "$num é negativo"
	elif [ "$num" -gt "0" ]; then
		echo "$num é positivo"
	fi		
}

ex4(){
	local qtd
	echo "Digite o número de logs que deseja"
	read qtd
	if [[ "$qtd" -lt "1" ]]; then
		echo "Valor inserido para os logs precisa ser pelo menos 1"
		exit
	fi
	for i in $(seq 1 $qtd); do
		echo "Criando arquivo de log: log_$i"
		touch log_$i.txt
	done
}

ex5(){
	local tmp_name
	echo "Iniciando alteração de nomes de .txt para .log"
	files=$(find $pwd log_*.txt)
	for i in $files; do
		tmp_name=$(echo $i | sed 's/.txt/.log/g')
		mv $i $tmp_name
		echo "Renamed $i to $tmp_name"
	done
}

ex6(){
	local mult
	echo "Insira um número para ver a tabuada:"
	read mult

	for i in {1..10};do
		echo "$mult x $i = $(( $i * $mult))"
	done
}

ex7(){
	local caminho
	read -p "Insira o caminho que deseja verificar: " caminho


	if [ ! -e "$caminho" ]; then
		echo "Erro: O caminho '$caminho' não existe."
    		exit 1
	fi


	if [ -f "$caminho" ]; then
    		tipo="Arquivo"
	elif [ -d "$caminho" ]; then
    		tipo="Diretório"
	else
    		tipo="Outro tipo (como link, dispositivo, etc)"
	fi

	permissoes=$(ls -ld "$caminho" | awk '{print $1}')

	echo "Tipo: $tipo"
	echo "Permissões: $permissoes"
}

ex8(){
	local caminho=$1

	if [ ! -e "$caminho" ]; then
		echo "Erro: O caminho '$caminho' não existe."
    		exit 1
	fi


	if [ -f "$caminho" ]; then
    		tipo="Arquivo"
	elif [ -d "$caminho" ]; then
    		tipo="Diretório"
	else
    		tipo="Outro tipo (como link, dispositivo, etc)"
	fi

	permissoes=$(ls -ld "$caminho" | awk '{print $1}')

	echo "Tipo: $tipo"
	echo "Permissões: $permissoes"
}

ex9(){
	local numero=$RANDOM
	local input=98172381829379817219123
	echo "Jogo da adivinhação"
	while [[ $numero -ne $input ]];do
		read -p "Digite um número: " input
		if [[ $numero -eq $input ]]; then
			echo "GANHOU PARABÉNS"
			exit
		elif [[ $numero -gt $input ]]; then
			echo "O número é maior que $input"

		elif [[ $numero -lt $input ]]; then
			echo "O número é menor que $input"
		fi
		
	done
}

ex10(){
	local num
	num=$(ps -aux | wc --lines)
	local final_num
	final_num=$(( $num - 2 ))
	echo "Existem $final_num processos em execução"
}

ex1
ex2
ex3
ex4
ex5
ex6
ex7
ex8 /home/$USER
ex9
ex10
