*******************************************
* PROGRAMA BASICO DA APOSTILA DE CLIPPER  *
* AUTOR: GUSTAVO SCHMIDT LUCAS            *
* DATA: FEVEREIRO DE 2011                 *
* MODULO ALTERACAO DE DADOS               *
*******************************************

* rat_off()
SAVE SCREEN TO TELA8

CONEXAO()

SET COLOR TO W+/BG
@ 02,02,20,77 BOX(BORDA)
SOMBRA(02,02,20,77)
* rat_on()

DO WHILE .T.
  VCODIGO := 0
  VFIM    := SPACE(01)
  @ 05,06 SAY "C‡DIGO......: " GET VCODIGO PICT "999" 
  READ

  IF LASTKEY() = 27 .OR. VCODIGO = 0
    EXIT
  ENDIF

  SEEK VCODIGO
  IF .NOT. FOUND()
    @ 19,32 SAY "ESTE C‡DIGO N«O FOI CADASTRADO" 
    INKEY(0)
    @ 19,32 SAY SPACE(30)
    LOOP
  ENDIF
  @ 07,06 SAY "DIA.........: " GET DIA    PICT "@!"
  @ 09,06 SAY "HORA........: " GET HORA   PICT "@!"
  @ 11,06 SAY "COMPROMISSO.: " GET COMPRO PICT "@!"
  @ 15,48 SAY "CONTINUAR? [S/N] " GET VFIM PICT "@!" VALID(VFIM$"SN")
  READ
  IF VFIM = "S"
    LOOP
  ELSE
    EXIT
  ENDIF
ENDDO

* rat_off()
RESTORE SCREEN FROM TELA8
* rat_on()
RETURN
