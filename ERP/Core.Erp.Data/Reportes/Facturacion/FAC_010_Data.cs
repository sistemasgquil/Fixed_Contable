using Core.Erp.Info.Reportes.Facturacion;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Data.Reportes.Facturacion
{
    public class FAC_010_Data
    {
        public List<FAC_010_Info> get_list(int IdEmpresa, int IdSucursal, DateTime fecha_ini, DateTime fecha_fin, string IdCatalogo_FormaPago)
        {
            try
            {
                int IdSucursalIni = IdSucursal;
                int IdSucursalFin = IdSucursal == 0 ? 9999 : IdSucursal;
                var fecha_inicio = fecha_ini.Date;
                var fecha_fin_ = fecha_fin.Date;
                List<FAC_010_Info> Lista = new List<FAC_010_Info>();
                using (SqlConnection connection = new SqlConnection(ConexionERP.GetConnectionString()))
                {
                    connection.Open();
                    string query = "declare  "
                    + " @IdEmpresa int = "+ IdEmpresa.ToString()+", "
                    + " @IdSucursalIni int= " + IdSucursalIni.ToString() + ", "
                    + " @IdSucursalFin int = " + IdSucursalFin.ToString() + ", "
                    + " @FechaIni datetime = datefromparts(" + fecha_ini.Year + ", " + fecha_ini.Month + ", " + fecha_ini.Day + "), "
                    + " @FechaFin datetime = datefromparts(" + fecha_fin.Year + ", " + fecha_fin.Month + ", " + fecha_fin.Day + "), "
                    + " @IdCatalogo_FormaPago varchar(20) = '" + IdCatalogo_FormaPago.ToString() + "' "
                    + " SELECT c.IdEmpresa, c.IdSucursal, c.IdBodega, c.IdCbteVta, c.vt_serie1 + '-' + c.vt_serie2 + '-' + c.vt_NumFactura AS vt_NumFactura, c.IdCbteVta IdCliente, per.pe_nombreCompleto, cat.Nombre AS NombreFormaPago, c.IdCatalogo_FormaPago, c.Estado,  "
                    + " c.vt_fecha, c.IdUsuario Ve_Vendedor, c.IdUsuario IdVendedor, tb_sucursal.Su_Descripcion, tb_sucursal.Su_Telefonos, tb_sucursal.Su_Direccion, tb_sucursal.Su_Ruc, "
                    + " r.SubtotalSinDscto, r.Descuento, r.SubtotalIVAConDscto, r.SubtotalSinIVAConDscto, r.ValorIVA, r.Total, isnull(emi.FacturasEmitidas, 0)FacturasEmitidas, isnull(anu.FacturasAnuladas, 0)FacturasAnuladas "
                    + " FROM            fa_factura AS c INNER JOIN "
                    + " fa_cliente AS cli ON c.IdEmpresa = cli.IdEmpresa AND c.IdCliente = cli.IdCliente INNER JOIN "
                    + " tb_persona AS per ON cli.IdPersona = per.IdPersona INNER JOIN "
                    + " fa_Vendedor AS ve ON c.IdEmpresa = ve.IdEmpresa AND c.IdVendedor = ve.IdVendedor INNER JOIN "
                    + " tb_sucursal ON c.IdEmpresa = tb_sucursal.IdEmpresa AND c.IdSucursal = tb_sucursal.IdSucursal LEFT OUTER JOIN "
                    + " fa_catalogo AS cat ON c.IdCatalogo_FormaPago = cat.IdCatalogo "
                    + " LEFT JOIN fa_factura_resumen AS R on c.IdEmpresa = r.IdEmpresa and c.IdSucursal = r.IdSucursal and c.IdBodega = r.IdBodega and c.IdCbteVta = r.IdCbteVta "
                    + " left join ("
                    + " select f.IdEmpresa, count(*) FacturasEmitidas "
                    + " from fa_factura as f "
                    + " where f.IdEmpresa = @IdEmpresa and f.IdSucursal between @IdSucursalIni and @IdSucursalFin and f.vt_fecha between @FechaIni and @FechaFin "
                    + " and f.IdCatalogo_FormaPago like case when @IdCatalogo_FormaPago = '' then '%' + @IdCatalogo_FormaPago + '%' else @IdCatalogo_FormaPago end "
                    + " group by f.IdEmpresa "
                    + " ) as emi on c.IdEmpresa = emi.IdEmpresa "
                    + " left join ("
                    + " select f.IdEmpresa, count(*) FacturasAnuladas "
                    + " from fa_factura as f "
                    + " where f.IdEmpresa = @IdEmpresa and f.IdSucursal between @IdSucursalIni and @IdSucursalFin and f.vt_fecha between @FechaIni and @FechaFin "
                    + " and f.Estado = 'I' and f.IdCatalogo_FormaPago like case when @IdCatalogo_FormaPago = '' then '%' + @IdCatalogo_FormaPago + '%' else @IdCatalogo_FormaPago end "
                    + " group by f.IdEmpresa "
                    + " ) as anu on c.IdEmpresa = anu.IdEmpresa "
                    + " where c.IdEmpresa = @IdEmpresa and c.IdSucursal between @IdSucursalIni and @IdSucursalFin and c.vt_fecha between @FechaIni and @FechaFin "
                    + " and c.Estado = 'A' and c.IdCatalogo_FormaPago like case when @IdCatalogo_FormaPago = '' then '%' + @IdCatalogo_FormaPago + '%' else @IdCatalogo_FormaPago end "
                    + " order by c.vt_serie1 + '-' + c.vt_serie2 + '-' + c.vt_NumFactura ";

                    SqlCommand command = new SqlCommand(query, connection);
                    SqlDataReader reader = command.ExecuteReader();
                    while (reader.Read())
                    {
                        Lista.Add(new FAC_010_Info
                        {
                            IdEmpresa = Convert.ToInt32(reader["IdEmpresa"]),
                            IdSucursal = Convert.ToInt32(reader["IdSucursal"]),
                            IdBodega = Convert.ToInt32(reader["IdBodega"]),
                            IdCbteVta = Convert.ToInt32(reader["IdCbteVta"]),
                            Estado = reader["Estado"].ToString(),
                            IdCliente = Convert.ToInt32(reader["IdCliente"]),
                            vt_NumFactura = reader["vt_NumFactura"].ToString(),
                            pe_nombreCompleto = reader["pe_nombreCompleto"].ToString(),
                            NombreFormaPago = reader["NombreFormaPago"].ToString(),
                            IdCatalogo_FormaPago = reader["IdCatalogo_FormaPago"].ToString(),
                            vt_fecha = Convert.ToDateTime(reader["vt_fecha"]),
                            IdVendedor = reader["IdVendedor"].ToString(),
                            Ve_Vendedor = reader["Ve_Vendedor"].ToString(),
                            Su_Descripcion = reader["Su_Descripcion"].ToString(),
                            Su_Telefonos = reader["Su_Telefonos"].ToString(),
                            Su_Direccion = reader["Su_Direccion"].ToString(),
                            Su_Ruc = reader["Su_Ruc"].ToString(),
                            SubtotalIVAConDscto = string.IsNullOrEmpty(reader["SubtotalIVAConDscto"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["SubtotalIVAConDscto"]),
                            SubtotalSinIVAConDscto = string.IsNullOrEmpty(reader["SubtotalSinIVAConDscto"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["SubtotalSinIVAConDscto"]),
                            SubtotalSinDscto = string.IsNullOrEmpty(reader["SubtotalSinDscto"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["SubtotalSinDscto"]),
                            Descuento = string.IsNullOrEmpty(reader["Descuento"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["Descuento"]),
                            ValorIVA = string.IsNullOrEmpty(reader["ValorIVA"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["ValorIVA"]),
                            Total = string.IsNullOrEmpty(reader["Total"].ToString()) ? (decimal?)null : Convert.ToDecimal(reader["Total"]),
                            FacturasAnuladas = Convert.ToInt32(reader["FacturasAnuladas"]),
                        });
                    }
                    reader.Close();
                }

                //using (Entities_reportes Context = new Entities_reportes())
                //{
                //    Lista = (from q in Context.SPFAC_010(IdEmpresa, IdSucursalIni, IdSucursalFin, fecha_inicio, fecha_fin_, IdCatalogo_FormaPago)
                //             select new FAC_010_Info
                //             {
                //                 IdEmpresa = q.IdEmpresa,
                //                 IdSucursal = q.IdSucursal,
                //                 IdBodega = q.IdBodega,
                //                 IdCbteVta = q.IdCbteVta,
                //                 Estado = q.Estado,
                //                 vt_NumFactura = q.vt_NumFactura,
                //                 IdCliente = q.IdCliente,
                //                 pe_nombreCompleto = q.pe_nombreCompleto,
                //                 NombreFormaPago = q.NombreFormaPago,
                //                 IdCatalogo_FormaPago = q.IdCatalogo_FormaPago,
                //                 vt_fecha = q.vt_fecha,
                //                 Ve_Vendedor = q.Ve_Vendedor,
                //                 IdVendedor = q.IdVendedor,
                //                 Su_Descripcion = q.Su_Descripcion,
                //                 Su_Telefonos = q.Su_Telefonos,
                //                 Su_Direccion = q.Su_Direccion,
                //                 Su_Ruc = q.Su_Ruc,
                //                 SubtotalIVAConDscto = q.SubtotalIVAConDscto,
                //                 SubtotalSinIVAConDscto = q.SubtotalSinIVAConDscto,
                //                 ValorIVA = q.ValorIVA,
                //                 Total = q.Total,
                //                 FacturasAnuladas = q.FacturasAnuladas,
                //                 FacturasEmitidas = q.FacturasEmitidas,
                //                 SubtotalSinDscto = q.SubtotalSinDscto,
                //                 Descuento = q.Descuento
                //             }).ToList();
                //}
                return Lista;
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
