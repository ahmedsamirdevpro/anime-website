package com.ahmedsamir.anime.controller;

import com.ahmedsamir.anime.exception.AnimeNotFoundException;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;

@ControllerAdvice(assignableTypes = AnimeDetailsController.class)
public class GlobalExceptionHandler {

    @ExceptionHandler(AnimeNotFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public String handleAnimeNotFound(AnimeNotFoundException exception, Model model) {

        model.addAttribute("message", exception.getMessage());

        return "anime-not-found";
    }
}