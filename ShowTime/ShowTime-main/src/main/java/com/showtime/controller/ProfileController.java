package com.showtime.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.showtime.model.Booking;
import com.showtime.model.BookingHistoryViewModel;
import com.showtime.model.User;
import com.showtime.service.BookingService;
import com.showtime.service.UserService;

// Controller for managing user profiles, personal info updates, and booking history.
@Controller
public class ProfileController {
	
	@Autowired
	private BookingService bookingService; 
	
	@Autowired
	private UserService userService; 

	// Displays the main user profile dashboard.
	@GetMapping("/profile")
	public String showProfilePage(HttpSession session, Model model) {
		User user = (User) session.getAttribute("user");
		String selectedCity = (String) session.getAttribute("selectedCity");
		
		// Enforce authentication.
		if(user == null) {
			return "redirect:/login";
		}
		
		model.addAttribute("user", user);
		model.addAttribute(selectedCity);
		
		return "profile";
	}
	
	// Displays the form for editing personal information.
	@GetMapping("/profile/edit")
	public String showEditProfileForm(HttpSession session, Model model) {
		String selectedCity = (String) session.getAttribute("selectedCity");
		
		User user = (User) session.getAttribute("user");
		if(user == null) {
			return "redirect:/"; // Redirect if not logged in.
		}
		
		// Pass user object to pre-fill the form fields.
		model.addAttribute("user", user);
		model.addAttribute("selectedCity", selectedCity);
		
		return "personal-info";
	}
	
	// Processes the personal info form submission and updates the user details.
	@PostMapping("/profile/update")
	public String updateProfile(@ModelAttribute("user") User formData, HttpSession session, RedirectAttributes redirectAttributes) {
		User loggedInUser = (User) session.getAttribute("user");
		if(loggedInUser == null) {
			return "redirect:/login"; // Enforce authentication.
		}
		
		// Update only the mutable fields (e.g., full name).
		loggedInUser.setFullName(formData.getFullName());
		User updatedUser = userService.updateUser(loggedInUser);
		session.setAttribute("user", updatedUser); // Update the user object in session.
		
		redirectAttributes.addFlashAttribute("successMessage", "Your profile has been updated successfully!");
		return "redirect:/profile";
	}
	
	
	// Displays the user's booking history (upcoming and past bookings).
	@GetMapping("/booking-history")
	@Transactional(readOnly = true)
	public String showBookingHistoryPage(HttpSession session, Model model) {
		String selectedCity = (String) session.getAttribute("selectedCity");
		
		User user = (User) session.getAttribute("user");
		if(user == null) {
			return "redirect:/login"; // Enforce authentication.
		}
		
		List<Booking> allBookings = bookingService.getBookingsByUserId(user.getId());
		
		List<BookingHistoryViewModel> upcomingBookings = new ArrayList<>();
		List<BookingHistoryViewModel> pastBookings = new ArrayList<>();
		
		// Separate bookings into past and upcoming based on show date.
		for(Booking booking : allBookings) {
			if(booking.getShowtime().getShowDate().isBefore(LocalDate.now())) {
				pastBookings.add(new BookingHistoryViewModel(booking));
			}else {
				upcomingBookings.add(new BookingHistoryViewModel(booking));
			}
		}
		
		model.addAttribute("upcomingBookings", upcomingBookings);
		model.addAttribute("pastBookings", pastBookings);
		model.addAttribute("user", user);
		model.addAttribute("selectedCity", selectedCity);
		
		return "booking-history";
	}
	
	
	// Processes the password change form submission.
	@PostMapping("/profile/change-password")
	public String changePassword(
			@RequestParam("currentPassword") String currentPassword,
			@RequestParam("newPassword") String newPassword,
			@RequestParam("confirmPassword") String confirmPassword,
			HttpSession session,
			RedirectAttributes redirectAttributes
			) {
		
		User user = (User) session.getAttribute("user");
		if(user == null) {
			return "redirect:/login"; // Enforce authentication.
		}
		
		// Check if new and confirm passwords match.
		if(!newPassword.equals(confirmPassword)) {
			redirectAttributes.addFlashAttribute("passwordErrorMessage", "New password and confirm password do not match.");
			return "redirect:/profile/edit";
		}
		
		boolean isSuccessfull = userService.changeUserPassword(user.getId(), currentPassword, newPassword);
		if(isSuccessfull) {
			redirectAttributes.addFlashAttribute("passwordSuccessMessage", "Password changed successfully!");
			return "redirect:/profile/edit";
		}else {
			// Handle incorrect current password scenario.
			redirectAttributes.addFlashAttribute("passwordErrorMessage", "Incorrect current password.");			
		}
		return "redirect:/profile/edit";
	} 
}