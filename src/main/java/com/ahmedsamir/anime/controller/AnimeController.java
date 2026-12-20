package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.model.Anime;
import com.ahmedsamir.anime.service.AnimeCatalog;
import com.ahmedsamir.anime.service.AnimeImageStorageService;

import jakarta.validation.Valid;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;

@Controller
public class AnimeController {

    private final AnimeCatalog animeCatalog;
    private final AnimeImageStorageService imageStorageService;

    public AnimeController(AnimeCatalog animeCatalog, AnimeImageStorageService imageStorageService) {
        this.animeCatalog = animeCatalog;
        this.imageStorageService = imageStorageService;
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
    public String add(
            @Valid @ModelAttribute("anime") Anime anime,
            BindingResult bindingResult,
            @RequestParam(value = "image", required = false)
            MultipartFile image,
            Model model) {

        if (bindingResult.hasErrors()) {
            return "anime-form";
        }

        if (image != null && !image.isEmpty()) {
            try {
                String imageUrl = imageStorageService.store(image);
                anime.setImageUrl(imageUrl);

            } catch (IllegalArgumentException exception) {
                model.addAttribute("imageError", exception.getMessage());
                return "anime-form";

            } catch (IOException exception) {
                exception.printStackTrace();
                model.addAttribute("imageError", "Unable to save the image. Please try again.");
                return "anime-form";
            }
        }

        animeCatalog.save(anime);
        return "redirect:/anime";
    }
}