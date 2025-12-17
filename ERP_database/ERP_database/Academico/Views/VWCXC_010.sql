CREATE VIEW Academico.VWCXC_010
AS
SELECT a.IdEmpresa, 'FACTURA' Tipo, a.IdCbteVta, 1 AS Orden, a.vt_fecha, a.vt_Observacion, a.vt_serie1 + '-' + a.vt_serie2 + '-' + a.vt_NumFactura Referencia, year(a.vt_fecha) Anio, month(a.vt_fecha) IdMes, e.smes, b.Total AS Debe, 0 AS Haber, 
                  b.Total AS Valor, d .pe_nombreCompleto, c.Codigo AS CodigoAlumno, a.IdAlumno
FROM     fa_factura AS a WITH (nolock) INNER JOIN
                  fa_factura_resumen AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega = b.IdBodega AND a.IdCbteVta = b.IdCbteVta INNER JOIN
                  aca_Alumno AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa AND a.IdAlumno = c.IdAlumno INNER JOIN
                  tb_persona AS d WITH (nolock) ON c.IdPersona = d .IdPersona LEFT JOIN
                  tb_mes AS e WITH (nolock) ON month(a.vt_fecha) = e.idMes
WHERE  a.Estado = 'A'
UNION ALL
SELECT a.IdEmpresa, CASE WHEN A.CreDeb = 'C' THEN 'NOTA DE CREDITO' ELSE 'NOTA DE DEBITO' END Tipo, a.IdNota, 1 AS Orden, a.no_fecha, a.sc_observacion, 
                  CASE WHEN A.NaturalezaNota = 'SRI' THEN a.Serie1 + '-' + a.Serie2 + '-' + a.NumNota_Impresa ELSE ISNULL(A.CodNota, CAST(A.IdNota AS VARCHAR)) END Referencia, year(a.no_fecha) Anio, month(a.no_fecha) IdMes, e.smes, 
                  CASE WHEN A.CreDeb = 'C' THEN 0 ELSE b.Total END AS Debe, CASE WHEN A.CreDeb = 'C' THEN b.Total ELSE 0 END AS Haber, CASE WHEN A.CreDeb = 'C' THEN b.Total * - 1 ELSE b.Total END AS Valor, d .pe_nombreCompleto, 
                  c.Codigo AS CodigoAlumno, a.IdAlumno
FROM     fa_notaCreDeb AS a WITH (nolock) INNER JOIN
                  fa_notaCreDeb_resumen AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega = b.IdBodega AND a.IdNota = b.IdNota INNER JOIN
                  aca_Alumno AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa AND a.IdAlumno = c.IdAlumno INNER JOIN
                  tb_persona AS d WITH (nolock) ON c.IdPersona = d .IdPersona LEFT JOIN
                  tb_mes AS e WITH (nolock) ON month(a.no_fecha) = e.idMes
WHERE  a.Estado = 'A'
UNION ALL
SELECT a.IdEmpresa, CASE WHEN SUM(B.dc_ValorProntoPago) IS NULL THEN 'PAGO ANTICIPADO' ELSE CASE WHEN A.IdCobro_tipo = 'NTCR' THEN 'NOTA DE CREDITO' ELSE 'PAGO' END END Tipo, a.IdCobro, 2 AS Orden, a.cr_fecha, 
                  a.cr_observacion + ' ' + isnull(a.cr_ObservacionPantalla, ''), cast(a.IdCobro AS varchar) Referencia, year(a.cr_fecha) Anio, month(a.cr_fecha) IdMes, e.smes, 0 AS Debe, isnull(sum(b.dc_ValorPago), a.cr_TotalCobro) AS Haber, 
                  isnull(sum(b.dc_ValorPago) * - 1, a.cr_TotalCobro) AS Valor, d .pe_nombreCompleto, c.Codigo AS CodigoAlumno, a.IdAlumno
FROM     cxc_cobro AS a WITH (nolock) INNER JOIN
                  cxc_cobro_det AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdCobro = b.IdCobro INNER JOIN
                  aca_Alumno AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa AND a.IdAlumno = c.IdAlumno INNER JOIN
                  tb_persona AS d WITH (nolock) ON c.IdPersona = d .IdPersona LEFT JOIN
                  tb_mes AS e WITH (nolock) ON month(a.cr_fecha) = e.idMes
WHERE  a.cr_estado = 'A' AND NOT EXISTS
                      (SELECT A1.IdEmpresa
                       FROM      fa_notaCreDeb AS A1 WITH (nolock) INNER JOIN
                                         fa_notaCreDeb_resumen AS B1 WITH (nolock) ON A1.IdEmpresa = B1.IdEmpresa AND A1.IdSucursal = B1.IdSucursal AND A1.IdBodega = B1.IdBodega AND A1.IdNota = B1.IdNota INNER JOIN
                                         fa_notaCreDeb_x_cxc_cobro AS C1 WITH (nolock) ON A1.IdEmpresa = C1.IdEmpresa_nt AND A1.IdSucursal = C1.IdSucursal_nt AND A1.IdBodega = C1.IdBodega_nt AND A1.IdNota = C1.IdNota_nt INNER JOIN
                                         cxc_cobro AS D1 WITH (nolock) ON C1.IdEmpresa_cbr = D1.IdEmpresa AND C1.IdSucursal_cbr = D1.IdSucursal AND C1.IdCobro_cbr = D1.IdCobro
                       WHERE   DBO.BankersRounding(B1.Total - C1.Valor_cobro, 2) = 0 AND A1.no_fecha = D1.cr_fecha AND A.IdEmpresa = D1.IdEmpresa AND A.IdSucursal = D1.IdSucursal AND A.IdCobro = D1.IdCobro) AND a.IdCobro_tipo <> 'NTCR'
GROUP BY a.IdEmpresa, a.IdCobro, a.cr_fecha, a.cr_observacion + ' ' + isnull(a.cr_ObservacionPantalla, ''), cast(a.IdCobro AS varchar), year(a.cr_fecha), month(a.cr_fecha), e.smes, d .pe_nombreCompleto, c.Codigo, a.IdAlumno, a.cr_TotalCobro, 
                  a.IdCobro_tipo
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_010';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[11] 2[29] 3) )"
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
', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_010';

