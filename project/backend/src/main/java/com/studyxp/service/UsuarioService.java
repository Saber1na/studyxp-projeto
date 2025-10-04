package com.studyxp.service;

import com.studyxp.model.Usuario;
import com.studyxp.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder; // Importe o PasswordEncoder
import org.springframework.stereotype.Service;

@Service
public class UsuarioService {

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Autowired
    private PasswordEncoder passwordEncoder; // Injete o codificador de senha

    public Usuario buscarUsuarioPorId(Long id) {
        return usuarioRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Usuário não encontrado com o id: " + id));
    }

    // --- NOVO MÉTODO PARA REGISTRAR USUÁRIOS ---
    public Usuario registrarNovoUsuario(Usuario novoUsuario) {
        // Criptografa a senha antes de salvar
        novoUsuario.setSenha(passwordEncoder.encode(novoUsuario.getSenha()));
        novoUsuario.setNivel(1); // Nível inicial
        novoUsuario.setXp(0);   // XP inicial
        return usuarioRepository.save(novoUsuario);
    }
}