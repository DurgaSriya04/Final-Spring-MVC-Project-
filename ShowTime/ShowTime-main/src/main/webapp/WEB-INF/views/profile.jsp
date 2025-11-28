<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - ShowTime</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Figtree:wght@400;500;600;700&family=Righteous&display=swap" rel="stylesheet">
    <style> 
        body { font-family: 'Figtree', sans-serif; background-color: #f8f8f8; } 
        .logo-font { font-family: 'Righteous', cursive; }
    </style>
</head>
<body class="text-gray-900 flex flex-col min-h-screen">

    <!-- Header -->
    <jsp:include page="header.jsp" />

        <main class="container mx-auto px-4 sm:px-6 lg:px-8 py-6 flex-grow">
        	<!-- Success Message Block -->
        	<c:if test="${not empty successMessage}">
		        <div id="success-alert" class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4 transition-all duration-500 ease-in-out" role="alert">
		            <span class="block sm:inline">${successMessage}</span>
		        </div>
		    </c:if>
		    
		    <!-- Back arrow -->
		    <div class="flex items-center space-x-4 mb-6 max-w-2xl mx-auto">
		        <a href="${pageContext.request.contextPath}/" class="text-gray-600 hover:text-red-500">
		            <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
		              <path stroke-linecap="round" stroke-linejoin="round" d="M15 19l-7-7 7-7" />
		            </svg>
		        </a>
		        <div>
		            <h1 class="text-xl font-bold">My Profile</h1>
		        </div>
		    </div>
		
		    <div class="max-w-2xl mx-auto">
		        <div class="bg-white p-6 rounded-2xl shadow-lg flex items-center space-x-4 mb-8">
		            <!-- Display the first letter of the user's name -->
		            <div class="w-12 h-12 rounded-full bg-[#25314C] flex items-center justify-center text-white text-2xl font-bold">
					    <c:out value="${fn:toUpperCase(fn:substring(user.fullName, 0, 1))}" />
					</div>
							            
		            <div>
		                <!-- Display the user's full name and email -->
		                <h2 class="text-2xl font-bold">${user.fullName}</h2>
		                <p class="text-gray-500">${user.email}</p>
		            </div>
		        </div>
				
				<!-- Navigations : EDIT PROFILE, BOOKING HISTORY & LOGOUT -->
		        <div class="bg-white rounded-2xl shadow-lg overflow-hidden">
		            <nav class="divide-y divide-gray-200">
		                <a href="${pageContext.request.contextPath}/profile/edit" class="flex items-center justify-between p-4 hover:bg-gray-50 transition-colors">
		                    <div class="flex items-center space-x-4">
		                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-gray-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" /></svg>
		                        <span class="font-semibold">Edit profile</span>
		                    </div>
		                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" /></svg>
		                </a>
		
		                <a href="${pageContext.request.contextPath}/booking-history" class="flex items-center justify-between p-4 hover:bg-gray-50 transition-colors">
		                    <div class="flex items-center space-x-4">
		                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-gray-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" /></svg>
		                        <span class="font-semibold">Your Bookings</span>
		                    </div>
		                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M9 5l7 7-7 7" /></svg>
		                </a>
		
		                <a href="${pageContext.request.contextPath}/logout" class="flex items-center p-4 hover:bg-red-50 transition-colors group">
		                    <div class="flex items-center space-x-4">
		                        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-red-500" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" /></svg>
		                        <span class="font-semibold text-red-500">Log Out</span>
		                    </div>
		                </a>
		            </nav>
		        </div>
		    </div>
		</main>
    
    <!-- Footer-->
    <jsp:include page="footer.jsp" />

    <!-- Location Modal -->
    <jsp:include page="location-modal.jsp" />

    <script>
    const successAlert = document.getElementById('success-alert');
	    if (successAlert) {
	        setTimeout(() => {
	            successAlert.style.opacity = '0';
	            setTimeout(() => { successAlert.style.display = 'none'; }, 500);
	        }, 3000);
	    }
    </script>
</body>
</html>
