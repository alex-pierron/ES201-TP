
# Supposons que :
# $s5 = k (variable de contrôle du switch)
# $s0 = f (résultat de l'opération)
# $s1 = g, $s2 = h, $s3 = i, $s4 = j

# Solution 1: if-then-else imbriqués

    beq  $s5, $zero, CASE0   # Si k == 0, aller à CASE0
    addiu $t2, $zero, 1       # $t2 = 1
    beq  $s5, $t2, CASE1      # Si k == 1, aller à CASE1
    addiu $t2, $zero, 2       # $t2 = 2
    beq  $s5, $t2, CASE2      # Si k == 2, aller à CASE2
    addiu $t2, $zero, 3       # $t2 = 3
    beq  $s5, $t2, CASE3      # Si k == 3, aller à CASE3
    j    EXIT                 # Si k < 0 ou k > 3, aller à EXIT (cas par défaut)

CASE0:
    add  $s0, $s3, $s4       # f = i + j
    j    EXIT                 # Fin du cas, aller à EXIT

CASE1:
    add  $s0, $s1, $s2       # f = g + h
    j    EXIT                 # Fin du cas, aller à EXIT

CASE2:
    sub  $s0, $s1, $s2       # f = g - h
    j    EXIT                 # Fin du cas, aller à EXIT

CASE3:
    sub  $s0, $s3, $s4       # f = i - j
    j    EXIT                 # Fin du cas, aller à EXIT

EXIT:
    # Fin de la structure switch


# Solution 2: approche par indexation de table

# Vérification des cas invalides (k < 0 ou k > 3)
    slt  $t3, $s5, $zero      # $t3 = 1 si k < 0
    bne  $t3, $zero, EXIT     # Si k < 0, aller à EXIT
    slti $t3, $s5, 4          # $t3 = 1 si k < 4
    beq  $t3, $zero, EXIT     # Si k >= 4, aller à EXIT

    # Calcul de l'adresse de saut : JumpTable[k]
    add  $t1, $s5, $s5        # $t1 = 2 * k
    add  $t1, $t1, $t1        # $t1 = 4 * k
    add  $t1, $t1, $t4        # $t1 = adresse de JumpTable[k]
    lw   $t0, 0($t1)           # $t0 = JumpTable[k] (adresse de la case à exécuter)
    jr   $t0                   # Sauter à l'adresse stockée dans $t0

# Début de la JumpTable (les adresses des cases doivent être stockées dans un tableau en mémoire)
CASE0:
    add  $s0, $s3, $s4        # f = i + j
    j    EXIT                  # Fin du cas, aller à EXIT

CASE1:
    add  $s0, $s1, $s2        # f = g + h
    j    EXIT                  # Fin du cas, aller à EXIT

CASE2:
    sub  $s0, $s1, $s2        # f = g - h
    j    EXIT                  # Fin du cas, aller à EXIT

CASE3:
    sub  $s0, $s3, $s4        # f = i - j
    j    EXIT                  # Fin du cas, aller à EXIT

EXIT:
    # Fin de la structure switch
