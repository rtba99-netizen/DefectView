using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using DefectView.API.Data;
using DefectView.API.Models;

namespace DefectView.API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class PatchesController : ControllerBase
{
    private readonly DefectViewContext _context;

    public PatchesController(DefectViewContext context)
    {
        _context = context;
    }

    // GET /api/patches?lotNo=XXX&region=XXX&site=XXX&typId=1
    [HttpGet]
    public async Task<IActionResult> GetPatches(
        [FromQuery] string? lotNo,
        [FromQuery] string? region,
        [FromQuery] string? site,
        [FromQuery] int? typId)
    {
        var query = _context.Patches.AsQueryable();

        if (!string.IsNullOrEmpty(lotNo))
            query = query.Where(p => p.LotNo == lotNo);

        if (!string.IsNullOrEmpty(region))
            query = query.Where(p => p.Region == region);

        if (!string.IsNullOrEmpty(site))
            query = query.Where(p => p.Site == site);

        if (typId.HasValue)
            query = query.Where(p => p.TargetTypId == typId.Value);

        var result = await query
            .OrderByDescending(p => p.CreatedTime)
            .Select(p => new
            {
                p.PatchId,
                p.FileName,
                p.TargetTypId,
                p.TargetTypName,
                p.NumBoxes,
                p.LotNo,
                p.Region,
                p.Site,
                p.CreatedTime
            })
            .ToListAsync();

        return Ok(result);
    }

    // GET /api/patches/{id}
    [HttpGet("{id}")]
    public async Task<IActionResult> GetPatch(string id)
    {
        var patch = await _context.Patches
            .Include(p => p.Boxes)
            .FirstOrDefaultAsync(p => p.PatchId == id);

        if (patch == null)
            return NotFound();

        return Ok(patch);
    }
}
