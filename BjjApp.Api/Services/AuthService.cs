using BjjApp.Api.Data;
using BjjApp.Api.DTOs;
using BjjApp.Api.Helpers;
using BjjApp.Api.Models;
using Microsoft.EntityFrameworkCore;
using BCrypt.Net;

namespace BjjApp.Api.Services;

public class AuthService : IAuthService
{
    private readonly ApplicationDbContext _context;
    private readonly JwtHelper _jwtHelper;

    public AuthService(ApplicationDbContext context, JwtHelper jwtHelper)
    {
        _context = context;
        _jwtHelper = jwtHelper;
    }

    public async Task<AuthResponseDto?> LoginAsync(LoginDto loginDto)
    {
        var user = await _context.Users
            .FirstOrDefaultAsync(u => u.Email == loginDto.Email);

        if (user == null || !BCrypt.Net.BCrypt.Verify(loginDto.Senha, user.SenhaHash))
        {
            return null;
        }

        var token = _jwtHelper.GenerateToken(user.Id, user.Email);

        return new AuthResponseDto
        {
            Token = token,
            Usuario = new UsuarioDto
            {
                Id = user.Id,
                Nome = user.Nome,
                Email = user.Email
            }
        };
    }

    public async Task<AuthResponseDto?> RegisterAsync(RegisterDto registerDto)
    {
        // Verificar se email já existe
        if (await _context.Users.AnyAsync(u => u.Email == registerDto.Email))
        {
            return null;
        }

        var user = new User
        {
            Nome = registerDto.Nome,
            Email = registerDto.Email,
            SenhaHash = BCrypt.Net.BCrypt.HashPassword(registerDto.Senha),
            DataCriacao = DateTime.UtcNow
        };

        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        var token = _jwtHelper.GenerateToken(user.Id, user.Email);

        return new AuthResponseDto
        {
            Token = token,
            Usuario = new UsuarioDto
            {
                Id = user.Id,
                Nome = user.Nome,
                Email = user.Email
            }
        };
    }
}

