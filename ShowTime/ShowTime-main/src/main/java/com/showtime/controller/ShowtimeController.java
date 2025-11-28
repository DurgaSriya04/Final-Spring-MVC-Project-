package com.showtime.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.showtime.model.Movie;
import com.showtime.model.Showtime;
import com.showtime.model.Theater;
import com.showtime.model.User;
import com.showtime.service.MovieService;
import com.showtime.service.ShowtimeService;
import com.showtime.service.TheaterService;

// Handles administrative CRUD operations for showtimes.
@Controller
@RequestMapping("/admin/showtimes")
public class ShowtimeController {

	@Autowired
	private ShowtimeService showtimeService;  
	
	@Autowired
	private MovieService movieService;  
	
	@Autowired
	private TheaterService theaterService;  
	
	// Helper to check if the current user is an admin.
	private boolean isAdmin(HttpSession session) {
        User adminUser = (User) session.getAttribute("adminUser");
        return adminUser != null && "ADMIN".equals(adminUser.getRole());
    }

	// Displays the showtime management page with all required data.
	@GetMapping
	public String showShowtimeManagementPage(Model model, HttpSession session) {
		if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
		
		List<Showtime> showtimes = showtimeService.getAllShowtimes();
		List<Movie> movies = movieService.getAllMovies();
		List<Theater> theaters = theaterService.getAllTheaters();
		
		// Add lists for the data table and form dropdowns.
		model.addAttribute("showtimes", showtimes);
		model.addAttribute("movies", movies);
		model.addAttribute("theaters", theaters);
		
		// Initialize empty Showtime object for the 'Add' form.
		if (!model.containsAttribute("showtime")) {
			model.addAttribute("showtime", new Showtime());
		}
		
		return "showtime-management";
	}
	
	// Handles submission for adding a new showtime.
	@PostMapping("/add")
	public String addShowtime(
			@RequestParam("movieId") int movieId,
			@RequestParam("theaterId") int theaterId,
			@RequestParam("showDate") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate showDate,
			@RequestParam("startTime") @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime startTime,
			@RequestParam("ticketPrice") Double ticketPrice,
			@RequestParam("language") String language,
			RedirectAttributes redirectAttributes,
			HttpSession session
			) {
		
		if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.

		// Basic server-side validation checks.
	    if (showDate == null || showDate.isBefore(LocalDate.now())) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Please select a future date.");
	        return "redirect:/admin/showtimes";
	    }
	    if (startTime == null) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Please select a valid time.");
	        return "redirect:/admin/showtimes";
	    }
	    if (ticketPrice == null || ticketPrice <= 0) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Please enter a valid ticket price.");
	        return "redirect:/admin/showtimes";
	    }
	    if (language == null || language.trim().isEmpty()) {
	        redirectAttributes.addFlashAttribute("errorMessage", "Please enter a language.");
	        return "redirect:/admin/showtimes";
	    }
	    
	    // Fetching related entities (Movie/Theater) from their IDs.
	    Movie movie = movieService.getMovieById(movieId);
	    Theater theater = theaterService.getTheaterById(theaterId);
	    
	    // Creating and mapping the Showtime entity fields.
	    Showtime showtime = new Showtime();
	    showtime.setMovie(movie);
	    showtime.setTheater(theater);
	    showtime.setShowDate(showDate);
	    showtime.setStartTime(startTime);
	    showtime.setTicketPrice(ticketPrice);
	    showtime.setLanguage(language);
	    
		showtimeService.addShowtime(showtime);
		
		redirectAttributes.addFlashAttribute("successMessage", "Showtime added successfully!");
		return "redirect:/admin/showtimes";
	}
	
	// Deletes a showtime by its ID.
	@PostMapping("/delete/{id}")
	public String deleteShowtime(@PathVariable("id") int id, RedirectAttributes redirectAttributes, HttpSession session) {
		if (!isAdmin(session)) return "redirect:/admin/login"; // Enforce admin access.
		
		showtimeService.deleteShowtime(id);
		redirectAttributes.addFlashAttribute("successMessage", "Showtime deleted successfully!");
		return "redirect:/admin/showtimes";
	}
}