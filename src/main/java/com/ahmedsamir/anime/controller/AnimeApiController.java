package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.dto.AnimeRequest;
import com.ahmedsamir.anime.dto.AnimeResponse;
import com.ahmedsamir.anime.service.AnimeApiService;

import jakarta.validation.Valid;

import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import java.net.URI;
import java.util.List;

@RestController
@RequestMapping(path = "/api/anime", produces = MediaType.APPLICATION_JSON_VALUE)
public class AnimeApiController {

    private final AnimeApiService animeApiService;

    public AnimeApiController(AnimeApiService animeApiService) {
        this.animeApiService = animeApiService;
    }

    @GetMapping
    public List<AnimeResponse> findAll() {
        return animeApiService.findAll();
    }

    @GetMapping("/{id}")
    public AnimeResponse findById(@PathVariable("id") long id) {
        return animeApiService.findById(id);
    }

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<AnimeResponse> create(@Valid @RequestBody AnimeRequest request) {
        AnimeResponse created = animeApiService.create(request);
        URI location = ServletUriComponentsBuilder
                .fromCurrentRequest()
                .path("/{id}")
                .buildAndExpand(created.id())
                .toUri();
        return ResponseEntity.created(location).body(created);
    }

    @PutMapping(path = "/{id}", consumes = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<AnimeResponse> replace(
            @PathVariable("id") long id,
            @Valid @RequestBody AnimeRequest request) {

        AnimeResponse updated = animeApiService.replace(id, request);

        return ResponseEntity.ok(updated);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable("id") long id) {
        animeApiService.delete(id);
        return ResponseEntity.noContent().build();
    }
}