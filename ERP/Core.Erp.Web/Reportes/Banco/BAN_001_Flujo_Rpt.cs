using Core.Erp.Bus.Reportes.Banco;
using Core.Erp.Info.Reportes.Banco;
using DevExpress.XtraReports.UI;
using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Drawing;

namespace Core.Erp.Web.Reportes.Banco
{
    public partial class BAN_001_Flujo_Rpt : DevExpress.XtraReports.UI.XtraReport
    {
        public BAN_001_Flujo_Rpt()
        {
            InitializeComponent();
        }
        private void BAN_001_Flujo_Rpt_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            int IdEmpresa = p_IdEmpresa.Value == null ? 0 : Convert.ToInt32(p_IdEmpresa.Value);
            int IdTipoCbte = p_IdTipocbte.Value == null ? 0 : Convert.ToInt32(p_IdTipocbte.Value);
            decimal IdCbteCble = p_IdCbteCble.Value == null ? 0 : Convert.ToDecimal(p_IdCbteCble.Value);
            // by acueva 2022-03-03 x orden de la ing majorie
            BAN_001_Flujo_Bus bus_rpt = new BAN_001_Flujo_Bus();
            List<BAN_001_Flujo_Info> lst_rpt = bus_rpt.get_list(IdEmpresa, IdTipoCbte, IdCbteCble);
            this.DataSource = lst_rpt;
        }

        private void ReportHeader_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            var lst = (List<BAN_001_cancelaciones_Info>)this.DataSource;
            if (lst.Count == 0)
                e.Cancel = true;
        }

        private void PageHeader_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            var lst = (List<BAN_001_Flujo_Info>)this.DataSource;
            if (lst.Count == 0)
                e.Cancel = true;
        }

        private void Detail_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            var lst = (List<BAN_001_Flujo_Info>)this.DataSource;
            if (lst.Count == 0)
                e.Cancel = true;
        }

        private void ReportFooter_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            var lst = (List<BAN_001_Flujo_Info>)this.DataSource;
            if (lst.Count == 0)
                e.Cancel = true;
        }

    }
}
