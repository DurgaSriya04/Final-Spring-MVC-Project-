<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${movie.title} - Movie Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&family=Righteous&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Figtree', sans-serif; background-color: #f8f8f8; }
        .hero-bg { 
            background-image: radial-gradient(circle, #f87171, #ef4444, #dc2626); 
            background-size: cover; 
            background-position: center; 
        }
        .custom-scrollbar::-webkit-scrollbar { display: none; }
        .custom-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
        .logo-font { font-family: 'Righteous', cursive; }
    </style>
</head>
<body class="text-gray-900 flex flex-col min-h-screen">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <main class="flex-grow">
        <section class="hero-bg"> 
            <div class="bg-black/20">
                <div class="container mx-auto px-4 sm:px-6 lg:px-8 py-4">
                	<div class="mb-4"> 
                		<!-- back arrow -->
			            <a href="${pageContext.request.contextPath}/" class="text-white hover:text-gray-200 inline-flex items-center">
			                <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
			                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
			                </svg>
			                <span class="ml-2 font-semibold">Home</span>
			            </a>
			        </div>
			        
			        <!-- Movie Details -->
                    <div class="flex flex-col md:flex-row items-center md:space-x-8">
                        <div class="flex-shrink-0 w-60 md:w-72"><img src="${movie.posterUrl}" alt="${movie.title} Poster" class="rounded-xl shadow-2xl"></div>
                        <div class="flex-1 text-center md:text-left mt-6 md:mt-0 text-white">
                            <h1 class="text-4xl md:text-5xl font-bold text-white">${movie.title}</h1>
                            <div class="flex items-center justify-center md:justify-start space-x-4 mt-4 text-gray-200">
                            	<span>${movie.certificate}</span>
                            	<span> &bull; </span>
                            	<span>${movie.languages}</span>
                            	<span>&bull;</span>
                            	<span>${movie.genre}</span>
                            </div>
                            <p class="mt-2 text-gray-200">
                        		Release Date : <fmt:formatDate value="${movie.releaseDate}" pattern="dd MMM, yyyy" />
                    		</p>
                            
                            <div class="mt-6 flex flex-col md:flex-row items-center justify-center md:justify-start space-y-4 md:space-y-0 md:space-x-4">
                        		<%-- DYNAMIC "BOOK TICKETS" LINK --%>
                        		<button id="book-tickets-button" class="w-full md:w-auto inline-block text-center bg-white hover:bg-gray-200 text-gray-800 font-bold py-3 px-10 rounded-lg transition-colors text-lg">Book Tickets</button>
                        		
                        		<%-- DYNAMIC "WATCH TRAILER" BUTTON (only shows if a trailer link exists) --%>
                       			<c:if test="${not empty movie.trailerUrl}">
                            		<a href="${movie.trailerUrl}" target="_blank" class="w-full md:w-auto inline-flex items-center justify-center bg-transparent hover:bg-white/20 text-white font-bold py-3 px-10 rounded-lg transition-colors text-lg border-2 border-white">
                                	<svg class="w-6 h-6 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                                		Watch Trailer
                            		</a>
                        		</c:if>
                    		</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

		<!-- About Movie & Cast list section -->
        <section class="container mx-auto px-4 sm:px-6 lg:px-8 py-10">
            <div class="mb-10">
    			<h2 class="text-2xl font-bold mb-4">About the movie</h2>
    			<p class="text-gray-600 leading-relaxed">${movie.description}</p>
			</div>
			<div class="mb-10">
			    <h2 class="text-2xl font-bold mb-4">Cast</h2>
			    <div id="cast-list" class="flex flex-wrap gap-4">
			        <p class="text-gray-500">Loading cast...</p>
			    </div>
			</div>
        </section>
        
    </main>
    
    <!-- Footer -->
    <jsp:include page="footer.jsp" />
    
    <!-- Available Language Modal -->
    <div id="language-modal" class="fixed inset-0 bg-gray-900 bg-opacity-75 flex items-center justify-center p-4 z-50 hidden">
	    <div class="bg-white rounded-2xl shadow-xl w-full max-w-sm transform transition-all">
	        <div class="p-6">
	            <div class="flex justify-between items-center mb-6">
	                <h3 class="text-xl font-bold">Select Language</h3>
	                <button id="close-lang-modal-button" class="text-gray-400 hover:text-gray-600">
	                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
	                </button>
	            </div>
	
	            <c:choose>
	                <c:when test="${not empty availableLanguages}">
	                    <div class="space-y-3">
	                        <c:forEach var="lang" items="${availableLanguages}">
	                            <a href="${pageContext.request.contextPath}/showtimes?movieId=${movie.id}&language=${lang}" class="block w-full text-center bg-gray-100 hover:bg-red-500 hover:text-white font-semibold p-3 rounded-lg transition-colors border-2 border-red-500">
	                                ${lang}
	                            </a>
	                        </c:forEach>
	                    </div>
	                </c:when>
	                <c:otherwise>
	                    <p class="text-center text-gray-600">No shows currently available for this movie in your selected city.</p>
	                </c:otherwise>
	            </c:choose>
	        </div>
	    </div>
	</div>

    <!-- Available Language Model script-->
    <script>
    document.addEventListener('DOMContentLoaded', function () {
        // --- Logic for the new Language Modal ---
        const bookTicketsButton = document.getElementById('book-tickets-button');
        const languageModal = document.getElementById('language-modal');
        const closeLangModalButton = document.getElementById('close-lang-modal-button');

        if(bookTicketsButton) {
            bookTicketsButton.addEventListener('click', () => languageModal.classList.remove('hidden'));
        }
        if(closeLangModalButton) {
            closeLangModalButton.addEventListener('click', () => languageModal.classList.add('hidden'));
        }
    });
	</script>
	
	<!-- Cast list API call script -->
	<script>
	    document.addEventListener('DOMContentLoaded', function () {
	        // Get the movie ID from the model (passed by the server-side JSP)
	        const movieId = ${movie.id};
	        const castListDiv = document.getElementById('cast-list');
	
	        // Use the Fetch API to call our new REST endpoint
	        fetch('${pageContext.request.contextPath}/api/movies/' + movieId + '/cast')
	            .then(response => response.json()) // Parse the JSON response
	            .then(cast => {
	                // Clear the "Loading..." message
	                castListDiv.innerHTML = '';
	
	                if (cast.length > 0) {
	                    // Loop through the array of cast names
	                    cast.forEach(name => {
	                        // Create a new element for each cast member
	                        const castMemberSpan = document.createElement('span');
	                        castMemberSpan.className = 'bg-gray-200 text-gray-800 text-sm font-semibold px-3 py-1 rounded-full';
	                        castMemberSpan.textContent = name;
	
	                        // Add it to the page
	                        castListDiv.appendChild(castMemberSpan);
	                    });
	                } else {
	                    castListDiv.innerHTML = '<p class="text-gray-500">Cast information not available.</p>';
	                }
	            })
	            .catch(error => {
	                console.error('Error fetching cast:', error);
	                castListDiv.innerHTML = '<p class="text-gray-500">Could not load cast information.</p>';
	            });
	    });
	</script>

</body>
</html>
