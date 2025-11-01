unit uFormMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.StdCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TFormMain = class(TForm)
    PanelMenu: TPanel;
    PageControlProdutos: TPageControl;
    ButtonInserirARRAY_DML: TButton;
    ButtonInserirNormal: TButton;
    ButtonMostrarProdutos: TButton;
    DBGridProdutos: TDBGrid;
    DataSourceProdutos: TDataSource;
    v: TButton;
    procedure ButtonMostrarProdutosClick(Sender: TObject);
    procedure ButtonInserirNormalClick(Sender: TObject);
    procedure vClick(Sender: TObject);
    procedure ButtonInserirARRAY_DMLClick(Sender: TObject);
  private
    procedure AdicionaProdutos;
    procedure CarregaProdutos;
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;

implementation

{$R *.dfm}

uses uDM;

procedure TFormMain.AdicionaProdutos;
var
  Lista: TStringList;
  Linha: string;
  I: integer;
begin
  Lista := TStringList.Create;
  try
    Lista.LoadFromFile('C:\Users\Levi\OneDrive\Área de Trabalho\DEV\Delphi\MY_PROJECTS\Sistema_Array_DML\docs\produtos_inserts.txt', TEncoding.UTF8);

    DM.FDConnection.StartTransaction;
    try
      with DM.FDQueryProdutosRequest do
      begin

        for I:=0 to Lista.Count-1 do
        begin
          Linha := Trim(Lista[I]);
          if Linha='' then
            Continue;
              
          Close;
          SQL.Text := Linha;
          ExecSQL;
        
        end;        
      end;

      DM.FDConnection.Commit;
      ShowMessage('Produtos incluidos com sucesso!');    
    except
      on E:Exception do
      begin
        DM.FDConnection.Rollback;
        ShowMessage('Houve um erro... Erro: '+E.Message);
      end;
    end;
  finally
    Lista.Free;
  end;  
end;

procedure TFormMain.CarregaProdutos;
begin
  try
    with DM.FDQueryProdutosGET do
    begin
      Close;
      SQL.Text := 'SELECT * FROM PRODUTOS ORDER BY ID';
      Open;
    end;
    DataSourceProdutos.DataSet := DM.FDQueryProdutosGET;
    DBGridProdutos.DataSource  := DataSourceProdutos;
  except
    on E:Exception do
      ShowMessage('Houve um erro... Erro: '+E.Message);
  end;
end;

procedure TFormMain.vClick(Sender: TObject);
begin
  try
    with DM.FDQueryProdutosRequest do
    begin
      Close;
      SQL.Text := 'DELETE FROM PRODUTOS_COPIA ';
      ExecSQL;
      Close;
      SQL.Text := 'ALTER TABLE PRODUTOS_COPIA ALTER COLUMN ID RESTART WITH 0';
      ExecSQL;
    end;
    ShowMessage('Copia apagada com sucesso!');
  except
    on E:Exception do
      ShowMessage('Houve um erro... Erro: '+E.Message);
  end;
end;

procedure TFormMain.ButtonInserirARRAY_DMLClick(Sender: TObject);
var
  I: Integer;
begin

  DM.FDQueryProdutosRequestARRAY.Close;
  DM.FDQueryProdutosRequestARRAY.SQL.Text := 'INSERT INTO PRODUTOS_COPIA (NOME, VALOR_UNITARIO) '+
                                             'VALUES (:NOME, :VALOR_UNITARIO) ';
  DM.FDConnection.StartTransaction;
  try

    DM.FDQueryProdutosGET.Last;  // se não for até o último (carregar todos os registros), não funciona
    DM.FDQueryProdutosRequestARRAY.Params.ArraySize := DM.FDQueryProdutosGET.RecordCount; // define o tamanho do array

    with DM.FDQueryProdutosGET do
    begin
      First;
      I := 0;
      while not Eof do
      begin
        DM.FDQueryProdutosRequestARRAY.ParamByName('NOME').AsStrings[I]          := FieldByName('NOME').AsString;
        DM.FDQueryProdutosRequestARRAY.ParamByName('VALOR_UNITARIO').AsFloats[I] := FieldByName('VALOR_UNITARIO').AsFloat;
        Inc(I);
        Next;
      end;
    end;

    DM.FDQueryProdutosRequestARRAY.Execute(DM.FDQueryProdutosGET.RecordCount); // esse é o s ExecSQL

    DM.FDConnection.Commit;
    ShowMessage('Produtos copiados com sucesso!');
  except
    on E:Exception do
    begin
      DM.FDConnection.Rollback;
      ShowMessage('Houve um erro... Erro: '+E.Message);
    end;
  end;
end;

procedure TFormMain.ButtonInserirNormalClick(Sender: TObject);
begin
  DM.FDConnection.StartTransaction;
  try
    with DM.FDQueryProdutosGET do
    begin
      First;
      while not Eof do
      begin
        DM.FDQueryProdutosRequest.Close;
        DM.FDQueryProdutosRequest.SQL.Text := 'INSERT INTO PRODUTOS_COPIA (NOME, VALOR_UNITARIO) '+
                                              'VALUES (:NOME, :VALOR_UNITARIO) ';
        DM.FDQueryProdutosRequest.ParamByName('NOME').AsString := FieldByName('NOME').AsString;
        DM.FDQueryProdutosRequest.ParamByName('VALOR_UNITARIO').AsFloat := FieldByName('VALOR_UNITARIO').AsFloat;
        DM.FDQueryProdutosRequest.ExecSQL;
        Next;
      end;
    end;
    DM.FDConnection.Commit;
    ShowMessage('Produtos copiados com sucesso!');
  except
    on E:Exception do
    begin
      DM.FDConnection.Rollback;
      ShowMessage('Houve um erro... Erro: '+E.Message);
    end;
  end;
end;

procedure TFormMain.ButtonMostrarProdutosClick(Sender: TObject);
begin
  CarregaProdutos;
end;


end.
