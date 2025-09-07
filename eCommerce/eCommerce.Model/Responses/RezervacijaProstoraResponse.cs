using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class RezervacijaProstoraResponse
    {
        public int Id { get; set; }
        public int RadniProstorId { get; set; }
        public RadniProstorResponse? RadniProstor { get; set; }
        public int KorisnikId { get; set; }
        public UserResponse? Korisnik { get; set; }
        public DateTime PocetakRezervacije { get; set; }
        public int TrajanjeRezervacije { get; set; } // in hours
        public string? Napomena { get; set; }
        public StatusRezervacije Status { get; set; }
    }
}
