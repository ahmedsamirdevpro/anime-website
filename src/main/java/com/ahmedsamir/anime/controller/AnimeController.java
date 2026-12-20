package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.model.Anime;
import com.ahmedsamir.anime.service.AnimeCatalog;

import jakarta.validation.Valid;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AnimeController {

    private final AnimeCatalog animeCatalog;

    public AnimeController(AnimeCatalog animeCatalog) {
        this.animeCatalog = animeCatalog;
    }

    @GetMapping("/anime")
    public String list(Model model) {
        model.addAttribute("animes", animeCatalog.findAll());
        return "anime-list";
    }

    @GetMapping("/anime/new")
    public String showForm(Model model) {
        model.addAttribute("anime", new Anime());
        return "anime-form";
    }

    @PostMapping("/anime")
    public String add(@Valid @ModelAttribute("anime") Anime anime, BindingResult bindingResult) {

        if (bindingResult.hasErrors()) {
            return "anime-form";
        }
        animeCatalog.save(anime);
        return "redirect:/anime";
    }
}