# Initialisation des registres
andi  $s1, $s1, 0      # sum = 0
andi  $s2, $s2, 0      # i = 0
addi  $s3, $zero, 500  # j = 500
andi  $s4, $s4, 0      # k = 0
addi  $s5, $zero, 1000 # Limite supérieure de la 1ère boucle (i < 1000)
andi  $s6, $s6, 0      # Limite inférieure de la 2ème boucle (j > 0)
addi  $s7, $zero, 300  # Limite supérieure de la 3ème boucle (k < 300)

# Début des boucles
Loop1:
    # 2ème boucle (j)
    Loop2:
        # 3ème boucle (k)
        Loop3:
            add  $s1, $s1, $s2  # sum += i
            add  $s1, $s1, $s3  # sum += j
            add  $s1, $s1, $s4  # sum += k
            addi $s4, $s4, 10   # k += 10
            bne  $s4, $s7, Loop3 # Si (k < 300), retourner à Loop3

        # Réinitialisation de k et décrémentation de j
        andi $s4, $s4, 0       # k = 0
        subi $s3, $s3, 1       # j--
        bne  $s3, $s6, Loop2    # Si (j > 0), retourner à Loop2

    # Réinitialisation de j et incrémentation de i
    addi $s3, $zero, 500      # j = 500
    addi $s2, $s2, 1          # i++
    bne  $s2, $s5, Loop1      # Si (i < 1000), retourner à Loop1

# Fin du programme
Exit:
