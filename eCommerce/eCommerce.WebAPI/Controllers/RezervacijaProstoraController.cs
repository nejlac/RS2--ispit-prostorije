using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;

namespace eCommerce.WebAPI.Controllers
{
    public class RezervacijaProstoraController:BaseCRUDController<RezervacijaProstoraResponse,RezervacijaProstoraSearchObject,RezervacijaProstoraRequest,RezervacijaProstoraRequest>
    {
        public RezervacijaProstoraController(IRezervacijaProstoraService service):base(service)
        {
        }
    }
}
