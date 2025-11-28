<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Showtime - War 2</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&family=Righteous&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Figtree', sans-serif; background-color: #f8f8f8; }
        .custom-scrollbar::-webkit-scrollbar { display: none; }
        .custom-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }
        .date-chip { transition: all 0.2s ease-in-out; }
        .date-chip.active { background-color: #ef4444; color: white; border-color: #ef4444; }
        .time-chip { transition: all 0.2s ease-in-out;  white-space: nowrap; }
        .time-chip:hover { border-color: #16a34a; color: #16a34a; }
        .logo-font { font-family: 'Righteous', cursive; }
    </style>
</head>
<body class="text-gray-900 flex flex-col min-h-screen">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <main class="container mx-auto px-4 sm:px-6 lg:px-8 py-6 flex-grow">
        <div class="flex items-center space-x-4 mb-6">
        	<!-- Back arrow -->
            <a href="${pageContext.request.contextPath}/movie/${movie.id}" class="text-gray-600 hover:text-red-500">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
                </svg>
            </a>
            <!-- Movie details -->
            <div>
                <h1 class="text-xl font-bold">${movie.title}</h1>
                <p class="text-sm text-gray-500">${movie.certificate} • ${selectedLanguage} • ${movie.duration}</p>
            </div>
        </div>
	
		<!-- Date chips from today to next 7 days -->
        <div class="mb-8">
            <div class="flex space-x-3 overflow-x-auto pb-2">
                 <c:forEach var="dateChip" items="${dateList}">
                    <c:set var="isActive" value="${dateChip.dateValue.equals(selectedDate) ? 'active' : ''}" />
                    <a href="?movieId=${movie.id}&date=${dateChip.dateValue}&language=${selectedLanguage}" class="date-chip ${isActive} flex-shrink-0 text-center border-2 border-gray-300 rounded-lg px-4 py-2">
                        <p class="font-bold text-sm">${dateChip.dayOfWeek}</p>
                        <p class="text-xs">${dateChip.dayAndMonth}</p>
                    </a>
                </c:forEach>
            </div>
        </div>
        
        <!-- language filter -->
		<c:if test="${availableLanguages.size() > 1}">
		    <div class="mb-8">
		        <div class="flex items-center space-x-3 overflow-x-auto pb-2">
		            <c:forEach var="lang" items="${availableLanguages}">
		                <c:set var="isLangActive" value="${lang.equals(selectedLanguage) ? 'active' : ''}" />
		                <a href="?movieId=${movie.id}&date=${selectedDate}&language=${lang}" class="date-chip ${isLangActive} flex-shrink-0 text-center border-2 border-gray-300 rounded-lg px-4 py-2">
		                    ${lang}
		                </a>
		            </c:forEach>
		        </div>
		    </div>
		</c:if>

        <div class="space-y-6">
            <c:choose>
                <c:when test="${not empty showtimes}">
                    <c:set var="currentTheaterId" value="0" />
                    
                    <c:forEach var="viewModel" items="${showtimes}">
                        <c:if test="${viewModel.showtime.theater.id != currentTheaterId}">
                            <c:if test="${currentTheaterId != 0}">
                                </div> </div>
                            </c:if>
                            
                            <div class="bg-white p-4 rounded-xl shadow">
                                <h3 class="font-bold text-lg">${viewModel.showtime.theater.name}, ${viewModel.showtime.theater.location}</h3>
                                <div class="mt-4 grid grid-cols-3 sm:grid-cols-4 md:grid-cols-5 gap-3">
                            <c:set var="currentTheaterId" value="${viewModel.showtime.theater.id}" />
                        </c:if>
                        
                        <a href="${pageContext.request.contextPath}/seat-selection/${viewModel.showtime.id}" class="time-chip text-center border-2 border-gray-300 text-green-600 font-semibold py-2 px-2 rounded-lg">
                           ${viewModel.formattedStartTime}
                        </a>
                    </c:forEach>
                    
                    <c:if test="${currentTheaterId != 0}">
                        </div> </div>
                    </c:if>
                    
                </c:when>

                <c:otherwise>
                    <div class="text-center py-10">
                        <p class="text-gray-600">Sorry, no showtimes available for this movie on the selected date.</p>
                    </div>
                </c:otherwise>

            </c:choose>
        </div>
    </main>
    
    <!-- FOOTER -->
    <jsp:include page="footer.jsp" />
</body>
</html>
