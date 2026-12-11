package com.Stream.Stream.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.Stream.Stream.model.Video;
import com.Stream.Stream.service.VideoService;

@RequestMapping("/videos")
@RestController
public class VideoController {

    private final VideoService videoService;

    public VideoController(VideoService videoService) {
        this.videoService = videoService;
    }

    @GetMapping("/conteudos")
    public List<Video> listar(@RequestParam Long conteudoId) {
        return videoService.listar(conteudoId);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Video> buscarPorId(@PathVariable Long id) {
        Video video = videoService.buscarPorId(id);
        if (video == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(video);
    }

    @PostMapping
    public ResponseEntity<Video> cadastrar(@RequestParam Long conteudoId, @RequestBody Video video) {
        Video salvo = videoService.cadastrar(conteudoId, video);
        if (salvo == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.status(HttpStatus.CREATED).body(salvo);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Video> atualizar(@PathVariable Long id, @RequestBody Video video) {
        Video atualizado = videoService.atualizar(id, video);
        if (atualizado == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(atualizado);
    }

    @PutMapping("/{id}/progresso")
    public ResponseEntity<Video> atualizarProgresso(@PathVariable Long id, @RequestBody Video video) {
        Video atualizado = videoService.atualizarProgresso(id, video.getSegundosAssistidos());
        if (atualizado == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(atualizado);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> excluir(@PathVariable Long id) {
        boolean excluiu = videoService.excluir(id);
        if (!excluiu) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.noContent().build();
    }

}
