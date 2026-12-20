package com.ahmedsamir.anime.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import jakarta.validation.constraints.PastOrPresent;

import java.time.LocalDate;

public record AnimeRequest(

        @NotBlank(message = "Title must not be blank")
        @Size(max = 100, message = "Title must not exceed 100 characters")
        String title,

        @Min(value = 1, message = "Episodes must be at least 1")
        @Max(value = 5000, message = "Episodes must not exceed 5000")
        int episodes,

        @PastOrPresent(message = "Release date cannot be in the future")
        LocalDate releaseDate

) {
}