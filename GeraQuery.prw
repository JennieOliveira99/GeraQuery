#Include "Protheus.ch"

/*/{Protheus.doc} GERAQRY
    Tela de cadastro de consultas SQL (tabela ZZQ), com a opção
    "Exportar" em Outras Ações.
    @type  User Function
    @author Jennyfer Alvim Oliveira
    @since 29/12/2026
    @version 1.0
    @return Nil, sem retorno
    @example
    U_GERAQRY()
    @see U_ExpQuery
/*/
User Function GERAQRY
    Local aRota := {}
    AAdd(aRota,{"Exportar", "U_ExpQuery", 0, 6})

    AxCadastro("ZZQ","Gera Query", , , aRota)
Return

User Function ExpQuery()
    Local aArea := FWGetArea()
    Local cQuery  := AllTrim(ZZQ->ZZQ_QUERY)
    Local cAlias := getNextAlias() //
    Local oExcel
    Local aRow
    Local nX
    Local cAba     := "Aba 1 Teste"
    Local cArquivo := GetTempPath()+'teste1.xml'
    Local cTabela := "Tabela Gera Query"


    //cQuery := AllTrim(ZZQ->ZZQ_QUERY)

    // trava simples
    If Upper(Left(cQuery, 6)) != "SELECT"
        MsgStop("Somente SELECT é permitido.")
        Return
    EndIf

    //utilizando a função TCGenQry
    DbUseArea(.T., "TOPCONN", TCGenQry(, , cQuery), cAlias, .F., .T.)
    //TCGenQry = prepara a query
    //DbUseArea = executar a query
    //"ZZQ_QUERY" = atribuir ao alias ZZQ_QUERY

    //MsgInfo(cQuery, "Query cadastrada") // teste query: RETORNOU A QUERY

    //Criando o objeto que irá gerar o conteudo do excel
    oExcel :=  FWMsExcelEx():New()
    oExcel:AddWorkSheet(cAba)
    oExcel:AddTable(cAba,cTabela)

    //criando colunas
    For nX := 1 To (cAlias)->(FCount())
        oExcel:AddColumn(cAba, cTabela, (cAlias)->(FieldName(nX)), 1, 1)
    Next nX

    //criando linhas enquanto nao for o fim da query
    While ! (cAlias)->(EOF())
        aRow := {}
        For nX := 1 To (cAlias)->(FCount())
            AAdd(aRow,(cAlias)->(FieldGet(nX)))
        Next nX
        oExcel:AddRow(cAba, cTabela, aRow)
        (cAlias)->(DbSkip())
    EndDo

    (cAlias)->(DbCloseArea())

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)
    oExcel:DeActivate()

    ShellExecute("open", cArquivo, "", "", 1)

    FWRestArea(aArea)
Return
