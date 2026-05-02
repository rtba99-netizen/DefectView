using Microsoft.EntityFrameworkCore;
using DefectView.API.Models;

namespace DefectView.API.Data;

public class DefectViewContext : DbContext
{
    public DefectViewContext(DbContextOptions<DefectViewContext> options) : base(options) { }

    public DbSet<Patch> Patches => Set<Patch>();
    public DbSet<Box> Boxes => Set<Box>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Patch>(entity =>
        {
            entity.ToTable("Patches");
            entity.HasKey(e => e.PatchId);

            entity.HasOne(e => e.SourcePatch)
                  .WithMany()
                  .HasForeignKey(e => e.SourcePatchId)
                  .OnDelete(DeleteBehavior.NoAction);

            entity.HasMany(e => e.Boxes)
                  .WithOne(b => b.Patch)
                  .HasForeignKey(b => b.PatchId)
                  .OnDelete(DeleteBehavior.Cascade);
        });

        modelBuilder.Entity<Box>(entity =>
        {
            entity.ToTable("Boxes");
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Id).ValueGeneratedOnAdd();
        });
    }
}
