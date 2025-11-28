package com.showtime.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

// Controller to manage the user's selected location (city).
@Controller
public class LocationController {

	// Sets the user's selected city in the session.
	@PostMapping("/select-city")
	public String selectCity(@RequestParam("city") String city, HttpSession session) {
		session.setAttribute("selectedCity", city); // Store city preference for location-based filtering.
		return "redirect:/"; // Redirect to the home page to load city-specific content.
	}
}