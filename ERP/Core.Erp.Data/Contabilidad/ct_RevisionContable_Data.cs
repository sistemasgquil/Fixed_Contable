using Core.Erp.Info.Contabilidad;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;

namespace Core.Erp.Data.Contabilidad
{
    public class ct_RevisionContable_Data
    {
        public List<ct_RevisionContableFacturas_Info> get_list_facturas(int IdEmpresa, DateTime FechaIni, DateTime FechaFin)
        {
            try
            {
                List<ct_RevisionContableFacturas_Info> Lista;
                FechaIni = FechaIni.Date;
                FechaFin = FechaFin.Date;
                using (Entities_contabilidad db = new Entities_contabilidad())
                {
                    Lista = db.vwct_RevisionContableFacturas.Where(q => q.IdEmpresa == IdEmpresa && FechaIni <= q.vt_fecha && q.vt_fecha <= FechaFin).Select(q => new ct_RevisionContableFacturas_Info
                    {
                        IdEmpresa = q.IdEmpresa,
                        IdSucursal = q.IdSucursal,
                        IdBodega = q.IdBodega,
                        IdCbteVta = q.IdCbteVta,
                        ct_IdEmpresa = q.ct_IdEmpresa,
                        ct_IdTipoCbte = q.ct_IdTipoCbte,
                        ct_IdCbteCble = q.ct_IdCbteCble,
                        Nombres = q.Nombres,
                        Referencia = q.Referencia,
                        vt_fecha = q.vt_fecha,
                        TotalModulo = q.TotalModulo,
                        TotalContabilidad = q.TotalContabilidad,
                        Diferencia = q.Diferencia
                    }).ToList();
                }
                Lista.ForEach(q => q.IdSecuencia = Convert.ToDecimal(q.IdEmpresa.ToString("00") + q.IdSucursal.ToString("00") + q.IdBodega.ToString("00") + q.IdCbteVta.ToString("00000000")));
                return Lista;
            }
            catch (Exception)
            {
                throw;
            }            
        }

        public List<ct_RevisionContableRetencion_Info> GetListRetenciones(int IdEmpresa, DateTime FechaIni, DateTime FechaFin)
        {
            try
            {
                List<ct_RevisionContableRetencion_Info> Lista = new List<ct_RevisionContableRetencion_Info>();
                using (SqlConnection con = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    con.Open();
                    SqlCommand com = new SqlCommand();
                    com.Connection = con;
                    com.CommandText = "declare @IdEmpresa int = "+IdEmpresa.ToString()+", "
                                    + " @StartDate date = datefromparts("+FechaIni.Year.ToString()+", "+FechaIni.Month.ToString()+", "+FechaIni.Day.ToString()+"),"
                                    + " @Enddate date = datefromparts(" + FechaFin.Year.ToString() + ", " + FechaFin.Month.ToString() + ", " + FechaFin.Day.ToString() + ")"
                                    + " select a.IdEmpresa, a.IdRetencion, a.fecha, a.Proveedor, a.Factura, a.Retencion, 'PROV: ' + Proveedor + ' FAC: ' + Factura + ' RET: ' + Retencion Observacion,"
                                    + " a.ct_IdTipoCbte, a.ct_IdCbteCble, a.IdSucursal"
                                    + " from("
                                    + " select a.IdEmpresa, a.IdRetencion, a.IdSucursal, d.ct_IdTipoCbte, d.ct_IdCbteCble, a.fecha, c.IdCtaCble, g.pe_nombreCompleto Proveedor,"
                                    + " e.co_serie + '-' + e.co_factura Factura,"
                                    + " a.serie1 + '-' + a.serie2 + '-' + a.NumRetencion Retencion,"
                                    + " sum(b.re_valor_retencion) ValorRetencion, Isnull(d.ValorContabilidad, 0) ValorContabilidad"
                                    + " from cp_retencion as a with(nolock) left join"
                                    + " cp_retencion_det as b with(nolock) on a.IdEmpresa = b.IdEmpresa and a.IdRetencion = b.IdRetencion LEFT JOIN"
                                    + " cp_codigo_SRI_x_CtaCble as c with(nolock) on b.IdEmpresa = c.IdEmpresa and b.IdCodigo_SRI = c.idCodigo_SRI left join"
                                    + " ("
                                    + " select a.rt_IdEmpresa, a.rt_IdRetencion, a.ct_IdTipoCbte, a.ct_IdCbteCble, b.IdCtaCble, ABS(sum(b.dc_Valor)) ValorContabilidad"
                                    + " from cp_retencion_x_ct_cbtecble as a with(nolock) left join"
                                    + " ct_cbtecble_det as b with(nolock) on a.rt_IdEmpresa = b.IdEmpresa and a.ct_IdTipoCbte = b.IdTipoCbte and a.ct_IdCbteCble = b.IdCbteCble"
                                    + " group by a.rt_IdEmpresa, a.rt_IdRetencion, b.IdCtaCble, a.ct_IdTipoCbte, a.ct_IdCbteCble"
                                    + " ) as d ON a.IdEmpresa = d.rt_IdEmpresa and a.IdRetencion = d.rt_IdRetencion and c.IdCtaCble = d.IdCtaCble left join"
                                    + " cp_orden_giro as e with(nolock) on e.IdEmpresa = a.IdEmpresa_Ogiro and e.IdTipoCbte_Ogiro = a.IdTipoCbte_Ogiro and a.IdCbteCble_Ogiro = e.IdCbteCble_Ogiro left join"
                                    + " cp_proveedor as f with(nolock) on f.IdEmpresa = e.IdEmpresa and f.IdProveedor = e.IdProveedor left join"
                                    + " tb_persona as g with(nolock) on g.IdPersona = f.IdPersona"
                                    + " where a.Estado = 'A'"
                                    + " and a.IdEmpresa = @IdEmpresa"
                                    + " and a.fecha between @StartDate and @Enddate"
                                    + " and c.IdCtaCble is not null"
                                    + " group by a.IdEmpresa, a.IdRetencion, a.IdSucursal, c.IdCtaCble, d.ValorContabilidad, a.fecha, g.pe_nombreCompleto, e.co_serie + '-' + e.co_factura, a.serie1 + '-' + a.serie2 + '-' + a.NumRetencion, d.ct_IdTipoCbte, d.ct_IdCbteCble"
                                    + " having round(isnull(sum(b.re_valor_retencion), 0) - isnull(d.ValorContabilidad, 0), 2) <> 0"
                                    + " )a"
                                    + " group by a.IdEmpresa, a.IdRetencion, a.IdSucursal, a.fecha, a.Proveedor, a.Factura, a.Retencion,a.ct_IdTipoCbte, a.ct_IdCbteCble";
                    SqlDataReader reader = com.ExecuteReader();
                    while (reader.Read())
                    {
                        Lista.Add(new ct_RevisionContableRetencion_Info
                        {
                            IdEmpresa = reader["IdEmpresa"] == DBNull.Value ? 0 : Convert.ToInt32(reader["IdEmpresa"]),
                            IdRetencion = reader["IdRetencion"] == DBNull.Value ? 0 : Convert.ToDecimal(reader["IdRetencion"]),
                            IdSucursal = reader["IdSucursal"] == DBNull.Value ? 0 : Convert.ToInt32(reader["IdSucursal"]),
                            Fecha = reader["Fecha"] == DBNull.Value ? DateTime.Now.Date : Convert.ToDateTime(reader["Fecha"]),
                            Proveedor = reader["Proveedor"] == DBNull.Value ? "" : Convert.ToString(reader["Proveedor"]),
                            Factura = reader["Factura"] == DBNull.Value ? "" : Convert.ToString(reader["Factura"]),
                            Retencion = reader["Retencion"] == DBNull.Value ? "" : Convert.ToString(reader["Retencion"]),
                            Observacion = reader["Observacion"] == DBNull.Value ? "" : Convert.ToString(reader["Observacion"]),
                            IdTipoCbte = reader["ct_IdTipoCbte"] == DBNull.Value ? 0 : Convert.ToInt32(reader["ct_IdTipoCbte"]),
                            IdCbteCble = reader["ct_IdCbteCble"] == DBNull.Value ? 0 : Convert.ToDecimal(reader["ct_IdCbteCble"])
                        });
                    }
                }
                return Lista;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
