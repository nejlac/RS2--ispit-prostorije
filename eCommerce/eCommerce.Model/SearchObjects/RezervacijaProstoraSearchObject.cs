using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.SearchObjects
{
    public class RezervacijaProstoraSearchObject:BaseSearchObject
    {
        public int? RadniProstorId { get; set; }
        public int? KorisnikId { get; set; }
        public DateTime? PocetakRezervacije { get; set; }
        public StatusRezervacije? Status { get; set; }

    }
}
