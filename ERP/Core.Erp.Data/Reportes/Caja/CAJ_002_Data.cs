using Core.Erp.Info.Reportes.Caja;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Data.Reportes.Caja
{
   public  class CAJ_002_Data
    {
        public List<CAJ_002_Info> get_list(int IdEmpresa, decimal IdConciliacionCaja)
        {
            try
            {
                List<CAJ_002_Info> Lista = new List<CAJ_002_Info>();
                using (SqlConnection connection = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    connection.Open();
                    #region Query
                    string query = "SELECT ISNULL(ROW_NUMBER() OVER (ORDER BY A.IdEmpresa), 0) AS IdRow, A.* " 
                    + " FROM(SELECT dbo.cp_conciliacion_Caja_det.IdEmpresa, dbo.cp_conciliacion_Caja_det.IdConciliacion_Caja, dbo.cp_conciliacion_Caja_det.Secuencia, dbo.cp_conciliacion_Caja_det.IdEmpresa_OGiro, "
                    + " dbo.cp_conciliacion_Caja_det.IdTipoCbte_Ogiro, dbo.cp_conciliacion_Caja_det.IdCbteCble_Ogiro, dbo.cp_orden_giro.co_factura, dbo.tb_persona.pe_nombreCompleto, dbo.cp_orden_giro.co_FechaFactura, "
                    + " dbo.cp_orden_giro.co_total, ISNULL(ret.valor_retencion, 0) AS valor_retencion, dbo.cp_orden_giro.co_total - ISNULL(ret.valor_retencion, 0) AS valor_a_pagar, dbo.cp_conciliacion_Caja_det.Valor_a_aplicar, "
                    + " dbo.cp_orden_giro.co_observacion, dbo.cp_conciliacion_Caja.Saldo_cont_al_periodo, dbo.cp_conciliacion_Caja.Ingresos, ABS(dbo.cp_conciliacion_Caja.Total_fact_vale) AS Total_fact_vale, "
                    + " dbo.cp_conciliacion_Caja.Dif_x_pagar_o_cobrar, 'FACTURA' AS TIPO, dbo.cp_conciliacion_Caja.Fecha_ini, dbo.cp_conciliacion_Caja.Fecha_fin, op.Valor_a_pagar AS valor_a_reponer, "
                    + " dbo.caj_Caja.ca_Descripcion AS NombreCaja, '' AS tm_descripcion, dbo.cp_conciliacion_Caja.IdUsuarioCreacion, U.Nombre AS NombreUsuario, tb_sucursal.Su_Descripcion, ISNULL(dbo.cp_conciliacion_Caja.SecuenciaCaja, 0) "
                    + " SecuenciaCaja, NULL AS SecuenciaVale "
                    + " FROM dbo.cp_conciliacion_Caja WITH(nolock) INNER JOIN "
                    + " dbo.cp_conciliacion_Caja_det WITH(nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.cp_conciliacion_Caja_det.IdEmpresa AND "
                    + " dbo.cp_conciliacion_Caja.IdConciliacion_Caja = dbo.cp_conciliacion_Caja_det.IdConciliacion_Caja INNER JOIN "
                    + " dbo.cp_orden_giro WITH(nolock) ON dbo.cp_conciliacion_Caja_det.IdEmpresa_OGiro = dbo.cp_orden_giro.IdEmpresa AND dbo.cp_conciliacion_Caja_det.IdCbteCble_Ogiro = dbo.cp_orden_giro.IdCbteCble_Ogiro AND "
                    + " dbo.cp_conciliacion_Caja_det.IdTipoCbte_Ogiro = dbo.cp_orden_giro.IdTipoCbte_Ogiro INNER JOIN "
                    + " dbo.cp_proveedor WITH(nolock) ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_proveedor.IdEmpresa AND dbo.cp_orden_giro.IdProveedor = dbo.cp_proveedor.IdProveedor INNER JOIN "
                    + " dbo.tb_persona WITH(nolock) ON dbo.cp_proveedor.IdPersona = dbo.tb_persona.IdPersona LEFT OUTER JOIN "
                    + " (SELECT cp_orden_giro_1.IdEmpresa, cp_orden_giro_1.IdTipoCbte_Ogiro, cp_orden_giro_1.IdCbteCble_Ogiro, SUM(dbo.cp_retencion_det.re_valor_retencion) AS valor_retencion "
                    + " FROM dbo.cp_orden_giro(nolock) AS cp_orden_giro_1 INNER JOIN "
                    + " dbo.cp_retencion WITH(NOLOCK) ON cp_orden_giro_1.IdEmpresa = dbo.cp_retencion.IdEmpresa_Ogiro AND cp_orden_giro_1.IdCbteCble_Ogiro = dbo.cp_retencion.IdCbteCble_Ogiro AND "
                    + " cp_orden_giro_1.IdTipoCbte_Ogiro = dbo.cp_retencion.IdTipoCbte_Ogiro INNER JOIN "
                    + " dbo.cp_retencion_det WITH(nolock) ON dbo.cp_retencion.IdEmpresa = dbo.cp_retencion_det.IdEmpresa AND dbo.cp_retencion.IdRetencion = dbo.cp_retencion_det.IdRetencion "
                    + " GROUP BY cp_orden_giro_1.IdEmpresa, cp_orden_giro_1.IdTipoCbte_Ogiro, cp_orden_giro_1.IdCbteCble_Ogiro) AS ret ON dbo.cp_orden_giro.IdEmpresa = ret.IdEmpresa AND "
                    + " dbo.cp_orden_giro.IdTipoCbte_Ogiro = ret.IdTipoCbte_Ogiro AND dbo.cp_orden_giro.IdCbteCble_Ogiro = ret.IdCbteCble_Ogiro LEFT OUTER JOIN "
                    + " (SELECT IdEmpresa, IdOrdenPago, Valor_a_pagar "
                    + " FROM dbo.cp_orden_pago_det(nolock)) AS op ON op.IdEmpresa = dbo.cp_conciliacion_Caja.IdEmpresa AND op.IdOrdenPago = dbo.cp_conciliacion_Caja.IdOrdenPago_op INNER JOIN "
                    + " dbo.caj_Caja WITH(nolock) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.caj_Caja.IdEmpresa AND dbo.cp_conciliacion_Caja.IdCaja = dbo.caj_Caja.IdCaja INNER JOIN "
                    + " dbo.tb_sucursal WITH(nolock) ON dbo.caj_Caja.IdEmpresa = dbo.tb_sucursal.IdEmpresa AND dbo.caj_Caja.IdSucursal = dbo.tb_sucursal.IdSucursal LEFT JOIN "
                    + " dbo.caj_Caja_Movimiento_Tipo WITH(NOLOCK) ON dbo.cp_orden_giro.IdEmpresa = dbo.caj_Caja_Movimiento_Tipo.IdEmpresa AND dbo.cp_orden_giro.IdTipoMovi = dbo.caj_Caja_Movimiento_Tipo.IdTipoMovi LEFT OUTER JOIN "
                    + " dbo.seg_usuario AS U WITH(NOLOCK) ON U.IdUsuario = dbo.cp_conciliacion_Caja.IdUsuarioCreacion "
                    + " UNION ALL "
                    + " SELECT dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa, dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdConciliacion_Caja, dbo.cp_conciliacion_Caja_det_x_ValeCaja.Secuencia, "
                    + " dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja, dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja, dbo.caj_Caja_Movimiento.SecuenciaCaja AS IdCbteCble_movcaja, "
                    + " cp_orden_giro.co_factura AS co_factura, dbo.tb_persona.pe_nombreCompleto, dbo.caj_Caja_Movimiento.cm_fecha, isnull(dbo.cp_orden_giro.co_total, dbo.caj_Caja_Movimiento.cm_valor), isnull(r.ValorRetencion, 0) "
                    + " AS valor_retencion, dbo.caj_Caja_Movimiento.cm_valor AS valor_a_pagar, isnull(cp_orden_pago_cancelaciones.MontoAplicado, dbo.caj_Caja_Movimiento.cm_valor) AS valor_a_aplicar, isnull(cp_orden_giro.co_observacion, "
                    + " dbo.caj_Caja_Movimiento.cm_observacion), dbo.cp_conciliacion_Caja.Saldo_cont_al_periodo, dbo.cp_conciliacion_Caja.Ingresos, ABS(dbo.cp_conciliacion_Caja.Total_fact_vale) AS Total_fact_vale, "
                    + " dbo.cp_conciliacion_Caja.Dif_x_pagar_o_cobrar, 'VALE' AS TIPO, dbo.cp_conciliacion_Caja.Fecha_ini, dbo.cp_conciliacion_Caja.Fecha_fin, op.Valor_a_pagar AS valor_a_reponer, dbo.caj_Caja.ca_Descripcion AS NombreCaja, "
                    + " dbo.caj_Caja_Movimiento_Tipo.tm_descripcion, dbo.cp_conciliacion_Caja.IdUsuarioCreacion, U.Nombre AS NombreUsuario, dbo.tb_sucursal.Su_Descripcion, ISNULL(dbo.cp_conciliacion_Caja.SecuenciaCaja, 0) "
                    + " AS SecuenciaCaja, caj_Caja_Movimiento.SecuenciaCaja AS SecuenciaVale "
                    + " FROM dbo.cp_orden_giro WITH(NOLOCK) INNER JOIN "
                    + " dbo.cp_orden_pago_cancelaciones WITH(NOLOCK) ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_orden_pago_cancelaciones.IdEmpresa_cxp AND "
                    + " dbo.cp_orden_giro.IdTipoCbte_Ogiro = dbo.cp_orden_pago_cancelaciones.IdTipoCbte_cxp AND dbo.cp_orden_giro.IdCbteCble_Ogiro = dbo.cp_orden_pago_cancelaciones.IdCbteCble_cxp RIGHT OUTER JOIN "
                    + " dbo.cp_conciliacion_Caja WITH(NOLOCK) INNER JOIN "
                    + " dbo.cp_conciliacion_Caja_det_x_ValeCaja WITH(NOLOCK) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa AND "
                    + " dbo.cp_conciliacion_Caja.IdConciliacion_Caja = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdConciliacion_Caja INNER JOIN "
                    + " dbo.caj_Caja_Movimiento WITH(NOLOCK) ON dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja = dbo.caj_Caja_Movimiento.IdEmpresa AND "
                    + " dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdCbteCble_movcaja = dbo.caj_Caja_Movimiento.IdCbteCble AND dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja = dbo.caj_Caja_Movimiento.IdTipocbte INNER JOIN "
                    + " dbo.ct_cbtecble WITH(NOLOCK) ON dbo.caj_Caja_Movimiento.IdEmpresa = dbo.ct_cbtecble.IdEmpresa AND dbo.caj_Caja_Movimiento.IdTipocbte = dbo.ct_cbtecble.IdTipoCbte AND "
                    + " dbo.caj_Caja_Movimiento.IdCbteCble = dbo.ct_cbtecble.IdCbteCble LEFT OUTER JOIN "
                    + " dbo.caj_Caja_Movimiento_Tipo WITH(NOLOCK) ON dbo.caj_Caja_Movimiento_Tipo.IdEmpresa = dbo.caj_Caja_Movimiento.IdEmpresa AND dbo.caj_Caja_Movimiento_Tipo.IdTipoMovi = dbo.caj_Caja_Movimiento.IdTipoMovi INNER JOIN "
                    + " dbo.tb_persona WITH(NOLOCK) ON dbo.caj_Caja_Movimiento.IdPersona = dbo.tb_persona.IdPersona LEFT OUTER JOIN "
                    + " (SELECT IdEmpresa, IdOrdenPago, Valor_a_pagar "
                    + " FROM dbo.cp_orden_pago_det(nolock)) AS op ON op.IdEmpresa = dbo.cp_conciliacion_Caja.IdEmpresa AND op.IdOrdenPago = dbo.cp_conciliacion_Caja.IdOrdenPago_op INNER JOIN "
                    + " dbo.caj_Caja WITH(NOLOCK) ON dbo.cp_conciliacion_Caja.IdEmpresa = dbo.caj_Caja.IdEmpresa AND dbo.cp_conciliacion_Caja.IdCaja = dbo.caj_Caja.IdCaja INNER JOIN "
                    + " dbo.tb_sucursal WITH(NOLOCK) ON dbo.caj_Caja.IdEmpresa = dbo.tb_sucursal.IdEmpresa AND dbo.caj_Caja.IdSucursal = dbo.tb_sucursal.IdSucursal ON "
                    + " dbo.cp_orden_pago_cancelaciones.IdEmpresa_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdEmpresa_movcaja AND "
                    + " dbo.cp_orden_pago_cancelaciones.IdCbteCble_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdCbteCble_movcaja AND "
                    + " dbo.cp_orden_pago_cancelaciones.IdTipoCbte_pago = dbo.cp_conciliacion_Caja_det_x_ValeCaja.IdTipocbte_movcaja LEFT OUTER JOIN "
                    + " dbo.seg_usuario AS U ON U.IdUsuario = dbo.cp_conciliacion_Caja.IdUsuarioCreacion LEFT JOIN "
                    + " (SELECT c.IdEmpresa_Ogiro, c.IdTipoCbte_Ogiro, c.IdCbteCble_Ogiro, sum(d.re_valor_retencion) ValorRetencion "
                    + " FROM cp_retencion_det(nolock) AS d INNER JOIN "
                    + " cp_retencion AS c WITH(NOLOCK) ON c.IdEmpresa = d.IdEmpresa AND c.IdRetencion = d.IdRetencion "
                    + " GROUP BY c.IdEmpresa_Ogiro, c.IdTipoCbte_Ogiro, c.IdCbteCble_Ogiro) r ON cp_orden_giro.IdEmpresa = r.IdEmpresa_Ogiro AND cp_orden_giro.IdTipoCbte_Ogiro = r.IdTipoCbte_Ogiro AND "
                    + " cp_orden_giro.IdCbteCble_Ogiro = r.IdCbteCble_Ogiro) A "
                    + " where a.IdEmpresa = "+IdEmpresa.ToString()+" and a.IdConciliacion_Caja = "+IdConciliacionCaja.ToString();
                    #endregion
                    SqlCommand command = new SqlCommand(query, connection);
                    command.CommandTimeout = 0;
                    SqlDataReader reader = command.ExecuteReader();

                    while (reader.Read())
                    {
                        Lista.Add(new CAJ_002_Info
                        {
                            IdEmpresa = Convert.ToInt32(reader["IdEmpresa"]),
                            IdRow = Convert.ToInt32(reader["IdRow"]),
                            IdConciliacion_Caja = Convert.ToInt32(reader["IdConciliacion_Caja"]),
                            Secuencia = Convert.ToInt32(reader["Secuencia"]),
                            IdEmpresa_OGiro = Convert.ToInt32(reader["IdEmpresa_OGiro"]),
                            IdCbteCble_Ogiro = Convert.ToInt32(reader["IdCbteCble_Ogiro"]),
                            IdTipoCbte_Ogiro = Convert.ToInt32(reader["IdTipoCbte_Ogiro"]),
                            co_factura = string.IsNullOrEmpty(reader["co_factura"].ToString())? null : reader["co_factura"].ToString(),
                            pe_nombreCompleto = reader["pe_nombreCompleto"].ToString(),
                            co_FechaFactura = Convert.ToDateTime(reader["co_FechaFactura"]),
                            co_total = Convert.ToDouble(reader["co_total"]),
                            valor_retencion = Convert.ToDouble(reader["valor_retencion"]),
                            valor_a_pagar = Convert.ToDouble(reader["valor_a_pagar"]),
                            valor_a_reponer = string.IsNullOrEmpty(reader["valor_a_reponer"].ToString()) ? (double?)null : Convert.ToDouble(reader["valor_a_reponer"]),
                            Valor_a_aplicar = Convert.ToDouble(reader["Valor_a_aplicar"]),
                            co_observacion = string.IsNullOrEmpty(reader["co_observacion"].ToString()) ? null : reader["co_observacion"].ToString(),
                            Saldo_cont_al_periodo = Convert.ToDouble(reader["Saldo_cont_al_periodo"]),
                            Ingresos = Convert.ToDouble(reader["Ingresos"]),
                            Total_fact_vale = string.IsNullOrEmpty(reader["Total_fact_vale"].ToString()) ? (double?)null : Convert.ToDouble(reader["Total_fact_vale"]),
                            Dif_x_pagar_o_cobrar = Convert.ToDouble(reader["Dif_x_pagar_o_cobrar"]),
                            TIPO = reader["TIPO"].ToString(),
                            Fecha_fin = string.IsNullOrEmpty(reader["Fecha_fin"].ToString()) ? (DateTime?)null : Convert.ToDateTime(reader["Fecha_fin"]),
                            Fecha_ini = string.IsNullOrEmpty(reader["Fecha_ini"].ToString()) ? (DateTime?)null : Convert.ToDateTime(reader["Fecha_ini"]),
                            NombreCaja = reader["NombreCaja"].ToString(),
                            tm_descripcion = string.IsNullOrEmpty(reader["tm_descripcion"].ToString()) ? null : reader["tm_descripcion"].ToString(),
                            IdUsuarioCreacion = string.IsNullOrEmpty(reader["IdUsuarioCreacion"].ToString()) ? null : reader["IdUsuarioCreacion"].ToString(),
                            NombreUsuario = string.IsNullOrEmpty(reader["NombreUsuario"].ToString()) ? null : reader["NombreUsuario"].ToString(),
                            Su_Descripcion = reader["Su_Descripcion"].ToString(),
                            SecuenciaCaja = string.IsNullOrEmpty(reader["SecuenciaCaja"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["SecuenciaCaja"]),
                            SecuenciaVale = string.IsNullOrEmpty(reader["SecuenciaVale"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["SecuenciaVale"])
                        });
                    }
                }
                #region Anterior
                //using (Entities_reportes Context = new Entities_reportes())
                //{
                //    Lista = (from q in Context.VWCAJ_002
                //             where q.IdEmpresa == IdEmpresa
                //             && q.IdConciliacion_Caja == IdConciliacionCaja
                //             select new CAJ_002_Info
                //             {
                //                 IdEmpresa = q.IdEmpresa,
                //                 IdRow = q.IdRow,
                //                 IdConciliacion_Caja = q.IdConciliacion_Caja,
                //                 Secuencia = q.Secuencia,
                //                 IdEmpresa_OGiro = q.IdEmpresa_OGiro,
                //                 IdCbteCble_Ogiro = q.IdCbteCble_Ogiro ?? 0,
                //                 IdTipoCbte_Ogiro = q.IdTipoCbte_Ogiro,
                //                 co_factura = q.co_factura,
                //                 pe_nombreCompleto = q.pe_nombreCompleto,
                //                 co_FechaFactura = q.co_FechaFactura,
                //                 co_total = q.co_total,
                //                 valor_retencion = q.valor_retencion,
                //                 valor_a_pagar = q.valor_a_pagar,
                //                 valor_a_reponer = q.valor_a_reponer,
                //                 Valor_a_aplicar = q.Valor_a_aplicar,
                //                 co_observacion = q.co_observacion,
                //                 Saldo_cont_al_periodo = q.Saldo_cont_al_periodo,
                //                 Ingresos = q.Ingresos,
                //                 Total_fact_vale = q.Total_fact_vale,
                //                 Dif_x_pagar_o_cobrar = q.Dif_x_pagar_o_cobrar,
                //                 TIPO = q.TIPO,
                //                 Fecha_fin = q.Fecha_fin,
                //                 Fecha_ini = q.Fecha_ini,
                //                 NombreCaja = q.NombreCaja,
                //                 tm_descripcion = q.tm_descripcion,
                //                 IdUsuarioCreacion = q.IdUsuarioCreacion,
                //                 NombreUsuario = q.NombreUsuario,
                //                 Su_Descripcion =  q.Su_Descripcion,
                //                 SecuenciaCaja = q.SecuenciaCaja,
                //                 SecuenciaVale = q.SecuenciaVale
                //             }).ToList();
                //}
                #endregion
                return Lista;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
