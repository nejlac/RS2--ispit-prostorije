using eCommerce.Model;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services.Database
{
    public class RezervacijaProstora
    {
        [Key]
        public int Id { get; set; }
        [ForeignKey("RadniProstorId")]
        public int RadniProstorId { get; set; }
        public RadniProstor? RadniProstor { get; set; }
        [ForeignKey("KorisnikId")]
        public int KorisnikId { get; set; }
        public User? Korisnik { get; set; }
        public DateTime PocetakRezervacije { get; set; }
        public int TrajanjeRezervacije { get; set; } // in hours
        public string ? Napomena { get; set; }
        public StatusRezervacije Status { get; set; }

    }
}
