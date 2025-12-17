CREATE VIEW [Academico].[VWCAJ_002]
AS
SELECT  ISNULL(ROW_NUMBER() OVER (ORDER BY A.IdEmpresa), 0) AS IdRow, A.*
FROM            (SELECT        dbo.cp_conciliacion_Caja_det.IdEmpresa, dbo.cp_conciliacion_Caja_det.IdConciliacion_Caja, dbo.cp_conciliacion_Caja_det.Secuencia, dbo.cp_conciliacion_Caja_det.IdEmpresa_OGiro, 
                                                    dbo.cp_conciliacion_Caja_det.IdTipoCbte_Ogiro, dbo.cp_conciliacion_Caja_det.IdCbteCble_Ogiro, dbo.cp_orden_giro.co_factura, dbo.tb_persona.pe_nombreCompleto, dbo.cp_orden_giro.co_FechaFactura, 
                                                    dbo.cp_orden_giro.co_total, ISNULL(ret.valor_retencion, 0) AS valor_retencion, dbo.cp_orden_giro.co_total - ISNULL(ret.valor_retencion, 0) AS valor_a_pagar, dbo.cp_conciliacion_Caja_det.Valor_a_aplicar, 
                                                    dbo.cp_orden_giro.co_observacion, dbo.cp_conciliacion_Caja.Saldo_cont_al_periodo, dbo.cp_conciliacion_Caja.Ingresos, ABS(dbo.cp_conciliacion_Caja.Total_fact_vale) AS Total_fact_vale, 
                                                    dbo.cp_conciliacion_Caja.Dif_x_pagar_o_cobrar, 'FACTURA' AS TIPO, dbo.cp_conciliacion_Caja.Fecha_ini, dbo.cp_conciliacion_Caja.Fecha_fin, op.Valor_a_pagar AS valor_a_reponer, 
                                                    dbo.caj_Caja.ca_Descripcion AS NombreCaja, '' AS tm_descripcion, dbo.cp_conciliacion_Caja.IdUsuarioCreacion, U.Nombre AS NombreUsuario, tb_sucursal.Su_Descripcion, 
                                                    ISNULL(dbo.cp_conciliacion_Caja.SecuenciaCaja, 0) SecuenciaCaja, NULL AS SecuenciaVale
                          FROM            dbo.cp_conciliacion_Caja WITH (nolock) INNER JOIN
                                                    dbo.cp_conciliacion_Caja_det WITH (nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.cp_conciliacion_Caja_det.IdEmpresa AND 
                                                    dbo.cp_conciliacion_Caja.IdConciliacion_Caja = dbo.cp_conciliacion_Caja_det.IdConciliacion_Caja INNER JOIN
                                                    dbo.cp_orden_giro WITH (nolock) ON dbo.cp_conciliacion_Caja_det.IdEmpresa_OGiro = dbo.cp_orden_giro.IdEmpresa AND 
                                                    dbo.cp_conciliacion_Caja_det.IdCbteCble_Ogiro = dbo.cp_orden_giro.IdCbteCble_Ogiro AND dbo.cp_conciliacion_Caja_det.IdTipoCbte_Ogiro = dbo.cp_orden_giro.IdTipoCbte_Ogiro INNER JOIN
                                                    dbo.cp_proveedor WITH (nolock) ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_proveedor.IdEmpresa AND dbo.cp_orden_giro.IdProveedor = dbo.cp_proveedor.IdProveedor INNER JOIN
                                                    dbo.tb_persona WITH (nolock) ON dbo.cp_proveedor.IdPersona = dbo.tb_persona.IdPersona LEFT OUTER JOIN
                                                        (SELECT        cp_orden_giro_1.IdEmpresa, cp_orden_giro_1.IdTipoCbte_Ogiro, cp_orden_giro_1.IdCbteCble_Ogiro, SUM(dbo.cp_retencion_det.re_valor_retencion) AS valor_retencion
                                                          FROM            dbo.cp_orden_giro AS cp_orden_giro_1 WITH (nolock) INNER JOIN
                                                                                    dbo.cp_retencion WITH (nolock) ON cp_orden_giro_1.IdEmpresa = dbo.cp_retencion.IdEmpresa_Ogiro AND cp_orden_giro_1.IdCbteCble_Ogiro = dbo.cp_retencion.IdCbteCble_Ogiro AND 
                                                                                    cp_orden_giro_1.IdTipoCbte_Ogiro = dbo.cp_retencion.IdTipoCbte_Ogiro INNER JOIN
                                                                                    dbo.cp_retencion_det WITH (nolock) ON dbo.cp_retencion.IdEmpresa = dbo.cp_retencion_det.IdEmpresa AND dbo.cp_retencion.IdRetencion = dbo.cp_retencion_det.IdRetencion
                                                          GROUP BY cp_orden_giro_1.IdEmpresa, cp_orden_giro_1.IdTipoCbte_Ogiro, cp_orden_giro_1.IdCbteCble_Ogiro) AS ret ON dbo.cp_orden_giro.IdEmpresa = ret.IdEmpresa AND 
                                                    dbo.cp_orden_giro.IdTipoCbte_Ogiro = ret.IdTipoCbte_Ogiro AND dbo.cp_orden_giro.IdCbteCble_Ogiro = ret.IdCbteCble_Ogiro LEFT OUTER JOIN
                                                        (SELECT        IdEmpresa, IdOrdenPago, Valor_a_pagar
                                                          FROM            dbo.cp_orden_pago_det) AS op ON op.IdEmpresa = dbo.cp_conciliacion_Caja.IdEmpresa AND op.IdOrdenPago = dbo.cp_conciliacion_Caja.IdOrdenPago_op INNER JOIN
                                                    dbo.caj_Caja WITH (nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.caj_Caja.IdEmpresa AND dbo.cp_conciliacion_Caja.IdCaja = dbo.caj_Caja.IdCaja INNER JOIN
                                                    dbo.tb_sucursal WITH (nolock) ON dbo.caj_Caja.IdEmpresa = dbo.tb_sucursal.IdEmpresa AND dbo.caj_Caja.IdSucursal = dbo.tb_sucursal.IdSucursal LEFT JOIN
                                                    dbo.caj_Caja_Movimiento_Tipo WITH (nolock) ON dbo.cp_orden_giro.IdEmpresa = dbo.caj_Caja_Movimiento_Tipo.IdEmpresa AND 
                                                    dbo.cp_orden_giro.IdTipoMovi = dbo.caj_Caja_Movimiento_Tipo.IdTipoMovi LEFT OUTER JOIN
                                                    dbo.seg_usuario AS U WITH (nolock) ON U.IdUsuario = dbo.cp_conciliacion_Caja.IdUsuarioCreacion
                          UNION ALL
                          SELECT        dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa, dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdConciliacion_Caja, dbo.cp_conciliacion_Caja_det_x_ValeCaja.Secuencia, 
                                                   dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja, dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja, dbo.caj_Caja_Movimiento.SecuenciaCaja AS IdCbteCble_movcaja, 
                                                   cp_orden_giro.co_factura AS co_factura, dbo.tb_persona.pe_nombreCompleto, dbo.caj_Caja_Movimiento.cm_fecha, isnull(dbo.cp_orden_giro.co_total, dbo.caj_Caja_Movimiento.cm_valor), isnull(r.ValorRetencion, 0) 
                                                   AS valor_retencion, dbo.caj_Caja_Movimiento.cm_valor AS valor_a_pagar, isnull(cp_orden_pago_cancelaciones.MontoAplicado, dbo.caj_Caja_Movimiento.cm_valor) AS valor_a_aplicar, 
                                                   isnull(cp_orden_giro.co_observacion, dbo.caj_Caja_Movimiento.cm_observacion), dbo.cp_conciliacion_Caja.Saldo_cont_al_periodo, dbo.cp_conciliacion_Caja.Ingresos, 
                                                   ABS(dbo.cp_conciliacion_Caja.Total_fact_vale) AS Total_fact_vale, dbo.cp_conciliacion_Caja.Dif_x_pagar_o_cobrar, 'VALE' AS TIPO, dbo.cp_conciliacion_Caja.Fecha_ini, dbo.cp_conciliacion_Caja.Fecha_fin, 
                                                   op.Valor_a_pagar AS valor_a_reponer, dbo.caj_Caja.ca_Descripcion AS NombreCaja, dbo.caj_Caja_Movimiento_Tipo.tm_descripcion, dbo.cp_conciliacion_Caja.IdUsuarioCreacion, U.Nombre AS NombreUsuario, 
                                                   dbo.tb_sucursal.Su_Descripcion, ISNULL(dbo.cp_conciliacion_Caja.SecuenciaCaja, 0) AS SecuenciaCaja, caj_Caja_Movimiento.SecuenciaCaja AS SecuenciaVale
                          FROM            dbo.cp_orden_giro WITH (nolock) INNER JOIN
                                                   dbo.cp_orden_pago_cancelaciones WITH (nolock) ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_orden_pago_cancelaciones.IdEmpresa_cxp AND 
                                                   dbo.cp_orden_giro.IdTipoCbte_Ogiro = dbo.cp_orden_pago_cancelaciones.IdTipoCbte_cxp AND dbo.cp_orden_giro.IdCbteCble_Ogiro = dbo.cp_orden_pago_cancelaciones.IdCbteCble_cxp RIGHT OUTER JOIN
                                                   dbo.cp_conciliacion_Caja INNER JOIN
                                                   dbo.cp_conciliacion_Caja_det_x_ValeCaja WITH (nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa AND 
                                                   dbo.cp_conciliacion_Caja.IdConciliacion_Caja = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdConciliacion_Caja INNER JOIN
                                                   dbo.caj_Caja_Movimiento WITH (nolock) ON dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja = dbo.caj_Caja_Movimiento.IdEmpresa AND 
                                                   dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdCbteCble_movcaja = dbo.caj_Caja_Movimiento.IdCbteCble AND 
                                                   dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja = dbo.caj_Caja_Movimiento.IdTipocbte INNER JOIN
                                                   dbo.ct_cbtecble WITH (nolock) ON dbo.caj_Caja_Movimiento.IdEmpresa = dbo.ct_cbtecble.IdEmpresa AND dbo.caj_Caja_Movimiento.IdTipocbte = dbo.ct_cbtecble.IdTipoCbte AND 
                                                   dbo.caj_Caja_Movimiento.IdCbteCble = dbo.ct_cbtecble.IdCbteCble LEFT OUTER JOIN
                                                   dbo.caj_Caja_Movimiento_Tipo ON dbo.caj_Caja_Movimiento_Tipo.IdEmpresa = dbo.caj_Caja_Movimiento.IdEmpresa AND 
                                                   dbo.caj_Caja_Movimiento_Tipo.IdTipoMovi = dbo.caj_Caja_Movimiento.IdTipoMovi INNER JOIN
                                                   dbo.tb_persona ON dbo.caj_Caja_Movimiento.IdPersona = dbo.tb_persona.IdPersona LEFT OUTER JOIN
                                                       (SELECT        IdEmpresa, IdOrdenPago, Valor_a_pagar
                                                         FROM            dbo.cp_orden_pago_det(NOLOCK)) AS op ON op.IdEmpresa = dbo.cp_conciliacion_Caja.IdEmpresa AND op.IdOrdenPago = dbo.cp_conciliacion_Caja.IdOrdenPago_op INNER JOIN
                                                   dbo.caj_Caja WITH (nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.caj_Caja.IdEmpresa AND dbo.cp_conciliacion_Caja.IdCaja = dbo.caj_Caja.IdCaja INNER JOIN
                                                   dbo.tb_sucursal WITH (nolock) ON dbo.caj_Caja.IdEmpresa = dbo.tb_sucursal.IdEmpresa AND dbo.caj_Caja.IdSucursal = dbo.tb_sucursal.IdSucursal ON 
                                                   dbo.cp_orden_pago_cancelaciones.IdEmpresa_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja AND 
                                                   dbo.cp_orden_pago_cancelaciones.IdCbteCble_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdCbteCble_movcaja AND 
                                                   dbo.cp_orden_pago_cancelaciones.IdTipoCbte_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja LEFT OUTER JOIN
                                                   dbo.seg_usuario AS U WITH (nolock) ON U.IdUsuario = dbo.cp_conciliacion_Caja.IdUsuarioCreacion LEFT JOIN
                                                       (SELECT        c.IdEmpresa_Ogiro, c.IdTipoCbte_Ogiro, c.IdCbteCble_Ogiro, sum(d .re_valor_retencion) ValorRetencion
                                                         FROM            cp_retencion_det AS d WITH (nolock) INNER JOIN
                                                                                   cp_retencion AS c WITH (nolock) ON c.IdEmpresa = d .IdEmpresa AND c.IdRetencion = d .IdRetencion
                                                         GROUP BY c.IdEmpresa_Ogiro, c.IdTipoCbte_Ogiro, c.IdCbteCble_Ogiro) r ON cp_orden_giro.IdEmpresa = r.IdEmpresa_Ogiro AND cp_orden_giro.IdTipoCbte_Ogiro = r.IdTipoCbte_Ogiro AND 
                                                   cp_orden_giro.IdCbteCble_Ogiro = r.IdCbteCble_Ogiro) A
GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPaneCount', @value = 1, @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCAJ_002';


GO
EXECUTE sp_addextendedproperty @name = N'MS_DiagramPane1', @value = N'[0E232FF0-B466-11cf-A24F-00AA00A3EFFF, 1.00]
Begin DesignProperties = 
   Begin PaneConfigurations = 
      Begin PaneConfiguration = 0
         NumPanes = 4
         Configuration = "(H (1[5] 4[14] 2[63] 3) )"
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
         Left = -715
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
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
         Width = 1500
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
', @level0type = N'SCHEMA', @level0name = N'Academico', @level1type = N'VIEW', @level1name = N'VWCAJ_002';

