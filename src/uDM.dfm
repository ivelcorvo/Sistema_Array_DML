object DM: TDM
  Height = 480
  Width = 640
  object FDConnection: TFDConnection
    Params.Strings = (
      
        'Database=C:\Users\Levi\OneDrive\'#193'rea de Trabalho\DEV\Delphi\MY_P' +
        'ROJECTS\Sistema_Array_DML\db\DB_PROJETO_ARRAY_DML.FDB'
      'User_Name=SYSDBA'
      'Password=Ayla0311'
      'DriverID=FB')
    Connected = True
    Left = 80
    Top = 32
  end
  object FDQueryProdutosGET: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * FROM PRODUTOS ORDER BY ID')
    Left = 80
    Top = 112
  end
  object FDQueryProdutosRequest: TFDQuery
    Connection = FDConnection
    Left = 80
    Top = 192
  end
  object FDQueryProdutosRequestARRAY: TFDQuery
    Connection = FDConnection
    Left = 80
    Top = 272
  end
  object FBDriverLink: TFDPhysFBDriverLink
    Left = 448
    Top = 40
  end
  object WaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 448
    Top = 120
  end
end
