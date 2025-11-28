package com.showtime.controller;

import com.showtime.model.Movie;
import com.showtime.model.User;
import com.showtime.service.MovieService;
import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

// Handles administrative CRUD operations for movie entities.
@Controller
@RequestMapping("/admin/movies")
public class MovieController {

    @Autowired
    private MovieService movieService;  
    
    // Helper to check if the current user is an admin.
    private boolean isAdmin(HttpSession session) {
        User adminUser = (User) session.getAttribute("adminUser");
        return adminUser != null && "ADMIN".equals(adminUser.getRole());
    }

    // Displays the movie management page, supporting search/listing.
    @GetMapping
    public String showMovieManagementPage(@RequestParam(value = "search", required = false) String search, Model model, HttpSession session) {
    	if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
        
        List<Movie> movieList = movieService.getMovies(search);
        model.addAttribute("movies", movieList);
        model.addAttribute("currentSearch", search); // Persist search query in the model.

        if (!model.containsAttribute("movie")) {
            model.addAttribute("movie", new Movie()); // Initialize Movie object for the 'Add' form.
        }
        return "movie-management";
    }

    // Handles submission for adding a new movie.
    @PostMapping("/add")
    public String addMovie(@Valid @ModelAttribute("movie") Movie movie,
                           BindingResult bindingResult,
                           Model model,
                           RedirectAttributes redirectAttributes,
                           HttpSession session) {
        
    	if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
    	
        if(bindingResult.hasErrors()) {
            model.addAttribute("movies", movieService.getAllMovies());
            return "movie-management"; // Return to form if validation fails.
        }
        
        movieService.addMovie(movie);
        redirectAttributes.addFlashAttribute("successMessage", "Movie added successfully!");
        return "redirect:/admin/movies";
    }
    
    // Displays the movie management page pre-filled for editing.
    @GetMapping("/edit/{id}")
    public String editMovie(@PathVariable("id") int id, Model model, HttpSession session) {
    	if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
    	
        Movie movie = movieService.getMovieById(id);
        model.addAttribute("movie", movie); // Load the movie to be edited.
        model.addAttribute("movies", movieService.getAllMovies());
        return "movie-management"; 
    }
    
    // Handles submission for updating an existing movie.
    @PostMapping("/update")
    public String updateMovie(@Valid @ModelAttribute("movie") Movie movie,
                              BindingResult bindingResult, // <-- CORRECTED ORDER
                              Model model,
                              RedirectAttributes redirectAttributes,
                              HttpSession session) {
        
    	if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
    	
        if(bindingResult.hasErrors()) {
            model.addAttribute("movies", movieService.getAllMovies());
            return "movie-management"; // Return to form if validation fails.
        }
        
        movieService.updateMovie(movie);
        redirectAttributes.addFlashAttribute("successMessage", "Movie : "+movie.getTitle() +" updated successfully!");
        return "redirect:/admin/movies";
    }
    
    // Deletes a movie by ID.
    @PostMapping("/delete/{id}")
    public String deleteMovie(@PathVariable("id") int id, RedirectAttributes redirectAttributes, HttpSession session) {
    	if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
    	
    	Movie movie = movieService.getMovieById(id);
        movieService.deleteMovie(id); 
        redirectAttributes.addFlashAttribute("successMessage", "Movie : " +movie.getTitle()+ " deleted successfully!");
        return "redirect:/admin/movies";
    }
}