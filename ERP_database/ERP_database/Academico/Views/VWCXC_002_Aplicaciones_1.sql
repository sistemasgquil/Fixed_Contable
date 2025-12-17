CREATE VIEW Academico.VWCXC_002_Aplicaciones
AS
SELECT a.IdEmpresa, a.IdSucursal, a.IdCobro, a.secuencial, a.dc_TipoDocumento, CASE WHEN a.dc_TipoDocumento = 'NTDB' THEN (CASE WHEN d .NaturalezaNota = 'SRI' THEN CAST(CAST(D .NumNota_Impresa AS NUMERIC) AS VARCHAR) 
                  ELSE D .CodNota END) + '     ' + isnull(D .sc_observacion, '') ELSE CAST(CAST(B.vt_NumFactura AS NUMERIC) AS VARCHAR) + '     ' + isnull(b.vt_Observacion, '') END AS vt_NumFactura, ISNULL(c.Total, e.Total) AS Total, 
                  a.dc_ValorProntoPago, a.dc_ValorPago
FROM     dbo.cxc_cobro_det AS a WITH (nolock) LEFT OUTER JOIN
                  dbo.fa_factura AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega_Cbte = b.IdBodega AND a.IdCbte_vta_nota = b.IdCbteVta AND a.dc_TipoDocumento = b.vt_tipoDoc LEFT OUTER JOIN
                  dbo.fa_factura_resumen AS c WITH (nolock) ON b.IdEmpresa = c.IdEmpresa AND b.IdSucursal = c.IdSucursal AND b.IdBodega = c.IdBodega AND b.IdCbteVta = c.IdCbteVta LEFT OUTER JOIN
                  dbo.fa_notaCreDeb AS d WITH (nolock) ON a.IdEmpresa = d .IdEmpresa AND a.IdSucursal = d .IdSucursal AND a.IdBodega_Cbte = d .IdBodega AND a.IdCbte_vta_nota = d .IdNota AND a.dc_TipoDocumento = d .CodDocumentoTipo LEFT OUTER JOIN
                  dbo.fa_notaCreDeb_resumen AS e WITH (nolock) ON d .IdEmpresa = e.IdEmpresa AND d .IdSucursal = e.IdSucursal AND d .IdBodega = e.IdBodega AND d .IdNota = e.IdNota
UNION ALL
SELECT a.IdEmpresa, a.IdSucursal, a.IdCobro, 0, '', 'COBRO ANTICIPADO SIN DOCUMENTOS', a.cr_TotalCobro, 0, a.cr_TotalCobro
FROM     cxc_cobro AS a WITH (nolock) 
WHERE  a.IdAlumno IS NOT NULL AND a.cr_Saldo > 0
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_002_Aplicaciones';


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
', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_002_Aplicaciones';

