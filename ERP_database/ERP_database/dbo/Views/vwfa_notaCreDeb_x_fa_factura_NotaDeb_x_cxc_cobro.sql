CREATE VIEW dbo.vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_cxc_cobro
AS
SELECT dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod, 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc, dbo.fa_notaCreDeb_x_cxc_cobro.IdEmpresa_cbr, dbo.fa_notaCreDeb_x_cxc_cobro.IdSucursal_cbr, 
                  dbo.fa_notaCreDeb_x_cxc_cobro.IdCobro_cbr, dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.Valor_Aplicado
FROM     dbo.fa_notaCreDeb WITH (nolock) INNER JOIN
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb WITH (nolock) ON dbo.fa_notaCreDeb.IdEmpresa = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt AND 
                  dbo.fa_notaCreDeb.IdSucursal = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt AND dbo.fa_notaCreDeb.IdBodega = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt AND 
                  dbo.fa_notaCreDeb.IdNota = dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt LEFT OUTER JOIN
                  dbo.cxc_cobro_det INNER JOIN
                  dbo.fa_notaCreDeb_x_cxc_cobro WITH (nolock) ON dbo.cxc_cobro_det.IdEmpresa = dbo.fa_notaCreDeb_x_cxc_cobro.IdEmpresa_cbr AND dbo.cxc_cobro_det.IdSucursal = dbo.fa_notaCreDeb_x_cxc_cobro.IdSucursal_cbr AND 
                  dbo.cxc_cobro_det.IdCobro = dbo.fa_notaCreDeb_x_cxc_cobro.IdCobro_cbr ON dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_nt = dbo.fa_notaCreDeb_x_cxc_cobro.IdEmpresa_nt AND 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_nt = dbo.fa_notaCreDeb_x_cxc_cobro.IdSucursal_nt AND dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_nt = dbo.fa_notaCreDeb_x_cxc_cobro.IdBodega_nt AND 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdNota_nt = dbo.fa_notaCreDeb_x_cxc_cobro.IdNota_nt AND dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdEmpresa_fac_nd_doc_mod = dbo.cxc_cobro_det.IdEmpresa AND 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdSucursal_fac_nd_doc_mod = dbo.cxc_cobro_det.IdSucursal AND dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdBodega_fac_nd_doc_mod = dbo.cxc_cobro_det.IdBodega_Cbte AND 
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.IdCbteVta_fac_nd_doc_mod = dbo.cxc_cobro_det.IdCbte_vta_nota AND dbo.fa_notaCreDeb_x_fa_factura_NotaDeb.vt_tipoDoc = dbo.cxc_cobro_det.dc_TipoDocumento
WHERE  (dbo.fa_notaCreDeb.Estado = 'A')
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_cxc_cobro';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'       SortType = 1350
         SortOrder = 1410
         GroupBy = 1350
         Filter = 1350
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_cxc_cobro';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[10] 2[30] 3) )"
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
         Begin Table = "fa_notaCreDeb"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "fa_notaCreDeb_x_fa_factura_NotaDeb"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 330
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "cxc_cobro_det"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "fa_notaCreDeb_x_cxc_cobro"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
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
      Begin ColumnWidths = 14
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
  ', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwfa_notaCreDeb_x_fa_factura_NotaDeb_x_cxc_cobro';

