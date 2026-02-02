swap:
    subi $sp, $sp, 12        # Ajuste la pile pour faire de la place pour 3 éléments (12 octets)
    sw   $s2, 8($sp)         # Sauvegarde le registre $s2 dans la pile
    sw   $s1, 4($sp)         # Sauvegarde le registre $s1 dans la pile
    sw   $s0, 0($sp)         # Sauvegarde le registre $s0 dans la pile

    # Calcul de l'adresse de v[k] (suppose que $a0 = adresse de v, $a1 = k)
    add  $s1, $a1, $a1       # $s1 = k * 2
    add  $s1, $s1, $s1       # $s1 = k * 4
    add  $s1, $a0, $s1       # $s1 = adresse de v[k] (v + k*4)

    # Échange des valeurs v[k] et v[k+1]
    lw   $s0, 0($s1)         # $s0 = v[k]
    lw   $s2, 4($s1)         # $s2 = v[k+1]
    sw   $s2, 0($s1)         # v[k] = $s2 (v[k+1])
    sw   $s0, 4($s1)         # v[k+1] = $s0 (v[k])

    # Restauration des registres
    lw   $s0, 0($sp)         # Restaure $s0 depuis la pile
    lw   $s1, 4($sp)         # Restaure $s1 depuis la pile
    lw   $s2, 8($sp)         # Restaure $s2 depuis la pile
    addi $sp, $sp, 12        # Réajuste le pointeur de pile

    jr   $ra                 # Retourne à l'adresse d'appel
