CREATE VIEW dbo.vwba_transferencia
AS
SELECT dbo.ba_transferencia.IdTransferencia, dbo.ba_transferencia.IdEmpresa_origen, dbo.ba_transferencia.IdCbteCble_origen, dbo.ba_transferencia.IdTipocbte_origen, dbo.ba_transferencia.IdEmpresa_destino, 
                  dbo.ba_transferencia.IdCbteCble_destino, dbo.ba_transferencia.IdTipocbte_destino, dbo.ba_transferencia.IdBanco_destino, dbo.ba_transferencia.IdBanco_origen, dbo.ba_transferencia.tr_observacion, dbo.ba_transferencia.tr_valor, 
                  dbo.ba_transferencia.tr_fecha, dbo.ba_transferencia.tr_estado, dbo.ba_transferencia.IdUsuario, dbo.ba_transferencia.IdUsuario_Anu, dbo.ba_transferencia.Fecha_Transac, dbo.ba_transferencia.FechaAnulacion, 
                  dbo.ba_transferencia.Fecha_UltMod, dbo.ba_transferencia.IdUsuarioUltMod, dbo.ba_transferencia.ip, dbo.ba_transferencia.nom_pc, dbo.ba_transferencia.tr_MotivoAnulacion, dbo.tb_empresa.em_nombre AS NEmpresaOrigen, 
                  tb_empresa_1.em_nombre AS NEmpresaDestino, dbo.ba_Banco_Cuenta.ba_descripcion AS NBancoOrigen, ba_Banco_Cuenta_1.ba_descripcion AS NBancoDestino
FROM     dbo.tb_empresa WITH (nolock) INNER JOIN
                  dbo.ba_transferencia WITH (nolock) ON dbo.tb_empresa.IdEmpresa = dbo.ba_transferencia.IdEmpresa_origen INNER JOIN
                  dbo.ba_Banco_Cuenta WITH (nolock) ON dbo.ba_transferencia.IdEmpresa_origen = dbo.ba_Banco_Cuenta.IdEmpresa AND dbo.ba_transferencia.IdBanco_origen = dbo.ba_Banco_Cuenta.IdBanco INNER JOIN
                  dbo.ba_Banco_Cuenta AS ba_Banco_Cuenta_1 WITH (nolock) ON dbo.ba_transferencia.IdEmpresa_destino = ba_Banco_Cuenta_1.IdEmpresa AND dbo.ba_transferencia.IdBanco_destino = ba_Banco_Cuenta_1.IdBanco INNER JOIN
                  dbo.tb_empresa AS tb_empresa_1 WITH (nolock) ON dbo.ba_transferencia.IdEmpresa_destino = tb_empresa_1.IdEmpresa
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_transferencia';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'     Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
      End
   End
   Begin CriteriaPane = 
      Begin ColumnWidths = 11
         Column = 1440
         Alias = 900
         Table = 1170
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_transferencia';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[6] 2[34] 3) )"
      End
      Begin PaneConfiguration = 1
         NumPanes = 3
         Configuration = "(H (1 [50] 4 [25] 3))"
      End
      Begin PaneConfiguration = 2
         NumPanes = 3
         Configuration = "(H (1 [50] 2 [25] 3))"
      End
      Begin PaneConfiguration = 3
         NumPanes = 3
         Configuration = "(H (4 [30] 2 [40] 3))"
      End
      Begin PaneConfiguration = 4
         NumPanes = 2
         Configuration = "(H (1 [56] 3))"
      End
      Begin PaneConfiguration = 5
         NumPanes = 2
         Configuration = "(H (2 [66] 3))"
      End
      Begin PaneConfiguration = 6
         NumPanes = 2
         Configuration = "(H (4 [50] 3))"
      End
      Begin PaneConfiguration = 7
         NumPanes = 1
         Configuration = "(V (3))"
      End
      Begin PaneConfiguration = 8
         NumPanes = 3
         Configuration = "(H (1[56] 4[18] 2) )"
      End
      Begin PaneConfiguration = 9
         NumPanes = 2
         Configuration = "(H (1 [75] 4))"
      End
      Begin PaneConfiguration = 10
         NumPanes = 2
         Configuration = "(H (1[66] 2) )"
      End
      Begin PaneConfiguration = 11
         NumPanes = 2
         Configuration = "(H (4 [60] 2))"
      End
      Begin PaneConfiguration = 12
         NumPanes = 1
         Configuration = "(H (1) )"
      End
      Begin PaneConfiguration = 13
         NumPanes = 1
         Configuration = "(V (4))"
      End
      Begin PaneConfiguration = 14
         NumPanes = 1
         Configuration = "(V (2))"
      End
      ActivePaneConfig = 0
   End
   Begin DiagramPane = 
      Begin Origin = 
         Top = 0
         Left = 0
      End
      Begin Tables = 
         Begin Table = "tb_empresa"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 305
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ba_transferencia"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ba_Banco_Cuenta"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 338
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ba_Banco_Cuenta_1"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 338
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "tb_empresa_1"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 305
            End
            DisplayFlags = 280
            TopColumn = 0
         End
      End
   End
   Begin SQLPane = 
   End
   Begin DataPane = 
      Begin ParameterDefaults = ""
      End
      Begin ColumnWidths = 27
         Width = 284
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
         Width = 1200
    ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_transferencia';

