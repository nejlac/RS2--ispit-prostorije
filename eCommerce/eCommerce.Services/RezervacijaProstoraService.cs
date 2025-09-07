using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class RezervacijaProstoraService:BaseCRUDService<RezervacijaProstoraResponse,RezervacijaProstoraSearchObject,RezervacijaProstora,RezervacijaProstoraRequest,RezervacijaProstoraRequest>, IRezervacijaProstoraService
    {
        public RezervacijaProstoraService(eCommerceDbContext context, IMapper mapper) : base(context,mapper)
        {

        }
        protected override IQueryable<RezervacijaProstora> ApplyFilter(IQueryable<RezervacijaProstora> query, RezervacijaProstoraSearchObject search)
        {
            if (search.RadniProstorId!=null)
            {
                query = query.Where(p => p.RadniProstorId==search.RadniProstorId);
            }
            if (search.KorisnikId != null)
            {
                query = query.Where(p => p.KorisnikId == search.KorisnikId);
            }
            if (search.Status != null)
            {
                query = query.Where(p => p.Status == search.Status);
            }
            if (search.PocetakRezervacije != null)
            {
                query = query.Where(p => p.PocetakRezervacije <= search.PocetakRezervacije);
            }

            query = query.Include(x => x.RadniProstor).Include(x => x.Korisnik);

            return query;
        }
        protected override async Task BeforeInsert(RezervacijaProstora entity, RezervacijaProstoraRequest request)
        {
            if(request.TrajanjeRezervacije>6)
            {     
                throw new Exception("Maksimalno trajanje rezervacije je 6 sati");
            }

        }
    }
}
