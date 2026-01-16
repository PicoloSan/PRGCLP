*******************************************
* PROGRAMA BASICO DA APOSTILA DE CLIPPER  *
* AUTOR: GUSTAVO SCHMIDT LUCAS            *
* DATA: FEVEREIRO DE 2011                 *
* MODULO FUNCOES E PROCEDIMENTOS          *
*******************************************

PROCEDURE CONEXAO()
  SELECT 1
  USE agenda
  IF .NOT. FILE("indcod.ntx")
    INDEX ON CODIGO TO indcod
  ELSE
    SET INDEX TO indcod
  ENDIF
  USE agenda INDEX indcod
  SET ORDER TO 1
RETURN

FUNCTION RODAPE()
PARAMETERS CMENSAGEM
  DDATA     := DATE()
  CDATA     := TRANSFORM(DDATA, "D")
  NTAMANHO1 := LEN(CMENSAGEM)
  NTAMANHO1 := 80 - NTAMANHO1
  NTAMANHO2 := LEN(CDATA)
  NTAMANHO2 := NTAMANHO1 - NTAMANHO2 - 4
  CESPACOS  := SPACE(NTAMANHO2)
  CRODAPE   := " "+CMENSAGEM+CESPACOS+"³ "+CDATA+" "
RETURN CRODAPE

PROCEDURE SOMBRA()
PARAMETERS reli,reci,relf,recf
  PRIVATE i, resbv, resbh, reh, rev
  resbh=SAVESCREEN(relf+1,reci+2,relf+1,recf+2)
  resbv=SAVESCREEN(reli+1,recf+1,relf,recf+2)
  reh=(recf-reci+1)*2
  rev=(relf-reli)*4
  FOR i=2 TO MAX(reh,rev) STEP 2
    resbh=IIF(reh>=i,STUFF(resbh,i,1,CHR(4)),resbh)
    resbv=IIF(rev>=i,STUFF(resbv,i,1,CHR(4)),resbv)
  NEXT
  RESTSCREEN(relf+1,reci+2,relf+1,recf+2,resbh)
  RESTSCREEN(reli+1,recf+1,relf,recf+2,resbv)
  @ reli,reci,relf,recf BOX(BORDA)
RETURN
