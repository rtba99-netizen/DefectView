using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DefectView.API.Models;

[Table("Patches")]
public class Patch
{
    [Key]
    [Column("patch_id")]
    [MaxLength(50)]
    public string PatchId { get; set; } = null!;

    [Column("file_name")]
    [MaxLength(200)]
    public string FileName { get; set; } = null!;

    [Column("col")]
    public int Col { get; set; }

    [Column("row")]
    public int Row { get; set; }

    [Column("width")]
    public int Width { get; set; }

    [Column("height")]
    public int Height { get; set; }

    [Column("target_typ_id")]
    public int TargetTypId { get; set; }

    [Column("target_typ_name")]
    [MaxLength(100)]
    public string? TargetTypName { get; set; }

    [Column("num_boxes")]
    public int NumBoxes { get; set; }

    [Column("target_box")]
    public int TargetBox { get; set; }

    [Column("target_9")]
    [MaxLength(10)]
    public string? Target9 { get; set; }

    [Column("site")]
    [MaxLength(50)]
    public string? Site { get; set; }

    [Column("source_patch_id")]
    [MaxLength(50)]
    public string? SourcePatchId { get; set; }

    [Column("created_time")]
    public DateTime CreatedTime { get; set; }

    [Column("mag")]
    [MaxLength(50)]
    public string? Mag { get; set; }

    [Column("qawr")]
    [MaxLength(50)]
    public string? Qawr { get; set; }

    [Column("lot_no")]
    [MaxLength(50)]
    public string? LotNo { get; set; }

    [Column("design_id")]
    [MaxLength(50)]
    public string? DesignId { get; set; }

    [Column("region")]
    [MaxLength(50)]
    public string? Region { get; set; }

    [Column("cycles")]
    [MaxLength(50)]
    public string? Cycles { get; set; }

    [Column("status")]
    [MaxLength(200)]
    public string? Status { get; set; }

    [ForeignKey(nameof(SourcePatchId))]
    public Patch? SourcePatch { get; set; }

    public ICollection<Box> Boxes { get; set; } = new List<Box>();
}
