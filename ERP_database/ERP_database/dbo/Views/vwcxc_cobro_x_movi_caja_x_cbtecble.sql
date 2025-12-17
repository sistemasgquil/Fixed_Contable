CREATE VIEW dbo.vwcxc_cobro_x_movi_caja_x_cbtecble
AS
SELECT E.IdEmpresa, E.IdCobro, E.IdCobro_tipo, E.cr_TotalCobro, E.cr_fecha, E.cr_Banco, E.cr_cuenta, E.cr_NumDocumento, H.tc_TipoCbte, a.IdCbteCble AS Num_CbteCble, I.IdCaja, I.ca_Descripcion, G.IdCbteCble AS Movi_Caja, 
                  J.tm_descripcion
FROM     dbo.caj_Caja AS I WITH (nolock) INNER JOIN
                  dbo.caj_Caja_Movimiento AS G WITH (nolock) INNER JOIN
                  dbo.cxc_cobro_x_caj_Caja_Movimiento AS F WITH (nolock) ON G.IdEmpresa = F.mcj_IdEmpresa AND G.IdCbteCble = F.mcj_IdCbteCble AND G.IdTipocbte = F.mcj_IdTipocbte INNER JOIN
                  dbo.caj_Caja_Movimiento_Tipo AS J WITH (nolock) ON G.IdTipoMovi = J.IdTipoMovi ON I.IdEmpresa = G.IdEmpresa AND I.IdCaja = G.IdCaja RIGHT OUTER JOIN
                  dbo.cxc_cobro AS E WITH (nolock) RIGHT OUTER JOIN
                  dbo.ct_cbtecble AS a WITH (nolock) INNER JOIN
                  dbo.cxc_cobro_x_ct_cbtecble AS b WITH (nolock) ON a.IdEmpresa = b.ct_IdEmpresa AND a.IdTipoCbte = b.ct_IdTipoCbte AND a.IdCbteCble = b.ct_IdCbteCble INNER JOIN
                  dbo.ct_cbtecble_tipo AS H WITH (nolock) ON a.IdTipoCbte = H.IdTipoCbte ON E.IdEmpresa = b.cbr_IdEmpresa AND E.IdSucursal = b.cbr_IdSucursal AND E.IdCobro = b.cbr_IdCobro ON F.cbr_IdEmpresa = E.IdEmpresa AND 
                  F.cbr_IdSucursal = E.IdSucursal AND F.cbr_IdCobro = E.IdCobro
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcxc_cobro_x_movi_caja_x_cbtecble';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'
         Begin Table = "H"
            Begin Extent = 
               Top = 1183
               Left = 48
               Bottom = 1346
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcxc_cobro_x_movi_caja_x_cbtecble';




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
         Begin Table = "I"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 296
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "G"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "F"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "J"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "E"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 296
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "a"
            Begin Extent = 
               Top = 847
               Left = 48
               Bottom = 1010
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "b"
            Begin Extent = 
               Top = 1015
               Left = 48
               Bottom = 1178
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcxc_cobro_x_movi_caja_x_cbtecble';

