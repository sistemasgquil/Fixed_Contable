using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Info.Reportes.Banco
{
  public class BAN_001_Flujo_Info
    {

 
        public Nullable<int> IdEmpresa { get; set; }
        public Nullable<int> IdTipocbte { get; set; }
        public decimal IdCbteCble { get; set; } //public Nullable<int> IdCbteCble { get; set; }
        public int Secuencia { get; set; }
        public decimal IdTipoFlujo { get; set; } // public int IdTipoFlujo { get; set; }
        public double Porcentaje { get; set; }//public decimal Porcentaje { get; set; }
        public double Valor { get; set; }//public decimal Valor { get; set; }
        public string Descricion { get; set; }
    }
}
