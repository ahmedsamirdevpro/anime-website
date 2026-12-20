package com.ahmedsamir.anime.service;

import com.ahmedsamir.anime.exception.AnimeNotFoundException;
import com.ahmedsamir.anime.model.Anime;

import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

@Service
public class AnimeCatalog {

    private final List<Anime> animes = new ArrayList<>(List.of(
            new Anime(
                    1L,
                    "Fullmetal Alchemist: Brotherhood",
                    "Adventure, Fantasy",
                    2009,
                    "Two brothers search for the Philosopher's Stone."
            ),
            new Anime(
                    2L,
                    "Attack on Titan",
                    "Action, Drama",
                    2013,
                    "Humanity fights for survival against giant Titans."
            ),
            new Anime(
                    3L,
                    "Death Note",
                    "Mystery, Thriller",
                    2006,
                    "A student discovers a notebook with deadly powers."
            )
    ));

    public List<Anime> findAll() {
        return animes;
    }

    public Anime findById(Long id) {
        return animes.stream()
                .filter(anime -> Objects.equals(anime.getId(), id))
                .findFirst()
                .orElseThrow(() -> new AnimeNotFoundException(id));
    }

    public Anime save(Anime anime) {
        long nextId = animes.stream()
                .map(Anime::getId)
                .filter(Objects::nonNull)
                .mapToLong(Long::longValue)
                .max()
                .orElse(0L) + 1L;

        anime.setId(nextId);
        animes.add(anime);

        return anime;
    }
}