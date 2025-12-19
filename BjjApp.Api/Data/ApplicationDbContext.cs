using Microsoft.EntityFrameworkCore;
using BjjApp.Api.Models;

namespace BjjApp.Api.Data;

public class ApplicationDbContext : DbContext
{
    public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
        : base(options)
    {
    }

    public DbSet<User> Users { get; set; }
    public DbSet<Treino> Treinos { get; set; }
    public DbSet<Tecnica> Tecnicas { get; set; }
    public DbSet<TreinoTecnica> TreinoTecnicas { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // Configuração User
        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasIndex(e => e.Email).IsUnique();
            entity.Property(e => e.Nome).IsRequired().HasMaxLength(200);
            entity.Property(e => e.Email).IsRequired().HasMaxLength(200);
            entity.Property(e => e.SenhaHash).IsRequired();
        });

        // Configuração Treino
        modelBuilder.Entity<Treino>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.HasOne(e => e.Usuario)
                  .WithMany(u => u.Treinos)
                  .HasForeignKey(e => e.UsuarioId)
                  .OnDelete(DeleteBehavior.Cascade);
            entity.Property(e => e.Tipo).IsRequired().HasMaxLength(100);
        });

        // Configuração Tecnica
        modelBuilder.Entity<Tecnica>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Nome).IsRequired().HasMaxLength(200);
            entity.HasIndex(e => e.Nome);
        });

        // Configuração TreinoTecnica (tabela de junção)
        modelBuilder.Entity<TreinoTecnica>(entity =>
        {
            entity.HasKey(e => new { e.TreinoId, e.TecnicaId });
            entity.HasOne(e => e.Treino)
                  .WithMany(t => t.TreinoTecnicas)
                  .HasForeignKey(e => e.TreinoId)
                  .OnDelete(DeleteBehavior.Cascade);
            entity.HasOne(e => e.Tecnica)
                  .WithMany(t => t.TreinoTecnicas)
                  .HasForeignKey(e => e.TecnicaId)
                  .OnDelete(DeleteBehavior.Cascade);
        });
    }
}

