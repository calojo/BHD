using Microsoft.AspNetCore.Mvc;
using BHD.Core.Interfaces;


namespace BHD.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AccountsController : Controller
{
    private readonly IAccountRepository _repo;

    public AccountsController(IAccountRepository repo)
    {
        _repo = repo;
    }

    [HttpGet]
    public async Task<IActionResult> GetAccounts()
    {
        var accounts =  await _repo.GetAllAccounts();
        return Ok(accounts);
    }

}

