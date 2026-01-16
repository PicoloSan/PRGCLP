*******************************************
* PROGRAMA BASICO DA APOSTILA DE CLIPPER  *
* AUTOR: GUSTAVO SCHMIDT LUCAS            *
* DATA: FEVEREIRO DE 2011                 *
* MODULO PRINCIPAL                        *
*******************************************

PROCEDURE main()

REQUEST HB_LANG_PT
REQUEST HB_CODEPAGE_PT850
HB_CDPSELECT("PT850")

* REQUEST HB_CODEPAGE_PTISO
* HB_CDPSELECT("PTISO")

* REQUEST HB_LANG_PT
* REQUEST HB_CODEPAGE_UTF8
* HB_LANGSELECT('PT')
* HB_CDPSELECT("UTF8") 
** or: HB_SETCODEPAGE( "UTF8" )	 


PUBLIC BORDA := "…Õª∫ºÕ»∫ "         ,;
       FUNDO := "∞∞∞∞∞∞∞∞∞"         ,;
       COR1  := "W/B+,W+/R,,,N/I"

* OL_AutoYield( .T. )

CLEAR SCREEN
SET PROCEDURE TO funcoes
SET MESSAGE TO 24
SET DATE TO BRITISH
SET WRAP ON

SET COLOR TO B+/B
@ 1,0,23,79 BOX(FUNDO)

* rat_on()
OP = 1
DO WHILE .T.
  SETCOLOR(COR1)
  SET COLOR TO N/I
  @ 0,00 PROMPT " INCLUS«O "  MESSAGE RODAPE("Inclus∆o de Dados")
  @ 0,10 PROMPT " CONSULTA "  MESSAGE RODAPE("Consulta de Dados")
  @ 0,20 PROMPT " ALTERAÄ«O " MESSAGE RODAPE("Alteraá∆o de Dados")
  @ 0,31 PROMPT " EXCLUS«O "  MESSAGE RODAPE("Exclus∆o de Dados")
  @ 0,41 PROMPT " RELAT‡RIO " MESSAGE RODAPE("Impress∆o do Relat¢rio")
  @ 0,52 PROMPT " GRID "      MESSAGE RODAPE("Consulta de Dados com Grid")
  @ 0,58 PROMPT " FINALIZA "  MESSAGE RODAPE("Encerrar o Sistema")
  @ 0,68 SAY SPACE(12)
  MENU TO OP
  DO CASE
    CASE OP=1
      prog6()
    CASE OP=2
      prog7()
    CASE OP=3
      prog8()
    CASE OP=4
      prog9()
    CASE OP=5
      prog10()
    CASE OP=6
      prog11()
    CASE OP=7
      CLEAR SCREEN
      * rat_off()
      QUIT
  ENDCASE
ENDDO
  
RETURN
