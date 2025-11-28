package com.showtime.controller;

import com.showtime.model.Movie;
import com.showtime.service.MovieService;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

// Handles REST API requests for movie cast details.
@RestController
@RequestMapping("/api/movies")
public class MovieCastApiController {

    @Autowired
    private MovieService movieService; // Service for fetching movie data.

    // Retrieves a movie's cast list by ID as JSON.
    @GetMapping("/{id}/cast")
    public ResponseEntity<List<String>> getMovieCast(@PathVariable("id") int id) {
        Movie movie = movieService.getMovieById(id);

        // Handle cases where movie is not found or cast data is missing.
        if (movie == null || movie.getCast() == null || movie.getCast().isEmpty()) {
            return ResponseEntity.ok(Collections.emptyList());
        }

        // Split the stored comma-separated string into a List<String>.
        List<String> castList = Arrays.asList(movie.getCast().split("\\s*,\\s*"));
        
        return ResponseEntity.ok(castList); // Returns the list, auto-converted to JSON.
    }
}