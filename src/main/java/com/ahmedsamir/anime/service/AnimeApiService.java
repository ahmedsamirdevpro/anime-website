package com.ahmedsamir.anime.service;

import com.ahmedsamir.anime.dto.AnimeRequest;
import com.ahmedsamir.anime.dto.AnimeResponse;
import com.ahmedsamir.anime.exception.AnimeNotFoundException;
import com.ahmedsamir.anime.model.Anime;

import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class AnimeApiService {

    private final Map<Long, Anime> animeStore = new LinkedHashMap<>();
    private long nextId = 1L;

    public AnimeApiService() {
        addInitialAnime("Naruto", 220, LocalDate.of(2002, 10, 3));

        addInitialAnime("Attack on Titan", 139, LocalDate.of(2013, 4, 7));

        addInitialAnime("Death Note", 37, LocalDate.of(2006, 10, 4));
    }

    public List<AnimeResponse> findAll() {
        return animeStore.values()
                .stream()
                .map(this::toResponse)
                .toList();
    }

    public AnimeResponse findById(long id) {
        return toResponse(getAnimeOrThrow(id));
    }

    public AnimeResponse create(AnimeRequest request) {
        Anime anime = new Anime(nextId++, request.title(), "Anime", request.releaseDate() != null ? request.releaseDate().getYear() : 0, "");

        anime.setEpisodes(request.episodes());
        anime.setReleaseDate(request.releaseDate());

        animeStore.put(anime.getId(), anime);

        return toResponse(anime);
    }

    public AnimeResponse replace(long id, AnimeRequest request) {
        Anime anime = getAnimeOrThrow(id);

        anime.setTitle(request.title());
        anime.setEpisodes(request.episodes());
        anime.setReleaseDate(request.releaseDate());

        anime.setReleaseYear(request.releaseDate() != null ? request.releaseDate().getYear() : 0);

        return toResponse(anime);
    }

    public void delete(long id) {
        getAnimeOrThrow(id);
        animeStore.remove(id);
    }

    private Anime getAnimeOrThrow(long id) {
        Anime anime = animeStore.get(id);

        if (anime == null) {
            throw new AnimeNotFoundException(id);
        }

        return anime;
    }

    private void addInitialAnime(
            String title,
            int episodes,
            LocalDate releaseDate) {

        Anime anime = new Anime(nextId, title, "Anime", releaseDate.getYear(), "");

        anime.setEpisodes(episodes);
        anime.setReleaseDate(releaseDate);

        animeStore.put(nextId, anime);
        nextId++;
    }

    private AnimeResponse toResponse(Anime anime) {
        return new AnimeResponse(
                anime.getId(),
                anime.getTitle(),
                anime.getEpisodes(),
                anime.getReleaseDate()
        );
    }
}