object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = 'FormMain'
  ClientHeight = 572
  ClientWidth = 509
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object PanelMenu: TPanel
    Left = 0
    Top = 0
    Width = 509
    Height = 49
    Align = alTop
    TabOrder = 0
    object ButtonInserirARRAY_DML: TButton
      Left = 225
      Top = 1
      Width = 112
      Height = 47
      Align = alLeft
      Caption = 'Inserir ARRAY DML'
      TabOrder = 2
      OnClick = ButtonInserirARRAY_DMLClick
    end
    object ButtonInserirNormal: TButton
      Left = 113
      Top = 1
      Width = 112
      Height = 47
      Align = alLeft
      Caption = 'Inserir Normal'
      TabOrder = 1
      OnClick = ButtonInserirNormalClick
    end
    object ButtonMostrarProdutos: TButton
      Left = 1
      Top = 1
      Width = 112
      Height = 47
      Align = alLeft
      Caption = 'Mostrar Produtos'
      TabOrder = 0
      OnClick = ButtonMostrarProdutosClick
    end
    object v: TButton
      Left = 337
      Top = 1
      Width = 112
      Height = 47
      Align = alLeft
      Caption = 'LimparCopia'
      TabOrder = 3
      OnClick = vClick
    end
  end
  object PageControlProdutos: TPageControl
    Left = 0
    Top = 49
    Width = 509
    Height = 523
    Align = alClient
    TabOrder = 1
  end
  object DBGridProdutos: TDBGrid
    Left = 0
    Top = 49
    Width = 509
    Height = 523
    Align = alClient
    DataSource = DataSourceProdutos
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOME'
        Width = 198
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR_UNITARIO'
        Visible = True
      end>
  end
  object DataSourceProdutos: TDataSource
    Left = 136
    Top = 56
  end
end
