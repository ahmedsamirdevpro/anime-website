package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.exception.AnimeNotFoundException;
import com.ahmedsamir.anime.model.Anime;
import com.ahmedsamir.anime.service.AnimeCatalog;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.ResponseStatus;

@Controller
public class AnimeDetailsController {

    private final AnimeCatalog animeCatalog;

    public AnimeDetailsController(AnimeCatalog animeCatalog) {
        this.animeCatalog = animeCatalog;
    }

    @GetMapping("/animes/{id}")
    public String details(@PathVariable("id") Long id, Model model) {
        Anime anime = animeCatalog.findById(id);
        model.addAttribute("anime", anime);
        return "anime-details";
    }

    @ExceptionHandler(AnimeNotFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public String handleAnimeNotFound(AnimeNotFoundException exception, Model model) {
        model.addAttribute("message", exception.getMessage());
        return "anime-not-found";
    }
}