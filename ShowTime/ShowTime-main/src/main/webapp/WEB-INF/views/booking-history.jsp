<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Booking History - ShowTime</title>
<script src="https://cdn.tailwindcss.com"></script>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&family=Righteous&display=swap"
	rel="stylesheet">
<style>
body {
	font-family: 'Figtree', sans-serif;
	background-color: #f8f8f8;
}

.logo-font {
	font-family: 'Righteous', cursive;
}
</style>
</head>
<body class="text-gray-900 flex flex-col min-h-screen">
	<!-- Header -->
	<jsp:include page="header.jsp" />

	<main class="container mx-auto px-4 sm:px-6 lg:px-8 py-8 flex-grow">
		<div class="flex items-center space-x-4 mb-8 max-w-4xl mx-auto">
			<!-- Back arrow -->
			<a href="${pageContext.request.contextPath}/profile"
				class="text-gray-600 hover:text-red-500 transition-colors"> <svg
					xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none"
					viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
	                <path stroke-linecap="round" stroke-linejoin="round"
						d="M15 19l-7-7 7-7" />
	            </svg>
			</a>
			<h1 class="text-xl sm:text-2xl font-bold">Your Bookings</h1>
		</div>

		<div class="max-w-4xl mx-auto space-y-12">
			<!-- Upcoming Booking Section -->
			<section>
				<h2 class="text-xl font-semibold mb-4 text-gray-800">🎟️
					Upcoming Bookings</h2>
				<div class="space-y-6">
					<c:choose>
						<c:when test="${not empty upcomingBookings}">
							<c:forEach var="vm" items="${upcomingBookings}">
								<div
									class="bg-white p-5 rounded-2xl shadow-md border border-gray-100 hover:shadow-xl transition-shadow flex flex-col sm:flex-row sm:items-center gap-5">
									<!-- Movie poster -->
									<img src="${vm.booking.showtime.movie.posterUrl}"
										alt="Movie Poster" class="w-28 h-40 rounded-lg object-cover">
									<!-- Booking Details -->
									<div class="flex-1">
										<h3 class="text-lg font-bold text-gray-900">${vm.booking.showtime.movie.title}</h3>
										<p class="text-sm text-gray-500">${vm.booking.showtime.theater.name},
											${vm.booking.showtime.theater.location}</p>
										<p class="text-sm text-gray-500">${vm.formattedShowDateTime}</p>
										<p class="mt-2 text-sm">
											<span class="font-semibold text-gray-700">Seats:</span>
											${vm.booking.bookedSeats}
										</p>
										
										<!-- View & Cancel Ticket -->
										<div class="mt-4">
                                            <c:choose>
                                                <c:when test="${vm.booking.status == 'CONFIRMED'}">
                                                    <div class="flex items-center space-x-3">
                                                        <a href="${pageContext.request.contextPath}/booking/confirmation/${vm.booking.id}"
                                                           class="inline-flex items-center bg-red-500 text-white text-sm font-semibold px-4 py-2 rounded-full shadow hover:bg-red-600 transition">
                                                           View Ticket
                                                        </a>
                                                        <form action="${pageContext.request.contextPath}/booking/cancel/${vm.booking.id}"
                                                              method="post" class="m-0"
                                                              onsubmit="return confirm('Are you sure you want to cancel this booking?');">
                                                            <button type="submit"
                                                                    class="inline-flex items-center bg-gray-200 text-gray-800 text-sm font-semibold px-4 py-2 rounded-full hover:bg-gray-300 transition">
                                                                Cancel
                                                            </button>
                                                        </form>
                                                    </div>
                                                </c:when>
                                                <c:when test="${vm.booking.status == 'CANCELLED'}">
                                                    <span class="inline-block bg-gray-100 text-gray-500 text-sm font-semibold px-4 py-2 rounded-full">
                                                        Cancelled
                                                    </span>
                                                </c:when>
                                            </c:choose>
                                        </div>
										</div>
								</div>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<p class="text-gray-500">You have no upcoming bookings.</p>
						</c:otherwise>
					</c:choose>
				</div>
			</section>

			<!-- Past bookings section -->
			<section>
				<h2 class="text-xl font-semibold mb-4 text-gray-800">📽️ Past Bookings</h2>
				<div class="space-y-6">
					<c:choose>
						<c:when test="${not empty pastBookings}">
							<c:forEach var="vm" items="${pastBookings}">
								<!-- Movie Poster & Booking details -->
								<div
									class="bg-white p-5 rounded-2xl shadow-sm border border-gray-100 opacity-80 hover:shadow-md transition flex flex-col sm:flex-row sm:items-start gap-5">
									<img src="${vm.booking.showtime.movie.posterUrl}"
										alt="Movie Poster" class="w-28 h-40 rounded-lg object-cover">
									<div class="flex-1">
										<h3 class="text-lg font-bold text-gray-900">${vm.booking.showtime.movie.title}</h3>
										<p class="text-sm text-gray-500">${vm.booking.showtime.theater.name},
											${vm.booking.showtime.theater.location}</p>
										<p class="text-sm text-gray-500">${vm.formattedShowDateTime}</p>
										<p class="mt-2 text-sm">
											<span class="font-semibold text-gray-700">Seats:</span>
											${vm.booking.bookedSeats}
										</p>
									</div>
								</div>
							</c:forEach>
						</c:when>
						<c:otherwise>
							<p class="text-gray-500">You have no past bookings.</p>
						</c:otherwise>
					</c:choose>
				</div>
			</section>
		</div>
	</main>
	
	<!-- Footer -->
	<jsp:include page="footer.jsp" />

</body>
</html>