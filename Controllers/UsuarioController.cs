using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using BlogPessoal.DTOs;
using BlogPessoal.Models;
using BlogPessoal.Repositories.Interfaces;
using BlogPessoal.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace BlogPessoal.Controllers
{
    [Route("api/usuarios")]
    [ApiController]
    public class UsuarioController : ControllerBase
    {
        private readonly IUsuarioRepository _repository;
        private readonly IAuthService _authService;

        // O ASP.NET Core injeta automaticamente o repositório e o serviço de autenticação
        public UsuarioController(IUsuarioRepository repository, IAuthService authService)
        {
            _repository = repository;
            _authService = authService;
        }

        // Retorna todos os utilizadores (Protegido: Apenas utilizadores autenticados podem listar)
        [HttpGet]
        [Authorize]
        public async Task<ActionResult<IEnumerable<Usuario>>> GetAll()
        {
            var usuarios = await _repository.BuscarTodosAsync();
            return Ok(usuarios);
        }

        // Retorna um utilizador específico pelo seu ID único (Protegido)
        [HttpGet("{id}")]
        [Authorize]
        public async Task<ActionResult<Usuario>> GetById(long id)
        {
            var usuario = await _repository.BuscarPorIdAsync(id);
            if (usuario == null) return NotFound("Utilizador não encontrado.");
            return Ok(usuario);
        }

        // Endpoint para registar um novo utilizador no sistema (Livre de autenticação)
        [HttpPost("cadastrar")]
        [AllowAnonymous]
        public async Task<ActionResult<Usuario>> Cadastrar([FromBody] Usuario usuario)
        {
            try
            {
                var novoUsuario = await _authService.CadastrarUsuarioAsync(usuario);
                if (novoUsuario == null)
                {
                    return BadRequest("O e-mail/utilizador fornecido já se encontra registado.");
                }

                return CreatedAtAction(nameof(GetById), new { id = novoUsuario.Id }, novoUsuario);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Erro interno ao processar o registo: {ex.Message}");
            }
        }

        // Endpoint para autenticar um utilizador e gerar o Token JWT correspondente (Livre de autenticação)
        [HttpPost("login")]
        [AllowAnonymous]
        public async Task<ActionResult<UsuarioLogin>> Login([FromBody] UsuarioLogin usuarioLogin)
        {
            try
            {
                var respostaAutenticacao = await _authService.AutenticarUsuarioAsync(usuarioLogin);
                if (respostaAutenticacao == null)
                {
                    return Unauthorized("E-mail ou palavra-passe incorretos.");
                }

                return Ok(respostaAutenticacao);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Erro interno ao processar o login: {ex.Message}");
            }
        }

        // Endpoint para atualizar os dados cadastrais do perfil do utilizador (Protegido)
        [HttpPut("{id}")]
        [Authorize]
        public async Task<ActionResult<Usuario>> Put(long id, [FromBody] Usuario usuario)
        {
            if (id != usuario.Id) return BadRequest("IDs divergentes.");

            var usuarioAtualizado = await _repository.AtualizarAsync(usuario);
            if (usuarioAtualizado == null) return NotFound("Utilizador não encontrado para atualização.");

            return Ok(usuarioAtualizado);
        }

        // Endpoint para remover um utilizador do sistema pelo ID (Protegido: Apenas administradores)
        [HttpDelete("{id}")]
        [Authorize(Roles = "ADMIN")]
        public async Task<IActionResult> Delete(long id)
        {
            var deletado = await _repository.DeletarAsync(id);
            if (!deletado) return NotFound("Utilizador não encontrado.");
            return NoContent();
        }
    }
}