CREATE VIEW Academico.VWCXC_003
AS
SELECT B.IdEmpresa, B.IdSucursal, B.IdCobro, B.secuencial, A.IdUsuario, c.Nombre AS NombreUsuario, B.IdBodega_Cbte, B.IdCbte_vta_nota, B.dc_TipoDocumento, 
                  CASE WHEN b.IdCobro_tipo <> 'NTCR' THEN b.dc_ValorPago ELSE 0 END AS dc_ValorPago, CASE WHEN b.IdCobro_tipo = 'NTCR' THEN b.dc_ValorPago ELSE 0 END AS dc_ValorPagoNC, f.Codigo AS CodigAlumno, g.pe_nombreCompleto, 
                  CASE WHEN b.dc_TipoDocumento = 'FACT' THEN d .vt_NumFactura ELSE CASE WHEN e.NaturalezaNota = 'SRI' THEN e.NumNota_Impresa ELSE e.CodNota END END AS NumFactura, LEFT(B.IdCobro_tipo, 2) AS IdCobro_tipo, A.cr_fecha, 
                  A.IdTarjeta, ISNULL(h.NombreTarjeta, isnull(A.cr_Banco, m.ba_descripcion)) AS NombreTarjeta, isnull(A.cr_Banco, m.ba_descripcion) cr_Banco, YEAR(j.FechaDesde) AS AnioFactura, A.IdAlumno, 
                  CASE WHEN k.IdMotivo_tipo_cobro IN ('CHEQ', 'EFEC') THEN 'EFECTIVO' WHEN k.IdMotivo_tipo_cobro IN ('TARJ') THEN 'TARJETA DE CREDITO' WHEN k.IdMotivo_tipo_cobro IN ('NTCR') 
                  THEN 'NOTA DE CREDITO' END AS GrupoTipoCobro, k.tc_descripcion AS NombreTipoCobro, B.dc_ValorPago AS TotalPago
FROM     dbo.cxc_cobro AS A WITH (nolock) INNER JOIN
                  dbo.cxc_cobro_det AS B WITH (nolock) ON A.IdEmpresa = B.IdEmpresa AND A.IdSucursal = B.IdSucursal AND A.IdCobro = B.IdCobro LEFT OUTER JOIN
                  dbo.seg_usuario AS c WITH (nolock) ON A.IdUsuario = c.IdUsuario LEFT OUTER JOIN
                  dbo.fa_factura AS d WITH (nolock) ON B.IdEmpresa = d .IdEmpresa AND B.IdSucursal = d .IdSucursal AND B.IdBodega_Cbte = d .IdBodega AND B.IdCbte_vta_nota = d .IdCbteVta AND B.dc_TipoDocumento = d .vt_tipoDoc LEFT OUTER JOIN
                  dbo.fa_notaCreDeb AS e WITH (nolock) ON B.IdEmpresa = e.IdEmpresa AND B.IdSucursal = e.IdSucursal AND B.IdBodega_Cbte = e.IdBodega AND B.IdCbte_vta_nota = e.IdNota AND B.dc_TipoDocumento = e.CodDocumentoTipo INNER JOIN
                  dbo.aca_Alumno AS f WITH (nolock) ON A.IdEmpresa = f.IdEmpresa AND A.IdAlumno = f.IdAlumno INNER JOIN
                  dbo.tb_persona AS g WITH (nolock) ON f.IdPersona = g.IdPersona LEFT OUTER JOIN
                  dbo.tb_TarjetaCredito AS h WITH (nolock) ON A.IdEmpresa = h.IdEmpresa AND A.IdTarjeta = h.IdTarjeta LEFT OUTER JOIN
                  dbo.fa_factura_resumen AS i WITH (nolock) ON d .IdEmpresa = i.IdEmpresa AND d .IdSucursal = i.IdSucursal AND d .IdBodega = i.IdBodega AND d .IdCbteVta = i.IdCbteVta LEFT OUTER JOIN
                  dbo.aca_AnioLectivo AS j WITH (nolock) ON i.IdEmpresa = j.IdEmpresa AND i.IdAnio = j.IdAnio LEFT OUTER JOIN
                  dbo.cxc_cobro_tipo AS k WITH (nolock) ON B.IdCobro_tipo = k.IdCobro_tipo LEFT JOIN
                  ba_Banco_Cuenta AS l WITH (nolock) ON a.IdEmpresa = l.IdEmpresa AND a.IdBanco = l.IdBanco LEFT JOIN
                  tb_banco AS m WITH (nolock) ON l.IdBanco_Financiero = m.IdBanco
WHERE  (A.cr_estado = 'A')
UNION ALL
SELECT A.IdEmpresa, A.IdSucursal, A.IdCobro, 0, A.IdUsuario, C.Nombre, 0, 0, 'ANTI', A.cr_TotalCobro, 0, D .Codigo, E.pe_nombreCompleto, 'ANTI', LEFT(A.IdCobro_tipo, 2), A.CR_FECHA, A.IdTarjeta, ISNULL(G.NombreTarjeta, isnull(A.cr_Banco, 
                  m.ba_descripcion)), isnull(A.cr_Banco, m.ba_descripcion) cr_Banco, YEAR(A.cr_fecha), A.IdAlumno, CASE WHEN f.IdMotivo_tipo_cobro IN ('CHEQ', 'EFEC') THEN 'EFECTIVO' WHEN f.IdMotivo_tipo_cobro IN ('TARJ') 
                  THEN 'TARJETA DE CREDITO' WHEN f.IdMotivo_tipo_cobro IN ('NTCR') THEN 'NOTA DE CREDITO' END AS GrupoTipoCobro, f.tc_descripcion AS NombreTipoCobro, a.cr_TotalCobro AS TotalPago
FROM     cxc_cobro AS A WITH (nolock) LEFT JOIN
                  seg_usuario AS C WITH (nolock) ON A.IdUsuario = C.IdUsuario INNER JOIN
                  aca_Alumno AS D WITH (nolock) ON D .IdEmpresa = A.IdEmpresa AND D .IdAlumno = A.IdAlumno INNER JOIN
                  tb_persona AS E WITH (nolock) ON E.IdPersona = D .IdPersona INNER JOIN
                  cxc_cobro_tipo AS F WITH (nolock) ON F.IdCobro_tipo = A.IdCobro_tipo LEFT JOIN
                  tb_TarjetaCredito AS G WITH (nolock) ON A.IdEmpresa = G.IdEmpresa AND A.IdTarjeta = G.IdTarjeta LEFT JOIN
                  ba_Banco_Cuenta AS l WITH (nolock) ON a.IdEmpresa = l.IdEmpresa AND a.IdBanco = l.IdBanco LEFT JOIN
                  tb_banco AS m WITH (nolock) ON l.IdBanco_Financiero = m.IdBanco
WHERE  NOT EXISTS
                      (SELECT B.IdEmpresa
                       FROM      cxc_cobro_det AS B WITH (nolock) 
                       WHERE   A.IdEmpresa = B.IdEmpresa AND A.IdSucursal = B.IdSucursal AND A.IdCobro = B.IdCobro) AND (A.cr_estado = 'A')
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_003';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[41] 4[4] 2[37] 3) )"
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
      Begin ColumnWidths = 25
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
', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCXC_003';

