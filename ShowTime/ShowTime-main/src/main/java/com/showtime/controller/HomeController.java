package com.showtime.controller;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import com.showtime.model.Movie;
import com.showtime.service.MovieService;
import com.showtime.service.ShowtimeService;

// Controller for all public-facing pages: Home, Movie Details, and Search.
@Controller
public class HomeController {

	@Autowired
	private MovieService movieService;  
	
	@Autowired
	private ShowtimeService showtimeService;  
	
	// Handles the root URL and displays the home page content.
	@GetMapping("/")
	public String showHomePage(Model model, HttpSession session) {
        String selectedCity = (String) session.getAttribute("selectedCity");
		
		// Logic to force city selection if not already set.
        if(selectedCity == null) {
        	model.addAttribute("showCityModal", true);
        } else {
        	model.addAttribute("showCityModal", false);
        	model.addAttribute("selectedCity", selectedCity);
        	
        	// Fetch city-specific movie data.
        	Movie latestMovie = movieService.findLatestMovieByCity(selectedCity);
            model.addAttribute("latestMovie", latestMovie);
        	
        	List<Movie> nowShowingMovies = movieService.getMoviesByStatusAndCity("Now Showing", selectedCity);
            List<Movie> upcomingMovies = movieService.getMoviesByStatus("Upcoming");

            // Add movie lists for display.
            model.addAttribute("nowShowingMovies", nowShowingMovies);
            model.addAttribute("upcomingMovies", upcomingMovies);

        }
        return "index";	// Return the home page view.
    }
	
	// Displays the detailed page for a specific movie.
	@GetMapping("/movie/{id}")
	public String movieDetailPage(@PathVariable("id") int id, Model model, HttpSession session) {
		String selectedCity = (String) session.getAttribute("selectedCity");
		
		// Must have a city selected to view movie details.
		if (selectedCity == null) {
		    return "redirect:/";
		}
		
	    model.addAttribute("selectedCity", selectedCity);
	    
		Movie movie = movieService.getMovieById(id);
		
		// Handle case where movie ID is invalid or not found.
		if(movie == null) {
			return "redirect:/";
		}
		
		model.addAttribute("movie", movie);
		
		// Fetch available languages for the movie in the selected city.
		if (selectedCity != null) {
	        List<String> availableLanguages = showtimeService.getLanguagesByMovieAndCity(id, selectedCity);
	        model.addAttribute("availableLanguages", availableLanguages);
	    }
		return "movie-details";
	}
	
	// Handles movie search requests based on a query string.
	@GetMapping("/search")
	public String searchMovies(@RequestParam("query") String query, Model model, HttpSession session) {
		String selectedCity = (String) session.getAttribute("selectedCity");
		
		// Enforce city selection.
		if(selectedCity == null) {
			return "redirect:/";
		}
		
		// Redirect if the search query is empty.
		if (query == null || query.trim().isEmpty()) {
	        return "redirect:/";
	    }
		
		// Perform the search restricted to the selected city.
		List<Movie> searchResults = movieService.searchMoviesInCity(query, selectedCity);
		
		model.addAttribute("searchResults", searchResults);
		model.addAttribute("selectedCity", selectedCity);
		model.addAttribute("searchQuery", query);
		
		return "search-results";
	}
}