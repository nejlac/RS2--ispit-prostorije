using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Model.Requests;
using eCommerce.Services;

namespace eCommerce.WebAPI.Controllers
{
    public class RadniProstorController:BaseCRUDController<RadniProstorResponse,RadniProstorSearchObject,RadniProstorRequest,RadniProstorRequest>
    {
        public RadniProstorController(IRadniProstorService service):base(service)
        {
        }
    }
}
