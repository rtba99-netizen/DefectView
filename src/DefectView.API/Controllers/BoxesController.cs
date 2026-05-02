using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using DefectView.API.Data;

namespace DefectView.API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class BoxesController : ControllerBase
{
    private readonly DefectViewContext _context;

    public BoxesController(DefectViewContext context)
    {
        _context = context;
    }

    // GET /api/boxes?patchId=XXX&accept=false&typId=1
    [HttpGet]
    public async Task<IActionResult> GetBoxes(
        [FromQuery] string? patchId,
        [FromQuery] bool? accept,
        [FromQuery] int? typId)
    {
        var query = _context.Boxes.AsQueryable();

        if (!string.IsNullOrEmpty(patchId))
            query = query.Where(b => b.PatchId == patchId);

        if (accept.HasValue)
            query = query.Where(b => b.Accept == accept.Value);

        if (typId.HasValue)
            query = query.Where(b => b.TypId == typId.Value);

        var result = await query
            .Select(b => new
            {
                b.Id,
                b.PatchId,
                b.TypId,
                b.Cls,
                b.Accept,
                b.X,
                b.Y,
                b.W,
                b.H,
                b.Score,
                b.Src
            })
            .ToListAsync();

        return Ok(result);
    }

    // GET /api/boxes/stats?lotNo=XXX
    [HttpGet("stats")]
    public async Task<IActionResult> GetStats([FromQuery] string? lotNo)
    {
        var query = _context.Boxes
            .Include(b => b.Patch)
            .AsQueryable();

        if (!string.IsNullOrEmpty(lotNo))
            query = query.Where(b => b.Patch.LotNo == lotNo);

        var stats = await query
            .GroupBy(b => b.Accept)
            .Select(g => new
            {
                Accept = g.Key,
                Count = g.Count()
            })
            .ToListAsync();

        return Ok(stats);
    }
}
