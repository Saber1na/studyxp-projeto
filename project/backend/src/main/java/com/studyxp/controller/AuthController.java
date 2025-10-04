package com.studyxp.controller;

import com.studyxp.model.Usuario;
import com.studyxp.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    @Autowired
    private UsuarioService usuarioService;

    @PostMapping("/register")
    public ResponseEntity<Usuario> registrarUsuario(@RequestBody Usuario novoUsuario) {
        Usuario usuarioSalvo = usuarioService.registrarNovoUsuario(novoUsuario);
        return ResponseEntity.ok(usuarioSalvo);
    }

    // No futuro, o método de login será mais complexo, mas por agora, este é um placeholder
    @PostMapping("/login")
    public ResponseEntity<String> login(@RequestBody Usuario loginRequest) {
        // Lógica de login completa (verificar senha, etc.) virá aqui.
        // Por enquanto, apenas um placeholder.
        return ResponseEntity.ok("Login placeholder bem-sucedido");
    }
}