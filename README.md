# Gera Query (Protheus / AdvPL)
 
<p align="center">
  <img src="https://img.shields.io/static/v1?label=STATUS&message=EM%20DESENVOLVIMENTO&color=green&style=for-the-badge" alt="Status: em desenvolvimento"/>
  <img src="https://img.shields.io/static/v1?label=LINGUAGEM&message=ADVPL&color=blue&style=for-the-badge" alt="Linguagem: AdvPL"/>
  <img src="https://img.shields.io/static/v1?label=ERP&message=PROTHEUS&color=informational&style=for-the-badge" alt="ERP: Protheus"/>
</p>
 
Rotina para cadastrar consultas SQL no Protheus e exportar o resultado para Excel.
 
Projeto de estudo: uso em ambiente de testes.
 
## Funcionalidades
 
- Cadastro de consultas com `AxCadastro`
- Exportação por **Outras Ações > Exportar**
- Geração de planilha XML com `FWMsExcelEx`
 
## Tabela ZZQ
 
| Campo | Tipo | Tamanho |
| --- | --- | --- |
| ZZQ_FILIAL | Caractere | tamanho da filial |
| ZZQ_CODIGO | Caractere | 6 |
| ZZQ_DESC | Caractere | 60 |
| ZZQ_QUERY | Memo  | 10 |
 
Índice 1: `ZZQ_FILIAL+ZZQ_CODIGO`
 
## Como usar
 
1. Crie a tabela ZZQ no Configurador.
2. Compile o fonte no RPO.
3. Execute `U_GERAQRY`.
4. Cadastre uma consulta, por exemplo:
 
```sql
SELECT A1_COD, A1_NOME FROM SA1010 WHERE D_E_L_E_T_ = ' '
```
 
5. Selecione o registro e clique em **Outras Ações > Exportar**.
 
## Atenção
 
A validação apenas confere se o texto começa com `SELECT`. Ela não garante segurança: restrinja o acesso à rotina.
 
