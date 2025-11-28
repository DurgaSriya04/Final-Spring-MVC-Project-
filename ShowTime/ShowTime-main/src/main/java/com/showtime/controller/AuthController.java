package com.showtime.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.showtime.model.User;
import com.showtime.service.UserService;

// Handles user registration, login, and logout.
@Controller
public class AuthController {
	
	@Autowired
	private UserService userService; 

	// Displays the user registration page.
	@GetMapping("/register")
	public String showRegisterPage(Model model) {
		model.addAttribute("user", new User()); // Bind an empty user object to the form.
		return "register";
	}
	
	// Processes the registration form submission.
	@PostMapping("/register")
	public String registerUser(
			@Valid 
			@ModelAttribute("user") User user, 
			BindingResult bindingResult, 
			RedirectAttributes redirectAttributes) {
		
		// Return to form if validation errors exist.
		if(bindingResult.hasErrors()) {
			return "register";
		}
		
		boolean isSuccessfull = userService.registerUser(user);
		
		if(isSuccessfull) {
			redirectAttributes.addFlashAttribute("successMessage", "Registration successful! Please login.");
			return "redirect:/login"; // Redirect to login on success.
		}else {
			// Redirect back to register with error if email is a duplicate.
			redirectAttributes.addFlashAttribute("errorMessage","An account with this email already exist.");
			return "redirect:/register";
		}
	}
	
	// Displays the user login page.
	@GetMapping("/login")
	public String showLoginPage() {
		return "login";
	}
	
	// Processes the login form submission.
	@PostMapping("/login")
	public String loginUser(@RequestParam("email") String email,
	                        @RequestParam("password") String password,
	                        HttpSession session,
	                        Model model,
	                        RedirectAttributes redirectAttributes) {
	    
	    User user = userService.loginUser(email, password);

	    if (user != null) {
	        session.setAttribute("user", user); // Store authenticated user in the session.
	        redirectAttributes.addFlashAttribute("successMessage", "Login successful!");
	        return "redirect:/"; // Go to the home page.
	    } else {
	        model.addAttribute("errorMessage", "Invalid email or password."); // Add error for failed login.
	        return "login";
	    }
	}
	
	// Invalidates the session and logs the user out.
	@GetMapping("logout")
	public String logout(HttpSession session) {
		session.invalidate(); // Clear session data.
		return "redirect:/login";
	}
}