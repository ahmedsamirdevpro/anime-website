package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.model.Anime;
import com.ahmedsamir.anime.service.AnimeCatalog;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class AnimeDetailsController {

    private final AnimeCatalog animeCatalog;

    public AnimeDetailsController(AnimeCatalog animeCatalog) {
        this.animeCatalog = animeCatalog;
    }

    @GetMapping({"/animes/{id}", "/anime/{id}"})
    public String details(@PathVariable("id") Long id, Model model) {

        Anime anime = animeCatalog.findById(id);
        model.addAttribute("anime", anime);

        return "anime-details";
    }
}