using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class RezervacijaProstoraRequest
    {
        
        public int RadniProstorId { get; set; }
        public int KorisnikId { get; set; }
        public DateTime PocetakRezervacije { get; set; }
        public int TrajanjeRezervacije { get; set; } // in hours
        public string? Napomena { get; set; }
        public StatusRezervacije Status { get; set; }
    }
}
