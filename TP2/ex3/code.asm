leaf_example:
    subi $sp, $sp, 12        # Ajuste la pile pour faire de la place pour 3 éléments (12 octets)
    sw   $s2, 8($sp)         # Sauvegarde le registre $s2 dans la pile
    sw   $s1, 4($sp)         # Sauvegarde le registre $s1 dans la pile
    sw   $s0, 0($sp)         # Sauvegarde le registre $s0 dans la pile

    # Calculs
    add  $s2, $a0, $a1       # $s2 = g + h (supposons que $a0 = g, $a1 = h)
    add  $s1, $a2, $a3       # $s1 = i + j (supposons que $a2 = i, $a3 = j)
    sub  $s0, $s2, $s1       # f = (g + h) - (i + j)

    # Résultat retourné dans $v0
    add  $v0, $s0, $zero     # $v0 = f (valeur de retour)

    # Restauration des registres
    lw   $s0, 0($sp)         # Restaure $s0 depuis la pile
    lw   $s1, 4($sp)         # Restaure $s1 depuis la pile
    lw   $s2, 8($sp)         # Restaure $s2 depuis la pile
    addi $sp, $sp, 12        # Réajuste le pointeur de pile

    jr   $ra                 # Retourne à l'adresse d'appel (fin de la procédure)
