package com.ahmedsamir.anime.service;

import com.ahmedsamir.anime.exception.AnimeNotFoundException;
import com.ahmedsamir.anime.model.Anime;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AnimeCatalog {

    private final List<Anime> animes = List.of(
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
    );

    public List<Anime> findAll() {
        return animes;
    }

    public Anime findById(Long id) {
        return animes.stream()
                .filter(anime -> anime.getId().equals(id))
                .findFirst()
                .orElseThrow(() -> new AnimeNotFoundException(id));
    }
}