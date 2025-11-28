<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShowTime - Movie Booking</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&family=Righteous&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Figtree', sans-serif;
            background-color: #f8f8f8;
        }
        .custom-scrollbar::-webkit-scrollbar { display: none; }
        .custom-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
        .hero-bg-blurry {
            background-image: radial-gradient(circle, #f87171, #ef4444, #dc2626);
            background-size: cover;
            background-position: center;
        }
        .logo-font {
            font-family: 'Righteous', cursive;
        }
    </style>
</head>
<body class="text-gray-900 flex flex-col min-h-screen">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <main class="container mx-auto px-4 sm:px-6 lg:px-8 py-6 flex-grow">
    	<!-- Success & Error Message Block -->
    	<c:if test="${not empty successMessage}">
	        <div id="success-alert" class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4 transition-all duration-500 ease-in-out" role="alert">
	            <span class="block sm:inline">${successMessage}</span>
	        </div>
	    </c:if>
	    <c:if test="${not empty errorMessage}">
			<div id="error-alert" class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-4 transition-all duration-500 ease-in-out" role="alert">
	            <span class="block sm:inline">${errorMessage}</span>
	        </div>
	    </c:if>
    	
    	<!-- search bar -->
        <section class="mb-8">
	        <form action="${pageContext.request.contextPath}/search" method="get">
	            <div class="relative">
	                <span class="absolute left-4 top-1/2 -translate-y-1/2 text-gray-400">
	                    <svg class="w-5 h-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-5.197-5.197m0 0A7.5 7.5 0 105.196 5.196a7.5 7.5 0 0010.607 10.607z" /></svg>
	                </span>
	                <input type="text" name="query" placeholder="Search for movies..." class="bg-white border border-gray-200 text-gray-800 placeholder-gray-500 rounded-xl py-3 pl-12 pr-4 w-full focus:outline-none focus:ring-2 focus:ring-red-500">
	            </div>
		    </form>
        </section>

		<!-- hero section -->
        <c:if test="${not empty latestMovie}">
		    <section class="mb-8">
		        <div class="relative hero-bg-blurry rounded-2xl overflow-hidden">
		            <div class="absolute inset-0 bg-black/20"></div>
		            <div class="relative z-10 p-6 md:p-10">
		                <div class="flex flex-col md:flex-row items-center md:space-x-8">
		                    <div class="flex-1 text-center md:text-left order-2 md:order-1 mt-6 md:mt-0">
		                        <h1 class="text-4xl md:text-5xl font-bold text-white">${latestMovie.title}</h1>
		                        <p class="text-gray-200 mt-2 text-lg">${latestMovie.certificate} • ${latestMovie.languages} • ${latestMovie.duration} • ${latestMovie.genre}</p>
		                        <div class="mt-6">
		                            <a href="${pageContext.request.contextPath}/movie/${latestMovie.id}" class="inline-block text-center bg-white hover:bg-gray-200 text-gray-800 font-bold py-3 px-10 rounded-lg transition-colors text-lg">Book Now</a>
		                        </div>
		                    </div>
		                    <div class="flex-shrink-0 order-1 md:order-2">
		                        <img src="${latestMovie.posterUrl}" alt="Movie Poster" class="rounded-xl shadow-2xl w-60 md:w-72">
		                    </div>
		                </div>
		            </div>
		        </div>
		    </section>
		</c:if>

		<!-- now showing movies -->
        <section class="mb-8">
            <h2 class="text-xl font-bold mb-4">Now Showing</h2>
            <c:choose>
		        <c:when test="${not empty nowShowingMovies}">
		            <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-6">
		                <c:forEach var="movie" items="${nowShowingMovies}">
		                    <a href="${pageContext.request.contextPath}/movie/${movie.id}">
		                        <div class="bg-white rounded-lg shadow-sm cursor-pointer transition-shadow hover:shadow-xl">
		                            <img src="${movie.posterUrl}" alt="${movie.title}" class="w-full h-auto rounded-t-lg aspect-[2/3] object-cover">
		                            <div class="p-3">
		                                <h3 class="font-bold text-md truncate">${movie.title}</h3>
		                                <p class="text-gray-600 text-sm truncate">${movie.certificate} &bull; ${movie.languages}</p>
		                            </div>
		                        </div>
		                    </a>
		                </c:forEach>
		            </div>
		        </c:when>
		        <c:otherwise>
		            <div class="flex justify-center items-center h-48 bg-gray-100 rounded-lg">
		                <p class="text-gray-500 italic text-lg">No shows available.</p>
		            </div>
		        </c:otherwise>
		    </c:choose>
        </section>

		<!-- upcoming movies -->
        <section class="mb-8">
            <div class="flex justify-between items-center mb-4">
                <h2 class="text-xl font-bold">Upcoming Movies</h2>
            </div>
            <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-5 xl:grid-cols-6 gap-6">
    			<c:forEach var="movie" items="${upcomingMovies}">
        			<a href="${pageContext.request.contextPath}/movie/${movie.id}">
	            		<div class="bg-white rounded-lg shadow-sm cursor-pointer transition-shadow hover:shadow-xl">
	                		<img src="${movie.posterUrl}" alt="${movie.title}" class="w-full h-auto rounded-t-lg aspect-[2/3] object-cover">
	                		<div class="p-3">
	                    		<h3 class="font-bold text-md truncate">${movie.title}</h3>
	                    		<p class="text-gray-600 text-sm truncate">${movie.certificate} &bull; ${movie.languages}</p>
	                		</div>
	            		</div>
        			</a>
    			</c:forEach>
			</div>
        </section>
    </main>
    
    <!-- Footer -->
    <jsp:include page="footer.jsp" />

    <!-- Location Modal -->
    <jsp:include page="location-modal.jsp" />

	<!-- Location Modal script -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const locationButton = document.getElementById('location-button');
            const locationModal = document.getElementById('location-modal');
            const closeModalButton = document.getElementById('close-modal-button');
            const cityButtons = document.querySelectorAll('.city-button');
            const currentCity = document.getElementById('current-city');

            const openModal = () => locationModal.classList.remove('hidden');

            const showModal = ${showCityModal ? 'true' : 'false'};
            if (showModal) {
                openModal();
            }
            const closeModal = () => locationModal.classList.add('hidden');

            locationButton.addEventListener('click', openModal);
            closeModalButton.addEventListener('click', closeModal);
            
            locationModal.addEventListener('click', function(event) {
                if (event.target === locationModal) {
                    closeModal();
                }
            });
        });
    </script>
    
    <script>
    // login success & error message timeout
    const successAlert = document.getElementById('success-alert');
    const errorAlert = document.getElementById('error-alert');
    if (successAlert) {
        setTimeout(() => {
            successAlert.style.opacity = '0';
            setTimeout(() => { successAlert.style.display = 'none'; }, 500);
        }, 3000);
    }
    if (errorAlert) {
        setTimeout(() => {
            errorAlert.style.opacity = '0';
            setTimeout(() => { errorAlert.style.display = 'none'; }, 500);
        }, 3000);
    }
    </script>

</body>
</html>
