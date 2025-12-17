CREATE VIEW Academico.VWFAC_009
AS
SELECT a.IdEmpresa, a.IdSucursal, a.IdBodega, a.IdNota, c.IdSucursal_fac_nd_doc_mod, c.IdBodega_fac_nd_doc_mod, c.IdCbteVta_fac_nd_doc_mod, c.vt_tipoDoc, a.no_fecha, a.sc_observacion, 
                  CASE WHEN c.vt_tipoDoc = 'NTDB' THEN 'NOTA DE DEBITO ' + CAST(YEAR(A.no_fecha) AS VARCHAR) ELSE ar.NomRubro + ' ' + (CASE WHEN ar.NumeroCuotas > 1 THEN RIGHT('00' + CAST(arp.Secuencia AS varchar), 2) 
                  + '/' + CAST(ar.NumeroCuotas AS varchar) ELSE '' END) END AS vt_Observacion, a.IdTipoNota, d.No_Descripcion, c.fecha_cruce, b.Total, c.Valor_Aplicado, CASE WHEN c.IdNota_nt IS NULL THEN NULL 
                  ELSE (CASE WHEN conci.IdNota IS NULL THEN 'V. APLICADO' ELSE 'V. CONCILIADO' END) END AS Tipo, 
                  CASE WHEN c.vt_tipoDoc = 'FACT' THEN f.vt_serie1 + '-' + f.vt_serie2 + '-' + f.vt_NumFactura ELSE (CASE WHEN ND.NaturalezaNota = 'SRI' THEN ND.Serie1 + '-' + ND.Serie2 + '-' + ND.NumNota_Impresa ELSE CAST(C.IdCbteVta_fac_nd_doc_mod
                   AS VARCHAR) END) END AS vt_NumFactura, a.IdAlumno, p.pe_nombreCompleto, al.Codigo AS CodigoAlumno, ISNULL(nd.no_fecha, f.vt_fecha) AS vt_fecha, conci.IdConciliacion, mr.IdAnio, ale.Descripcion
FROM     dbo.fa_notaCreDeb AS a WITH (nolock) INNER JOIN
                  dbo.fa_notaCreDeb_resumen AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega = b.IdBodega AND a.IdNota = b.IdNota INNER JOIN
                  dbo.fa_notaCreDeb_x_fa_factura_NotaDeb AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa_nt AND a.IdSucursal = c.IdSucursal_nt AND a.IdBodega = c.IdBodega_nt AND a.IdNota = c.IdNota_nt LEFT OUTER JOIN
                  dbo.fa_TipoNota AS d WITH (nolock) ON a.IdEmpresa = d.IdEmpresa AND a.IdTipoNota = d.IdTipoNota LEFT OUTER JOIN
                  dbo.aca_Matricula_Rubro AS mr WITH (nolock) ON c.IdEmpresa_fac_nd_doc_mod = mr.IdEmpresa AND c.IdSucursal_fac_nd_doc_mod = mr.IdSucursal AND c.IdBodega_fac_nd_doc_mod = mr.IdBodega AND 
                  c.IdCbteVta_fac_nd_doc_mod = mr.IdCbteVta AND c.vt_tipoDoc = 'FACT' LEFT OUTER JOIN
                  dbo.aca_AnioLectivo_Rubro AS ar WITH (nolock) ON mr.IdEmpresa = ar.IdEmpresa AND mr.IdAnio = ar.IdAnio AND mr.IdRubro = ar.IdRubro LEFT OUTER JOIN
                  dbo.aca_AnioLectivo_Rubro_Periodo AS arp WITH (nolock) ON arp.IdEmpresa = mr.IdEmpresa AND arp.IdAnio = mr.IdAnio AND arp.IdRubro = mr.IdRubro AND arp.IdPeriodo = mr.IdPeriodo LEFT OUTER JOIN
                      (SELECT x1.IdEmpresa, x1.IdSucursal, x1.IdBodega, x1.IdNota, x2.secuencia_nt, x1.IdConciliacion
                       FROM      dbo.cxc_ConciliacionNotaCredito AS x1 WITH (nolock) INNER JOIN
                                         dbo.cxc_ConciliacionNotaCreditoDet AS x2 WITH (nolock) ON x1.IdEmpresa = x2.IdEmpresa AND x1.IdConciliacion = x2.IdConciliacion
                       WHERE   (x1.Estado = 1)) AS conci ON c.IdEmpresa_nt = conci.IdEmpresa AND c.IdSucursal_nt = conci.IdSucursal AND c.IdBodega_nt = conci.IdBodega AND c.IdNota_nt = conci.IdNota AND 
                  c.secuencia = conci.secuencia_nt LEFT OUTER JOIN
                  dbo.fa_factura AS f WITH (nolock) ON c.IdEmpresa_fac_nd_doc_mod = f.IdEmpresa AND c.IdSucursal_fac_nd_doc_mod = f.IdSucursal AND c.IdBodega_fac_nd_doc_mod = f.IdBodega AND c.IdCbteVta_fac_nd_doc_mod = f.IdCbteVta AND 
                  c.vt_tipoDoc = f.vt_tipoDoc LEFT OUTER JOIN
                  dbo.fa_notaCreDeb AS nd WITH (nolock) ON c.IdEmpresa_fac_nd_doc_mod = nd.IdEmpresa AND c.IdSucursal_fac_nd_doc_mod = nd.IdSucursal AND c.IdBodega_fac_nd_doc_mod = nd.IdBodega AND 
                  c.IdCbteVta_fac_nd_doc_mod = nd.IdNota AND c.vt_tipoDoc = nd.CodDocumentoTipo LEFT OUTER JOIN
                  dbo.aca_Alumno AS al WITH (nolock) ON a.IdEmpresa = al.IdEmpresa AND a.IdAlumno = al.IdAlumno LEFT OUTER JOIN
                  dbo.tb_persona AS p WITH (nolock) ON al.IdPersona = p.IdPersona LEFT OUTER JOIN
                  dbo.aca_AnioLectivo AS ale WITH (nolock) ON ale.IdEmpresa = a.IdEmpresa AND ale.IdAnio = mr.IdAnio
WHERE  (a.Estado = 'A') AND (a.CreDeb = 'C')
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 2, @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWFAC_009';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane2', @value = N'   End
         Begin Table = "conci"
            Begin Extent = 
               Top = 7
               Left = 340
               Bottom = 170
               Right = 584
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "f"
            Begin Extent = 
               Top = 1351
               Left = 48
               Bottom = 1514
               Right = 299
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "nd"
            Begin Extent = 
               Top = 1519
               Left = 48
               Bottom = 1682
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "al"
            Begin Extent = 
               Top = 1687
               Left = 48
               Bottom = 1850
               Right = 299
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "p"
            Begin Extent = 
               Top = 1855
               Left = 48
               Bottom = 2018
               Right = 322
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ale"
            Begin Extent = 
               Top = 1927
               Left = 370
               Bottom = 2090
               Right = 653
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
      Begin ColumnWidths = 26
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
         Table = 1176
         Output = 720
         Append = 1400
         NewValue = 1170
         SortType = 1356
         SortOrder = 1416
         GroupBy = 1350
         Filter = 1356
         Or = 1350
         Or = 1350
         Or = 1350
      End
   End
End
', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWFAC_009';




GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[7] 2[33] 3) )"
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
         Top = -1920
         Left = 0
      End
      Begin Tables = 
         Begin Table = "a"
            Begin Extent = 
               Top = 7
               Left = 48
               Bottom = 170
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "b"
            Begin Extent = 
               Top = 175
               Left = 48
               Bottom = 338
               Right = 306
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "c"
            Begin Extent = 
               Top = 343
               Left = 48
               Bottom = 506
               Right = 330
            End
            DisplayFlags = 280
            TopColumn = 3
         End
         Begin Table = "d"
            Begin Extent = 
               Top = 511
               Left = 48
               Bottom = 674
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "mr"
            Begin Extent = 
               Top = 679
               Left = 48
               Bottom = 842
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "ar"
            Begin Extent = 
               Top = 847
               Left = 48
               Bottom = 1010
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
         End
         Begin Table = "arp"
            Begin Extent = 
               Top = 1015
               Left = 48
               Bottom = 1178
               Right = 292
            End
            DisplayFlags = 280
            TopColumn = 0
      ', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWFAC_009';

