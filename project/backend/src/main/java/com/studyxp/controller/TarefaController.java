package com.studyxp.controller;

import com.studyxp.model.Tarefa;
import com.studyxp.service.TarefaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/tarefas")
@CrossOrigin(origins = "*")
public class TarefaController {
    @Autowired private TarefaService tarefaService;

    @GetMapping
    public ResponseEntity<List<Tarefa>> getTarefasPorUsuario() {
        return ResponseEntity.ok(tarefaService.listarTarefasPorUsuario(1L)); // Padrão usuário 1
    }

    @PostMapping
    public ResponseEntity<Tarefa> criarTarefa(@RequestBody Tarefa tarefa) {
        return ResponseEntity.ok(tarefaService.criarNovaTarefa(tarefa));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Tarefa> atualizarTarefa(@PathVariable Long id, @RequestBody Tarefa tarefa) {
        return ResponseEntity.ok(tarefaService.atualizarTarefa(id, tarefa));
    }
}