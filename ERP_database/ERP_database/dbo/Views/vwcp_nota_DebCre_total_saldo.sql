CREATE VIEW dbo.vwcp_nota_DebCre_total_saldo
AS
SELECT dbo.cp_nota_DebCre.IdEmpresa, dbo.cp_nota_DebCre.IdCbteCble_Nota, dbo.cp_nota_DebCre.IdTipoCbte_Nota, dbo.cp_nota_DebCre.DebCre, dbo.cp_nota_DebCre.IdProveedor, dbo.cp_nota_DebCre.cn_fecha, 
                  dbo.cp_nota_DebCre.cn_serie1 + ' - ' + dbo.cp_nota_DebCre.cn_serie2 AS serie, dbo.cp_nota_DebCre.cn_Nota, dbo.cp_nota_DebCre.Fecha_Transac, dbo.cp_nota_DebCre.Fecha_contable, dbo.cp_nota_DebCre.cn_Fecha_vcto, 
                  dbo.cp_nota_DebCre.cn_observacion, dbo.cp_nota_DebCre.cn_total, dbo.cp_nota_DebCre.cn_total AS valorpagar, ISNULL(dbo.vwcp_orden_giro_total_pagodo.TotalPagado, 0) AS TotalPagado, 
                  dbo.cp_nota_DebCre.cn_total - ISNULL(dbo.vwcp_orden_giro_total_pagodo.TotalPagado, 0) AS SaldoOG
FROM     dbo.cp_nota_DebCre WITH (nolock) LEFT OUTER JOIN
                  dbo.vwcp_orden_giro_total_pagodo WITH (nolock) ON dbo.cp_nota_DebCre.IdEmpresa = dbo.vwcp_orden_giro_total_pagodo.IdEmpresa_cxp AND 
                  dbo.cp_nota_DebCre.IdCbteCble_Nota = dbo.vwcp_orden_giro_total_pagodo.IdCbteCble_cxp AND dbo.cp_nota_DebCre.IdTipoCbte_Nota = dbo.vwcp_orden_giro_total_pagodo.IdTipoCbte_cxp
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcp_nota_DebCre_total_saldo';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[40] 4[20] 2[20] 3) )"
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
         Begin Table = "cp_nota_DebCre"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 307
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "vwcp_orden_giro_total_pagodo"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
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
      Begin ColumnWidths = 9
         Width = 284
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcp_nota_DebCre_total_saldo';

