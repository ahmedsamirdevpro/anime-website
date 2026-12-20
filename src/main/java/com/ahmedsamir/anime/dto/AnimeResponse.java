package com.ahmedsamir.anime.dto;

import java.time.LocalDate;

public record AnimeResponse(
        long id,
        String title,
        int episodes,
        LocalDate releaseDate
) {
}