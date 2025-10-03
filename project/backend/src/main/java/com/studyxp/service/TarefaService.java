package com.studyxp.service;

import com.studyxp.model.*;
import com.studyxp.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class TarefaService {
    @Autowired private TarefaRepository tarefaRepository;
    @Autowired private UsuarioRepository usuarioRepository;

    public List<Tarefa> listarTarefasPorUsuario(Long usuarioId) {
        return tarefaRepository.findByUsuarioId(usuarioId);
    }

    public Tarefa criarNovaTarefa(Tarefa tarefa) {
        Usuario usuario = usuarioRepository.findById(1L).orElseThrow(() -> new RuntimeException("Usuário ID 1 não encontrado."));
        tarefa.setUsuario(usuario);
        tarefa.setStatus(StatusTarefa.PENDENTE);
        return tarefaRepository.save(tarefa);
    }

    public Tarefa atualizarTarefa(Long id, Tarefa tarefaDetalhes) {
        Tarefa tarefaExistente = tarefaRepository.findById(id).orElseThrow(() -> new RuntimeException("Tarefa não encontrada: " + id));
        Usuario usuario = tarefaExistente.getUsuario();

        if (tarefaExistente.getStatus() == StatusTarefa.PENDENTE && tarefaDetalhes.getStatus() == StatusTarefa.CONCLUIDA) {
            usuario.setXp(usuario.getXp() + tarefaExistente.getXpValor());
            usuarioRepository.save(usuario);
        } else if (tarefaExistente.getStatus() == StatusTarefa.CONCLUIDA && tarefaDetalhes.getStatus() == StatusTarefa.PENDENTE) {
            usuario.setXp(usuario.getXp() - tarefaExistente.getXpValor());
            usuarioRepository.save(usuario);
        }

        tarefaExistente.setStatus(tarefaDetalhes.getStatus());
        return tarefaRepository.save(tarefaExistente);
    }
}
