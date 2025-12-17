using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Core.Erp.Data.General;
using Core.Erp.Info.CuentasPorPagar;
using Core.Erp.Info.General;
using Core.Erp.Info.Helps;
using Core.Erp.Data.Contabilidad;
using Core.Erp.Data.Facturacion;
using System.Data.SqlClient;

namespace Core.Erp.Data.CuentasPorPagar
{
   public class cp_retencion_Data
    {
        tb_sis_Documento_Tipo_Talonario_Data odata_talonario = new tb_sis_Documento_Tipo_Talonario_Data();
        tb_sis_Documento_Tipo_Talonario_Info info_documento = new tb_sis_Documento_Tipo_Talonario_Info();
        cp_proveedor_Data data_proveedor = new cp_proveedor_Data();
        fa_PuntoVta_Data odata_pto = new fa_PuntoVta_Data();
        public List<cp_retencion_Info> get_list(int IdEmpresa, int IdSucursal, DateTime fecha_ini, DateTime fecha_fin,bool mostrar_anulados)
        {
            try
            {

                List<cp_retencion_Info> lista = new List<cp_retencion_Info>();
                fecha_ini = fecha_ini.Date;
                fecha_fin = fecha_fin.Date;

                int IdSucursalIni = IdSucursal;
                int IdSucursalFin = IdSucursal == 0 ? 9999 : IdSucursal;
                using (SqlConnection connection = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    connection.Open();
                    SqlCommand command = new SqlCommand();
                    command.Connection = connection;
                    command.CommandText = "SELECT dbo.cp_retencion.IdEmpresa, dbo.cp_retencion.IdRetencion, dbo.cp_retencion.CodDocumentoTipo, dbo.cp_retencion.serie1, dbo.cp_retencion.serie2, dbo.cp_retencion.NumRetencion, dbo.cp_retencion.NAutorizacion, "
                  + " dbo.cp_retencion.Fecha_Autorizacion, dbo.cp_retencion.fecha, dbo.cp_retencion.observacion, dbo.cp_orden_giro.co_serie, dbo.cp_orden_giro.co_factura, dbo.cp_orden_giro.co_subtotal_iva, dbo.cp_orden_giro.co_subtotal_siniva, "
                  + " dbo.cp_orden_giro.co_baseImponible, dbo.cp_orden_giro.co_valoriva, dbo.tb_persona.pe_apellido, dbo.tb_persona.pe_nombre, dbo.tb_persona.pe_razonSocial, dbo.cp_retencion_x_ct_cbtecble.ct_IdTipoCbte, "
                  + " dbo.cp_retencion_x_ct_cbtecble.ct_IdCbteCble, dbo.cp_proveedor.IdProveedor, dbo.cp_proveedor.pr_direccion, dbo.cp_proveedor.pr_correo, dbo.cp_retencion.Estado, dbo.tb_persona.pe_nombreCompleto, dbo.cp_retencion.IdEmpresa_Ogiro, dbo.cp_retencion.IdCbteCble_Ogiro, "
                  + " dbo.cp_retencion.IdTipoCbte_Ogiro, dbo.cp_orden_giro.IdSucursal, dbo.cp_orden_giro.IdSucursal_cxp, dbo.cp_retencion.IdSucursal AS Expr1, dbo.cp_retencion.IdPuntoVta, dbo.cp_retencion.Generado, "
                  + " dbo.cp_retencion.aprobada_enviar_sri, case when dbo.cp_retencion.Estado = 'A' then cast(1 as bit) else cast(0 as bit) end as EstadoBool"
                  + " FROM     dbo.cp_proveedor LEFT OUTER JOIN"
                  + " dbo.tb_persona ON dbo.cp_proveedor.IdPersona = dbo.tb_persona.IdPersona RIGHT OUTER JOIN"
                  + " dbo.cp_orden_giro ON dbo.cp_proveedor.IdEmpresa = dbo.cp_orden_giro.IdEmpresa AND dbo.cp_proveedor.IdProveedor = dbo.cp_orden_giro.IdProveedor RIGHT OUTER JOIN"
                  + " dbo.cp_retencion ON dbo.cp_orden_giro.IdEmpresa = dbo.cp_retencion.IdEmpresa_Ogiro AND dbo.cp_orden_giro.IdCbteCble_Ogiro = dbo.cp_retencion.IdCbteCble_Ogiro AND"
                  + " dbo.cp_orden_giro.IdTipoCbte_Ogiro = dbo.cp_retencion.IdTipoCbte_Ogiro LEFT OUTER JOIN"
                  + " dbo.cp_retencion_x_ct_cbtecble ON dbo.cp_retencion.IdEmpresa = dbo.cp_retencion_x_ct_cbtecble.rt_IdEmpresa AND dbo.cp_retencion.IdRetencion = dbo.cp_retencion_x_ct_cbtecble.rt_IdRetencion"
                  + " where dbo.cp_retencion.IdEmpresa = " + IdEmpresa.ToString() + " and dbo.cp_retencion.Estado = " + (mostrar_anulados ? "dbo.cp_retencion.Estado" : "'A'")
                  + " and dbo.cp_retencion.IdSucursal between " + IdSucursalIni.ToString() + " and " + IdSucursalFin.ToString()
                  + " and dbo.cp_retencion.fecha between datefromparts(" + fecha_ini.Year.ToString() + "," + fecha_ini.Month.ToString() + "," + fecha_ini.Day.ToString() + ") and datefromparts(" + fecha_fin.Year.ToString() + "," + fecha_fin.Month.ToString() + "," + fecha_fin.Day.ToString() + ")order by dbo.cp_retencion.IdRetencion desc";

                    SqlDataReader reader = command.ExecuteReader();
                    while (reader.Read())
                    {
                        lista.Add(new cp_retencion_Info
                        {
                            IdEmpresa = Convert.ToInt32(reader["IdEmpresa"]),
                            IdRetencion = Convert.ToDecimal(reader["IdRetencion"]),
                            pe_apellido = Convert.ToString(reader["pe_apellido"]),
                            pe_nombre = Convert.ToString(reader["pe_nombre"]),
                            pe_razonSocial = Convert.ToString(reader["pe_razonSocial"]),
                            NumRetencion = Convert.ToString(reader["NumRetencion"]),
                            serie1 = Convert.ToString(reader["serie1"]),
                            serie2 = Convert.ToString(reader["serie2"]),
                            co_serie = Convert.ToString(reader["co_serie"]),
                            co_factura = Convert.ToString(reader["co_factura"]),
                            co_baseImponible = reader["co_baseImponible"] == DBNull.Value ? 0 : Convert.ToDouble(reader["co_baseImponible"]),
                            Estado = Convert.ToString(reader["Estado"]),
                            pe_nombreCompleto = Convert.ToString(reader["pe_nombreCompleto"]),
                            fecha = Convert.ToDateTime(reader["fecha"]),
                            NAutorizacion = Convert.ToString(reader["NAutorizacion"]),
                            EstadoBool = Convert.ToBoolean(reader["EstadoBool"]),
                            pr_direccion = string.IsNullOrEmpty(reader["pr_direccion"].ToString()) ? null : reader["pr_direccion"].ToString(),
                            pr_correo = string.IsNullOrEmpty(reader["pr_correo"].ToString()) ? null : reader["pr_correo"].ToString(),
                            Retencion = Convert.ToString(reader["serie1"]) +"-"+ Convert.ToString(reader["serie2"])+"-"+ Convert.ToString(reader["NumRetencion"]),
                            NumFactura = Convert.ToString(reader["co_serie"]) + "-"+ Convert.ToString(reader["co_factura"]),
                        });
                    }
                    reader.Close();
                }

                return lista;
            }
            catch (Exception )
            {
               
                throw ;
            }
        }
        public cp_retencion_Info get_info(int IdEmpresa, decimal IdRetencion)
        {
            try
            {
                cp_retencion_Info info = new cp_retencion_Info();
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    vwcp_retencion Entity = Context.vwcp_retencion.FirstOrDefault(q => q.IdEmpresa == IdEmpresa & q.IdRetencion==IdRetencion);
                    if (Entity == null) return null;
                    info = new cp_retencion_Info
                    {
                        IdEmpresa = Entity.IdEmpresa,
                        IdProveedor = Entity.IdProveedor,
                        ct_IdTipoCbte = Entity.ct_IdTipoCbte,
                        ct_IdCbteCble = Entity.ct_IdCbteCble,
                        IdRetencion = Entity.IdRetencion,
                        CodDocumentoTipo = Entity.CodDocumentoTipo,
                        serie1 = Entity.serie1,
                        serie2 = Entity.serie2,
                        NumRetencion = Entity.NumRetencion,
                        NAutorizacion = Entity.NAutorizacion,
                        observacion = Entity.observacion,
                        fecha = Convert.ToDateTime(Entity.fecha.ToShortDateString()),
                        co_baseImponible = Entity.co_baseImponible,
                        co_serie = Entity.co_serie,
                        co_factura = Entity.co_factura,
                        co_subtotal_iva = Entity.co_subtotal_iva,
                        co_subtotal_siniva = Entity.co_subtotal_siniva,
                        co_valoriva = Entity.co_valoriva,
                        pe_razonSocial = Entity.pe_razonSocial,
                        IdTipoCbte_Ogiro = Entity.IdTipoCbte_Ogiro,
                        IdCbteCble_Ogiro = Entity.IdCbteCble_Ogiro,
                        IdSucursal_cxp = Entity.IdSucursal_cxp,
                        IdSucursal = Entity.IdSucursal,
                        IdPuntoVta = Entity.IdPuntoVta,

                    };
                }
                return info;
            }
            catch (Exception)
            {
                throw;
            }
        }
        public cp_retencion_Info get_info(int IdEmpresa_Ogiro, decimal IdCbteCble_Ogiro,int IdTipoCbte_Ogiro)
        {
            try
            {
                cp_retencion_Info info = new cp_retencion_Info();
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    cp_retencion Entity = Context.cp_retencion.FirstOrDefault(q => q.IdEmpresa == IdEmpresa_Ogiro & q.IdCbteCble_Ogiro == IdCbteCble_Ogiro && q.IdTipoCbte_Ogiro== IdTipoCbte_Ogiro);
                    if (Entity == null) return null;
                    info = new cp_retencion_Info
                    {
                        IdEmpresa = Entity.IdEmpresa,
                        IdRetencion = Entity.IdRetencion,
                        CodDocumentoTipo = Entity.CodDocumentoTipo,
                        IdTipoCbte_Ogiro=Entity.IdTipoCbte_Ogiro,
                        IdCbteCble_Ogiro=Entity.IdCbteCble_Ogiro,
                        IdEmpresa_Ogiro=Entity.IdEmpresa_Ogiro,
                        serie1 = Entity.serie1,
                        serie2 = Entity.serie2,
                        NumRetencion = Entity.NumRetencion,
                        NAutorizacion = Entity.NAutorizacion,
                        observacion = Entity.observacion,
                        fecha = Convert.ToDateTime(Entity.fecha),
                        IdSucursal = Entity.IdSucursal ?? 0,
                        IdPuntoVta = Entity.IdPuntoVta
                    };
                }
                return info;
            }
            catch (Exception)
            {
                throw;
            }
        }
        public Boolean guardarDB(cp_retencion_Info info)
        {
            Boolean res = true;
            tb_sis_Documento_Tipo_Talonario_Info info_documento = new tb_sis_Documento_Tipo_Talonario_Info();
            tb_sis_Documento_Tipo_Talonario_Data data_talonario = new tb_sis_Documento_Tipo_Talonario_Data();

            var punto_venta = odata_pto.get_info(info.IdEmpresa, info.IdSucursal, info.IdPuntoVta ?? 0);
            if (punto_venta != null)
            {
                if (punto_venta.EsElectronico == true)
                {
                    info_documento = odata_talonario.GetUltimoNoUsado(info.IdEmpresa, punto_venta.codDocumentoTipo, punto_venta.Su_CodigoEstablecimiento, punto_venta.cod_PuntoVta, punto_venta.EsElectronico, true);
                }
                else
                {
                    info_documento.IdEmpresa = info.IdEmpresa;
                    info_documento.CodDocumentoTipo = info.CodDocumentoTipo;
                    info_documento.Establecimiento = info.serie1;
                    info_documento.PuntoEmision = info.serie2;
                    info_documento.NumDocumento = info.NumRetencion;
                    info_documento.IdSucursal = info.IdSucursal;
                    info_documento.Usado = true;

                    data_talonario.modificar_estado_usadoDB(info_documento);                    
                }
                
            }
            
            try
            {
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    var lstf = Context.cp_retencion.Where(q => q.IdEmpresa_Ogiro == info.IdEmpresa && q.IdTipoCbte_Ogiro == info.IdTipoCbte_Ogiro && q.IdCbteCble_Ogiro == info.IdCbteCble_Ogiro).FirstOrDefault();
                    if (lstf != null)
                        return false;
                    
                    Context.cp_retencion.Add(new cp_retencion
                    {
                        IdEmpresa = info.IdEmpresa,
                        IdEmpresa_Ogiro = info.IdEmpresa_Ogiro,
                        IdCbteCble_Ogiro = info.IdCbteCble_Ogiro,
                        IdTipoCbte_Ogiro = info.IdTipoCbte_Ogiro,
                        IdRetencion = info.IdRetencion = get_id(info.IdEmpresa),
                        CodDocumentoTipo = info.CodDocumentoTipo = "RETEN",
                        
                        serie1 = info.serie1 = info_documento == null ? null : info_documento.Establecimiento,
                        serie2 = info.serie2 = info_documento == null ? null : info_documento.PuntoEmision,
                        NumRetencion = info.NumRetencion = info_documento == null ? null : info_documento.NumDocumento,

                        NAutorizacion = info.NAutorizacion,
                        observacion = info.observacion,
                        fecha = info.fecha.Date,
                        Estado = "A",
                        IdPuntoVta = info.IdPuntoVta,
                        IdSucursal = info.IdSucursal,
                        Fecha_Transac = DateTime.Now,
                        IdUsuario = info.IdUsuario,
                    });

                    int Secuencia = 1;
                    foreach (var item in info.detalle)
                    {
                        Context.cp_retencion_det.Add(new cp_retencion_det
                        {
                            IdEmpresa = info.IdEmpresa,
                            IdRetencion = info.IdRetencion,
                            Idsecuencia = Secuencia++,
                            re_tipoRet = item.re_tipoRet,
                            re_Codigo_impuesto=item.re_Codigo_impuesto,
                            re_baseRetencion=(double)item.re_baseRetencion,
                            re_Porcen_retencion= (double)item.re_Porcen_retencion == 0.0001 ? 0: (double)item.re_Porcen_retencion, // by Acueva 2022-03-04
                            re_valor_retencion = (double)item.re_valor_retencion,
                            IdCodigo_SRI=item.IdCodigo_SRI,
                            IdUsuario=info.IdUsuario,
                            re_estado="A"
                        });                        
                    }
                    Context.SaveChanges();

                    if (Math.Round((double)info.detalle.Sum(q=>q.re_valor_retencion),2) > 0.01)
                    {
                        ct_cbtecble_Data odata_ct = new ct_cbtecble_Data();
                        var param = Context.cp_parametros.Where(q => q.IdEmpresa == info.IdEmpresa).FirstOrDefault();
                        var diario = odata_ct.armar_info(info.info_comprobante.lst_ct_cbtecble_det, info.IdEmpresa, info.IdSucursal, (int)param.pa_IdTipoCbte_x_Retencion, 0,
                            "Comprobante contable de retención #" + info.serie1 + " " + info.serie2 + " " + info.NumRetencion
                        , info.fecha);

                        var prov = data_proveedor.get_info(info.IdEmpresa, info.IdProveedor);
                        if (prov != null)
                        {
                            if (diario.cb_Observacion == null)
                                diario.cb_Observacion = "";

                            diario.cb_Observacion = "Prov: " + prov.info_persona.pe_nombreCompleto + " FAC# " + info.co_serie + "-" + info.co_factura + " OBS: " + diario.cb_Observacion;

                        }

                        odata_ct.guardarDB(diario);

                        Context.cp_retencion_x_ct_cbtecble.Add(new cp_retencion_x_ct_cbtecble
                        {
                            rt_IdEmpresa = info.IdEmpresa,
                            rt_IdRetencion = info.IdRetencion,

                            ct_IdEmpresa = diario.IdEmpresa,
                            ct_IdTipoCbte = diario.IdTipoCbte,
                            ct_IdCbteCble = diario.IdCbteCble,
                            Observacion = "Relacion"
                        });
                        Context.SaveChanges();
                    }
                }
            
                return res;
            }
            catch (Exception ex)
            {
                tb_LogError_Data LogData = new tb_LogError_Data();
                LogData.GuardarDB(new tb_LogError_Info { Descripcion = ex.Message, InnerException = ex.InnerException == null ? null : ex.InnerException.Message, Clase = "cp_retencion_Data", Metodo = "guardarDB", IdUsuario = info.IdUsuario });
                return false;
            }
        }
        public bool modificarDB(cp_retencion_Info info)
        {
            try
            {
                int sec = 1;
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    var contact = Context.cp_retencion.FirstOrDefault(minfo => minfo.IdEmpresa == info.IdEmpresa && minfo.IdRetencion == info.IdRetencion);
                    if (contact != null)
                    {
                        if (string.IsNullOrEmpty(contact.NumRetencion))
                        {
                            
                            tb_sis_Documento_Tipo_Talonario_Data odata_talonario = new tb_sis_Documento_Tipo_Talonario_Data();
                            var punto_venta = odata_pto.get_info(info.IdEmpresa, info.IdSucursal, info.IdPuntoVta ?? 0);
                            if (punto_venta != null)
                                info_documento = odata_talonario.GetUltimoNoUsado(info.IdEmpresa, cl_enumeradores.eTipoDocumento.RETEN.ToString(), info.serie1, info.serie2, punto_venta.EsElectronico, true);
                            
                            contact.serie1 = info.serie1 = info_documento == null ? null : info_documento.Establecimiento;
                            contact.serie2 = info.serie2 = info_documento == null ? null : info_documento.PuntoEmision;
                            contact.NumRetencion = info.NumRetencion = info_documento == null ? null : info_documento.NumDocumento;
                            
                        }
                        //contact.IdPuntoVta = info.IdPuntoVta;
                        contact.IdSucursal = info.IdSucursal;
                        contact.fecha = info.fecha;
                        contact.observacion = info.observacion;
                        contact.IdUsuarioUltMod = info.IdUsuarioUltMod;
                        contact.Fecha_UltMod = DateTime.Now;
                        contact.IdUsuarioUltMod = info.IdUsuario;

                        if (info.detalle != null)
                        {
                            var lista = Context.cp_retencion_det.Where(minfo => minfo.IdEmpresa == info.IdEmpresa && minfo.IdRetencion == info.IdRetencion);
                            Context.cp_retencion_det.RemoveRange(lista);

                            foreach (var item in info.detalle)
                            {
                                cp_retencion_det Entity = new cp_retencion_det
                                {
                                    IdEmpresa = info.IdEmpresa,
                                    IdRetencion = info.IdRetencion,
                                    Idsecuencia = sec,
                                    re_tipoRet = item.re_tipoRet,
                                    re_baseRetencion = (double)item.re_baseRetencion,
                                    IdCodigo_SRI = item.IdCodigo_SRI,
                                    re_Codigo_impuesto = item.re_Codigo_impuesto,
                                    re_valor_retencion = Math.Round((double)item.re_valor_retencion, 2, MidpointRounding.AwayFromZero),
                                    re_Porcen_retencion = (double)item.re_Porcen_retencion == 0.001 ? 0 : (double)item.re_Porcen_retencion, // by Acueva 2022-03-04
                                    re_estado = "A"
                                };
                                Context.cp_retencion_det.Add(Entity);
                                sec++;
                            }
                        }
                        Context.SaveChanges();

                        if (Math.Round((double)info.detalle.Sum(q => q.re_valor_retencion), 2) > 0.01)
                        {
                            ct_cbtecble_Data odata_ct = new ct_cbtecble_Data();
                            var param = Context.cp_parametros.Where(q => q.IdEmpresa == info.IdEmpresa).FirstOrDefault();
                            var diario = odata_ct.armar_info(info.info_comprobante.lst_ct_cbtecble_det, info.IdEmpresa, info.IdSucursal, (info.info_comprobante.IdTipoCbte == 0 ? Convert.ToInt32(param.pa_IdTipoCbte_x_Retencion) : info.info_comprobante.IdTipoCbte), 0,
                                "Comprobante contable de retención #" + info.serie1 + " " + info.serie2 + " " + info.NumRetencion, info.fecha);
                            if (diario != null)
                            {
                                var rel = Context.cp_retencion_x_ct_cbtecble.Where(q => q.rt_IdEmpresa == info.IdEmpresa && q.rt_IdRetencion == info.IdRetencion).FirstOrDefault();
                                if (rel == null)
                                {
                                    if (odata_ct.guardarDB(diario))
                                    {
                                        Context.cp_retencion_x_ct_cbtecble.Add(new cp_retencion_x_ct_cbtecble
                                        {
                                            rt_IdEmpresa = info.IdEmpresa,
                                            rt_IdRetencion = info.IdRetencion,

                                            ct_IdEmpresa = diario.IdEmpresa,
                                            ct_IdTipoCbte = diario.IdTipoCbte,
                                            ct_IdCbteCble = diario.IdCbteCble,
                                            Observacion = "Relacion"
                                        });
                                        Context.SaveChanges();
                                    }
                                }
                                else
                                {
                                    diario.IdCbteCble = rel.ct_IdCbteCble;
                                    odata_ct.modificarDB(diario);
                                }
                            }
                        }
                    }
                }
                return true;
            }
            catch (Exception ex)
            {
                tb_LogError_Data LogData = new tb_LogError_Data();
                LogData.GuardarDB(new tb_LogError_Info { Descripcion = ex.Message, InnerException = ex.InnerException == null ? null : ex.InnerException.Message, Clase = "cp_retencion_Data", Metodo = "modificarDB", IdUsuario = info.IdUsuario });
                return false;

            }
        }
        public Boolean anularDB(cp_retencion_Info info)
        {
            try
            {
                Boolean res = false;
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    var contact = Context.cp_retencion.FirstOrDefault(minfo => minfo.IdEmpresa == info.IdEmpresa && minfo.IdRetencion == info.IdRetencion);
                    if (contact != null)
                    {
                        contact.IdEmpresa_Ogiro = null;
                        contact.IdTipoCbte_Ogiro = null;
                        contact.IdCbteCble_Ogiro = null;

                        contact.Estado = "I";
                        contact.observacion = "*ANULADO* " + contact.observacion;
                        contact.Fecha_UltAnu = DateTime.Now;
                        contact.IdUsuarioUltAnu = info.IdUsuarioUltAnu;
                        Context.SaveChanges();
                        res = true;
                    }
                }
                return res;
            }
            catch (Exception )
            {
                throw;

            }
        }
        public decimal get_id(int IdEmpresa)
        {
            decimal Id;
            try
            {
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    Id = Context.cp_retencion.Count(C => C.IdEmpresa == IdEmpresa);

                    if (Id == 0)
                        Id = 1;
                    else
                    {
                        decimal select_ = (from C in Context.cp_retencion
                                           where C.IdEmpresa == IdEmpresa
                                           select C.IdRetencion).Max();
                        Id = select_ + 1;
                    }
                    return Id;
                }

            }
            catch (Exception)
            {

                throw;
            }
        }
        public bool ModificarEstadoAutorizacion(int IdEmpresa, int IdTipoCbte_Ogiro, decimal IdCbteCble_Ogiro)
        {
            try
            {
                using (Entities_cuentas_por_pagar Context = new Entities_cuentas_por_pagar())
                {
                    var Entity = Context.cp_retencion.Where(q => q.IdEmpresa == IdEmpresa && q.IdTipoCbte_Ogiro == IdTipoCbte_Ogiro && q.IdCbteCble_Ogiro == IdCbteCble_Ogiro).FirstOrDefault();
                    if (Entity != null)
                    {
                        Entity.aprobada_enviar_sri = true;
                        Context.SaveChanges();
                    }
                }
                return true;
            }
            catch (Exception)
            {
                throw;
            }
        }

        public bool Contabilizar(int IdEmpresa, decimal IdRetencion, int IdSucursal, string Observacion, DateTime Fecha, int IdTipoCbte, decimal IdCbteCble, string IdUsuario)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    con.Open();
                    SqlCommand com = new SqlCommand();
                    com.Connection = con;
                    com.CommandText = "declare @IdEmpresa int = "+IdEmpresa.ToString()+","
                                    + " @IdRetencion decimal = "+IdRetencion.ToString()
                                    + " select b.IdEmpresa, b.IdRetencion, b.Idsecuencia, b.IdCodigo_SRI, c.IdCtaCble IdCtaCbleCodigo, e.IdCtaCble_CXP, b.re_valor_retencion"
                                    + " from cp_retencion as a with(nolock) left join"
                                    + " cp_retencion_det as b with(nolock) on a.IdEmpresa = b.IdEmpresa and a.IdRetencion = b.IdRetencion left join"
                                    + " cp_codigo_SRI_x_CtaCble as c with(nolock) on a.IdEmpresa = c.IdEmpresa and b.IdCodigo_SRI = c.idCodigo_SRI left join"
                                    + " cp_orden_giro as d with(nolock) on a.IdEmpresa_Ogiro = d.IdEmpresa and a.IdTipoCbte_Ogiro = d.IdTipoCbte_Ogiro and a.IdCbteCble_Ogiro = d.IdCbteCble_Ogiro left join"
                                    + " cp_proveedor as e with(nolock) on d.IdEmpresa = e.IdEmpresa and d.IdProveedor = e.IdProveedor"
                                    + " where a.IdEmpresa = @IdEmpresa and a.IdRetencion = @IdRetencion ";

                    List<cp_retencion_det_Info> List = new List<cp_retencion_det_Info>();
                    SqlDataReader reader = com.ExecuteReader();
                    while (reader.Read())
                    {
                        List.Add(new cp_retencion_det_Info
                        {
                            IdCtaCbleCodigo = reader["IdCtaCbleCodigo"] == DBNull.Value ? "" : Convert.ToString(reader["IdCtaCbleCodigo"]),
                            IdCtaCbleCXP = reader["IdCtaCble_CXP"] == DBNull.Value ? "" : Convert.ToString(reader["IdCtaCble_CXP"]),
                            re_valor_retencion = reader["re_valor_retencion"] == DBNull.Value ? 0 : Convert.ToDouble(reader["re_valor_retencion"]),
                        });
                    }

                    Entities_contabilidad db_conta = new Entities_contabilidad();
                    Entities_cuentas_por_pagar db_cxp = new Entities_cuentas_por_pagar();
                    ct_cbtecble_Data datact = new ct_cbtecble_Data();
                    var param = db_cxp.cp_parametros.Where(q => q.IdEmpresa == IdEmpresa).FirstOrDefault();
                    if (param == null)
                        return false;

                    if (List.Where(q => q.IdCtaCbleCodigo == null).Count() > 0)
                        return false;

                    if (List.Where(q => q.IdCtaCbleCXP == null).Count() > 0)
                        return false;

                    ct_cbtecble cbte = new ct_cbtecble
                    {
                        IdEmpresa = IdEmpresa,
                        IdTipoCbte = IdTipoCbte == 0 ? (param.pa_IdTipoCbte_x_Retencion ?? 0) : IdTipoCbte,
                        IdCbteCble = IdCbteCble == 0 ? datact.get_id(IdEmpresa, (IdTipoCbte == 0 ? (param.pa_IdTipoCbte_x_Retencion ?? 0) : IdTipoCbte)) : IdCbteCble,
                        CodCbteCble = "Ret",
                        cb_Fecha = Fecha.Date,
                        cb_Estado = "A",
                        cb_FechaTransac = DateTime.Now,
                        IdUsuario = IdUsuario,
                        cb_Observacion = Observacion,
                        cb_Valor = List.Sum(q=> q.re_valor_retencion ?? 0),
                        IdSucursal = IdSucursal,
                        IdPeriodo = Convert.ToInt32(Fecha.ToString("yyyyMM"))
                    };


                    List<ct_cbtecble_det> ListDet = new List<ct_cbtecble_det>();
                    int Secuencia = 1;
                    foreach (var item in List)
                    {
                        ListDet.Add(new ct_cbtecble_det
                        {
                            IdEmpresa = cbte.IdEmpresa,
                            IdTipoCbte = cbte.IdTipoCbte,
                            IdCbteCble = cbte.IdCbteCble,
                            secuencia = Secuencia++,
                            IdCtaCble = item.IdCtaCbleCodigo,
                            dc_Valor = (item.re_valor_retencion ?? 0) *-1,
                            dc_Observacion = ""
                        });
                    }
                    ListDet.Add(new ct_cbtecble_det
                    {
                        IdEmpresa = cbte.IdEmpresa,
                        IdTipoCbte = cbte.IdTipoCbte,
                        IdCbteCble = cbte.IdCbteCble,
                        secuencia = Secuencia++,
                        IdCtaCble = List.First().IdCtaCbleCXP,
                        dc_Valor = (List.Sum(q=> q.re_valor_retencion ?? 0)),
                        dc_Observacion = ""
                    });
                    
                    db_conta.ct_cbtecble.Add(cbte);
                    db_conta.ct_cbtecble_det.AddRange(ListDet);
                    db_conta.SaveChanges();

                    if (db_cxp.cp_retencion_x_ct_cbtecble.Where(q=> q.rt_IdEmpresa == IdEmpresa && q.rt_IdRetencion == IdRetencion).Count() == 0)
                    {
                        db_cxp.cp_retencion_x_ct_cbtecble.Add(new cp_retencion_x_ct_cbtecble
                        {
                            rt_IdEmpresa = IdEmpresa,
                            rt_IdRetencion = IdRetencion,
                            ct_IdEmpresa = IdEmpresa,
                            ct_IdTipoCbte = cbte.IdTipoCbte,
                            ct_IdCbteCble = cbte.IdCbteCble,
                            Observacion = ""
                        });
                    db_cxp.SaveChanges();
                    }                    
                }

                return true;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
