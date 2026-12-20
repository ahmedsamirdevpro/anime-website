package com.ahmedsamir.anime.model;

public class Anime {

    private final Long id;
    private final String title;
    private final String genre;
    private final int releaseYear;
    private final String synopsis;

    public Anime(Long id, String title, String genre, int releaseYear, String synopsis) {
        this.id = id;
        this.title = title;
        this.genre = genre;
        this.releaseYear = releaseYear;
        this.synopsis = synopsis;
    }

    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getGenre() {
        return genre;
    }

    public int getReleaseYear() {
        return releaseYear;
    }

    public String getSynopsis() {
        return synopsis;
    }
}