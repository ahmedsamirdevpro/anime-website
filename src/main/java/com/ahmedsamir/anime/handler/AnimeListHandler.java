package com.ahmedsamir.anime.handler;

import com.ahmedsamir.anime.service.AnimeCatalog;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.Controller;

@Component("/animes")
public class AnimeListHandler implements Controller {

    private final AnimeCatalog animeCatalog;

    public AnimeListHandler(AnimeCatalog animeCatalog) {
        this.animeCatalog = animeCatalog;
    }

    @Override
    public ModelAndView handleRequest(HttpServletRequest request, HttpServletResponse response) {
        ModelAndView modelAndView = new ModelAndView("anime-list");
        modelAndView.addObject("animes", animeCatalog.findAll());
        return modelAndView;
    }
}