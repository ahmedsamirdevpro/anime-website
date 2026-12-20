package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.service.AnimeCatalog;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final AnimeCatalog animeCatalog;

    public HomeController(AnimeCatalog animeCatalog) {
        this.animeCatalog = animeCatalog;
    }

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("featuredAnimes", animeCatalog.findAll().stream().limit(2).toList());
        return "home";
    }
}