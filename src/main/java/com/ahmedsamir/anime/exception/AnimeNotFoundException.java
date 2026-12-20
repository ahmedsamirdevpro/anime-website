package com.ahmedsamir.anime.exception;

public class AnimeNotFoundException extends RuntimeException {

    public AnimeNotFoundException(Long id) {
        super("Anime with ID " + id + " was not found.");
    }
}