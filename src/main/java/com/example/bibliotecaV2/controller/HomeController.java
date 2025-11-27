package com.example.bibliotecaV2.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home() {
        return "index"; // vai procurar WEB-INF/views/index.jsp
    }
}
