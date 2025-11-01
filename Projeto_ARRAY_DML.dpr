program Projeto_ARRAY_DML;

uses
  Vcl.Forms,
  uFormMain in 'src\uFormMain.pas' {FormMain},
  uDM in 'src\uDM.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
