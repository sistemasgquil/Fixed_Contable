using Core.Erp.Data.Reportes.Banco;
using Core.Erp.Info.Reportes.Banco;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Bus.Reportes.Banco
{
    public class BAN_016_Bus
    {
        BAN_016_Data odata = new BAN_016_Data();
        public List<BAN_016_Info> GetList(int IdEmpresa, int IdSucursal, DateTime fechaIni, DateTime fechaFin, bool mostrarSaldo0, string IdUsuario)
        {
            try
            {
                return odata.GetList(IdEmpresa, IdSucursal, fechaIni, fechaFin, mostrarSaldo0, IdUsuario);
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}
