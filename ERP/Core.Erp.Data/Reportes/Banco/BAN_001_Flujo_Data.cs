using Core.Erp.Info.Reportes.Banco;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Core.Erp.Data.Reportes.Banco
{
    public class BAN_001_Flujo_Data
    {
        public List<BAN_001_Flujo_Info> get_list(int IdEmpresa, int IdTipoCbte, decimal IdCbteCble)
        {
            try
            {
                List<BAN_001_Flujo_Info> Lista;
                using (Entities_reportes Context = new Entities_reportes())
                {
                    Lista = (from q in Context.vwba_Cbte_Ban_x_ba_TipoFlujo
                             where q.IdEmpresa == IdEmpresa
                             && q.IdTipocbte == IdTipoCbte
                             && q.IdCbteCble == IdCbteCble
                             select new BAN_001_Flujo_Info
                             {
                                 IdEmpresa = q.IdEmpresa,
                                 IdTipocbte = q.IdTipocbte
                                 ,IdCbteCble = q.IdCbteCble
                                 ,Secuencia=q.Secuencia
                                 ,IdTipoFlujo= q.IdTipoFlujo
                                 ,Porcentaje=q.Porcentaje
                                 ,Valor=q.Valor
                                 ,Descricion=q.Descricion
                                 
                             }).ToList();
                }
                return Lista;
            }
            catch (Exception ex)
            {

                throw;
            }
        }

    }
}
