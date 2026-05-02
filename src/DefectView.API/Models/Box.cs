using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DefectView.API.Models;

[Table("Boxes")]
public class Box
{
    [Column("id")]
    public int Id { get; set; }

    [Column("patch_id")]
    [MaxLength(50)]
    public string PatchId { get; set; } = null!;

    [Column("typ_id")]
    public int TypId { get; set; }

    [Column("cls")]
    [MaxLength(100)]
    public string? Cls { get; set; }

    [Column("accept")]
    public bool Accept { get; set; }

    [Column("x")]
    public int X { get; set; }

    [Column("y")]
    public int Y { get; set; }

    [Column("w")]
    public int W { get; set; }

    [Column("h")]
    public int H { get; set; }

    [Column("score")]
    public double? Score { get; set; }

    [Column("src")]
    [MaxLength(50)]
    public string? Src { get; set; }

    [ForeignKey(nameof(PatchId))]
    public Patch Patch { get; set; } = null!;
}
