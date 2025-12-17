CREATE VIEW dbo.vwba_Conciliacion_det_IngEgr
AS
SELECT A.IdEmpresa, A.IdCbteCble, A.IdTipoCbte, J.CodTipoCbte, J.tc_TipoCbte, A2.CodTipoCbteBan, A2.Descripcion, A.IdPeriodo, A_1.IdBanco, A.cb_Fecha, A.cb_Observacion, A_1.cb_Cheque, GETDATE() AS cb_FechaCheque, I.ba_descripcion, 
                  H.IdCtaCble, H.pc_Cuenta, C.dc_Valor, A_1.Estado, C.secuencia AS SecuenciaCbteCble, A2.CodTipoCbteBan + ' - ' + A2.Descripcion AS ReferenciaCbte, co.IdConciliacion, co.Secuencia AS SecuenciaConciliacion, co.tipo_IngEgr
FROM     dbo.ba_Banco_Cuenta AS I WITH (nolock) INNER JOIN
                  dbo.ct_cbtecble_det AS C WITH (nolock) ON I.IdCtaCble = C.IdCtaCble AND I.IdEmpresa = C.IdEmpresa INNER JOIN
                  dbo.ct_plancta AS H WITH (nolock) ON C.IdEmpresa = H.IdEmpresa AND C.IdCtaCble = H.IdCtaCble INNER JOIN
                  dbo.ct_cbtecble AS A WITH (nolock) ON C.IdEmpresa = A.IdEmpresa AND C.IdTipoCbte = A.IdTipoCbte AND C.IdCbteCble = A.IdCbteCble INNER JOIN
                  dbo.ct_cbtecble_tipo AS J WITH (nolock) ON A.IdTipoCbte = J.IdTipoCbte INNER JOIN
                  dbo.ba_Conciliacion_det_IngEgr AS co WITH (nolock) ON co.IdEmpresa = C.IdEmpresa AND co.IdCbteCble = C.IdCbteCble AND co.IdTipocbte = C.IdTipoCbte AND co.SecuenciaCbteCble = C.secuencia LEFT OUTER JOIN
                  dbo.ba_Cbte_Ban AS A_1 WITH (nolock) ON A_1.IdTipocbte = C.IdTipoCbte AND A_1.IdCbteCble = C.IdCbteCble AND A_1.IdEmpresa = C.IdEmpresa LEFT OUTER JOIN
                  dbo.ba_Cbte_Ban_tipo_x_ct_CbteCble_tipo AS B WITH (nolock) ON B.IdTipoCbteCble = A_1.IdTipocbte AND B.IdEmpresa = A_1.IdEmpresa LEFT OUTER JOIN
                  dbo.ba_Cbte_Ban_tipo AS A2 WITH (nolock) ON A2.CodTipoCbteBan = B.CodTipoCbteBan
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Conciliacion_det_IngEgr';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'nd
         Begin Table = "B"
            Begin Extent = 
               Top = 1183
               Left = 48
               Bottom = 1346
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "A2"
            Begin Extent = 
               Top = 1351
               Left = 48
               Bottom = 1514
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Conciliacion_det_IngEgr';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[27] 4[20] 2[34] 3) )"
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
         Begin Table = "I"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 338
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "C"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "H"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "A"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "J"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "co"
            Begin Extent = 
               Top = 847
               Left = 48
               Bottom = 1010
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "A_1"
            Begin Extent = 
               Top = 1015
               Left = 48
               Bottom = 1178
               Right = 309
            End
            DisplayFlags = 280
            TopColumn = 0
         E', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwba_Conciliacion_det_IngEgr';

