<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - ShowTime</title>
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

    <!-- Main Content -->
    <main class="container mx-auto px-4 sm:px-6 lg:px-8 py-12 flex-grow flex items-center justify-center">
	    <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-md">
	        <h2 class="text-3xl font-bold text-center mb-6">Create an Account</h2>
	
	        <!-- success or error messages -->
	        <c:if test="${not empty errorMessage}">
	            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 mb-4 rounded" role="alert">
	                ${errorMessage}
	            </div>
	        </c:if>
	        <c:if test="${not empty successMessage}">
	            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 mb-4 rounded" role="alert">
	                ${successMessage}
	            </div>
	        </c:if>
			
			<!-- register form -->
	        <form:form class="space-y-6" modelAttribute="user" action="register" method="post">
	            <div>
	                <label for="fullName" class="block text-sm font-medium text-gray-700">Full Name</label>
	                <form:input type="text" path="fullName" id="fullName" required="required" class="mt-1 block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-red-500 focus:border-red-500"/>
	                <form:errors path="fullName" cssClass="text-red-500 text-sm mt-1"/>
	            </div>
	            <div>
	                <label for="email" class="block text-sm font-medium text-gray-700">Email Address</label>
	                <form:input type="email" path="email" id="email" required="required" class="mt-1 block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-red-500 focus:border-red-500"/>
	                <form:errors path="email" cssClass="text-red-500 text-sm mt-1"/>
	            </div>

	            <!-- Password with Eye Toggle -->
	            <div>
	                <label for="password" class="block text-sm font-medium text-gray-700">Password</label>
	                <div class="relative mt-1">
	                    <form:password path="password" id="password" required="required"
	                        class="block w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-red-500 focus:border-red-500"/>
	                    <button type="button" onclick="togglePassword()" 
	                        class="absolute inset-y-0 right-0 pr-3 flex items-center text-gray-500 hover:text-gray-700 focus:outline-none" 
	                        tabindex="-1">
	                        <!-- Eye Icon (visible) -->
	                        <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.8" stroke="currentColor" class="w-6 h-6">
	                            <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
	                            <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
	                        </svg>
	                    </button>
	                </div>
	                <form:errors path="password" cssClass="text-red-500 text-sm mt-1"/>
	            </div>

	            <div>
	                <button type="submit" class="w-full bg-red-500 hover:bg-red-600 text-white font-bold py-3 px-6 rounded-lg transition-colors">
	                    Register
	                </button>
	            </div>
	            <div class="text-center text-sm text-gray-600">
	                <p>Already have an account? <a href="login" class="font-semibold text-red-500 hover:underline">Login here</a></p>
	            </div>
	        </form:form>
	    </div>
	</main>
    
    <!-- Footer -->
    <jsp:include page="footer.jsp" />

    <!-- JS for Eye Toggle -->
    <script>
        function togglePassword() {
            const passwordInput = document.getElementById("password");
            const eyeIcon = document.getElementById("eyeIcon");

            if (passwordInput.type === "password") {
                passwordInput.type = "text";
                eyeIcon.outerHTML = `
                    <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none"
                        viewBox="0 0 24 24" stroke-width="1.8" stroke="currentColor"
                        class="w-6 h-6">
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M3.98 8.223A10.477 10.477 0 0112 6c4.478 0 8.268 2.943 9.542 7a10.478 10.478 0 01-4.292 5.223M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M3 3l18 18" />
                    </svg>`;
            } else {
                passwordInput.type = "password";
                eyeIcon.outerHTML = `
                    <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none"
                        viewBox="0 0 24 24" stroke-width="1.8" stroke="currentColor"
                        class="w-6 h-6">
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                    </svg>`;
            }
        }
    </script>

</body>
</html>
