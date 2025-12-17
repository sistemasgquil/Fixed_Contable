using Core.Erp.Bus.Reportes.CuentasPorCobrar;
using Core.Erp.Info.Reportes.CuentasPorCobrar;
using DevExpress.XtraReports.UI;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;
using System.Linq;

namespace Core.Erp.Web.Reportes.CuentasPorCobrar
{
    public partial class CXC_008_Resumen_Rpt : DevExpress.XtraReports.UI.XtraReport
    {
        public CXC_008_Resumen_Rpt()
        {
            InitializeComponent();
        }
        
        private void SubReporte_CXC_008_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {

            int IdEmpresa = string.IsNullOrEmpty(p_IdEmpresa.Value.ToString()) ? 0 : Convert.ToInt32(p_IdEmpresa.Value);
            int IdSucursal = string.IsNullOrEmpty(p_IdSucursal.Value.ToString()) ? 0 : Convert.ToInt32(p_IdSucursal.Value);
            decimal IdCliente = string.IsNullOrEmpty(p_IdCliente.Value.ToString()) ? 0 : Convert.ToDecimal(p_IdCliente.Value);
            string IdCobro_tipo = string.IsNullOrEmpty(p_IdCobro_tipo.Value.ToString()) ? "" : Convert.ToString(p_IdCobro_tipo.Value);
            DateTime fecha_ini = string.IsNullOrEmpty(p_fecha_ini.Value.ToString()) ? DateTime.Now.Date : Convert.ToDateTime(p_fecha_ini.Value);
            DateTime fecha_fin = string.IsNullOrEmpty(p_fecha_fin.Value.ToString()) ? DateTime.Now.Date : Convert.ToDateTime(p_fecha_fin.Value);
            bool mostrar_anulados = string.IsNullOrEmpty(p_mostrar_anulados.Value.ToString()) ? false : Convert.ToBoolean(p_mostrar_anulados.Value);

            List<CXC_008_Info> ListaAgrupada = new List<CXC_008_Info>();
            CXC_008_Bus bus_rpt2 = new CXC_008_Bus();
            List<CXC_008_Info> lst_rpt2 = bus_rpt2.GetList(IdEmpresa, IdSucursal, IdCliente, IdCobro_tipo, fecha_ini, fecha_fin, mostrar_anulados);
            ListaAgrupada = (from q in lst_rpt2
                             group q by new
                             {
                                 q.IdEmpresa,
                                 q.IdSucursal,
                                 q.IdBodega,
                                 q.tc_descripcion
                             } into Resumen
                             select new CXC_008_Info
                             {
                                 IdEmpresa = Resumen.Key.IdEmpresa,
                                 IdSucursal = Resumen.Key.IdSucursal,
                                 IdBodega = Resumen.Key.IdBodega,
                                 tc_descripcion = Resumen.Key.tc_descripcion,
                                 dc_ValorPago = Resumen.Sum(q => q.dc_ValorPago)
                             }).ToList();
            this.DataSource = ListaAgrupada;


        }


    }
}
