CREATE VIEW dbo.vwcxc_cartera_cobrada_saldo0
AS
SELECT a.IdEmpresa, a.IdSucursal, a.IdBodega, a.vt_tipoDoc, a.vt_tipoDoc + '-' + CAST(cast(a.vt_NumFactura AS numeric) AS VARCHAR) vt_NunDocumento, a.vt_Observacion, a.IdCbteVta, a.CodCbteVta, c.Su_Descripcion, a.IdCliente, a.IdAlumno, 
                  a.vt_fecha, b.Total, a.vt_fech_venc, e.pe_nombreCompleto, B.IdAnio, B.IdPlantilla, A.IdPuntoVta, isnull(sum(f.dc_ValorPago), 0) dc_ValorPago
FROM     fa_factura AS a WITH (nolock) INNER JOIN
                  fa_factura_resumen AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega = b.IdBodega AND a.IdCbteVta = b.IdCbteVta LEFT JOIN
                  tb_sucursal AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa AND a.IdSucursal = c.IdSucursal INNER JOIN
                  fa_cliente AS d WITH (nolock) ON a.IdEmpresa = d .IdEmpresa AND a.IdCliente = d .IdCliente INNER JOIN
                  tb_persona AS e WITH (nolock) ON d .IdPersona = e.IdPersona LEFT JOIN
                  cxc_cobro_det AS f WITH (nolock) ON a.IdEmpresa = f.IdEmpresa AND a.IdSucursal = f.IdSucursal AND a.IdBodega = f.IdBodega_Cbte AND a.IdCbteVta = f.IdCbte_vta_nota AND a.vt_tipoDoc = f.dc_TipoDocumento AND f.estado = 'A'
WHERE  a.Estado = 'A' AND A.vt_fecha >= DATEADD(YEAR, - 1, GETDATE())
GROUP BY a.IdEmpresa, a.IdSucursal, a.IdBodega, a.vt_tipoDoc, a.vt_tipoDoc, a.vt_NumFactura, a.vt_Observacion, a.IdCbteVta, a.CodCbteVta, c.Su_Descripcion, a.IdCliente, a.IdAlumno, a.vt_fecha, b.Total, a.vt_fech_venc, e.pe_nombreCompleto, 
                  B.IdAnio, B.IdPlantilla, A.IdPuntoVta
HAVING DBO.BankersRounding(B.Total - isnull(sum(f.dc_ValorPago), 0), 2) = 0
UNION ALL
SELECT a.IdEmpresa, a.IdSucursal, a.IdBodega, a.CodDocumentoTipo, a.CodDocumentoTipo + '-' + CASE WHEN a.NaturalezaNota = 'SRI' THEN CAST(cast(a.NumNota_Impresa AS numeric) AS VARCHAR) ELSE ISNULL(A.CodNota, 
                  CAST(A.IdNota AS VARCHAR)) END vt_NunDocumento, a.sc_observacion, a.IdNota, a.CodNota, c.Su_Descripcion, a.IdCliente, a.IdAlumno, a.no_fecha, b.Total, a.no_fecha_venc, e.pe_nombreCompleto, B.IdAnio, NULL, A.IdPuntoVta, 
                  isnull(sum(f.dc_ValorPago), 0) dc_ValorPago
FROM     fa_notaCreDeb AS a WITH (nolock) INNER JOIN
                  fa_notaCreDeb_resumen AS b WITH (nolock) ON a.IdEmpresa = b.IdEmpresa AND a.IdSucursal = b.IdSucursal AND a.IdBodega = b.IdBodega AND a.IdNota = b.IdNota LEFT JOIN
                  tb_sucursal AS c WITH (nolock) ON a.IdEmpresa = c.IdEmpresa AND a.IdSucursal = c.IdSucursal INNER JOIN
                  fa_cliente AS d WITH (nolock) ON a.IdEmpresa = d .IdEmpresa AND a.IdCliente = d .IdCliente INNER JOIN
                  tb_persona AS e WITH (nolock) ON d .IdPersona = e.IdPersona LEFT JOIN
                  cxc_cobro_det AS f WITH (nolock) ON a.IdEmpresa = f.IdEmpresa AND a.IdSucursal = f.IdSucursal AND a.IdBodega = f.IdBodega_Cbte AND a.IdNota = f.IdCbte_vta_nota AND a.CodDocumentoTipo = f.dc_TipoDocumento AND f.estado = 'A'
WHERE  a.Estado = 'A' AND a.CreDeb = 'D' AND A.no_fecha >= DATEADD(YEAR, - 1, GETDATE())
GROUP BY a.IdEmpresa, a.IdSucursal, a.IdBodega, a.CodDocumentoTipo, a.CodNota, a.NumNota_Impresa, a.sc_observacion, a.IdNota, a.CodNota, c.Su_Descripcion, a.IdCliente, a.IdAlumno, a.no_fecha, b.Total, a.no_fecha_venc, 
                  e.pe_nombreCompleto, B.IdAnio, A.IdPuntoVta, a.NaturalezaNota
HAVING DBO.BankersRounding(B.Total - isnull(sum(f.dc_ValorPago), 0), 2) = 0
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcxc_cartera_cobrada_saldo0';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[20] 4[14] 2[47] 3) )"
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
      Begin ColumnWidths = 20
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
', @level0type = N'SCHEMA', @level0name = N'dbo', @level1type = N'VIEW', @level1name = N'vwcxc_cartera_cobrada_saldo0';

