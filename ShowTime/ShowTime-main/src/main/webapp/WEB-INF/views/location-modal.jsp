<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<div id="location-modal" class="fixed inset-0 bg-gray-900 bg-opacity-75 flex items-center justify-center p-4 z-50 hidden">
    <div class="bg-white rounded-2xl shadow-xl w-full max-w-2xl transform transition-all">
        <div class="p-6">
            <div class="flex justify-between items-center mb-6">
                <h3 class="text-xl font-bold">Select a City</h3>
                <button id="close-modal-button" class="text-gray-400 hover:text-gray-600">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
                </button>
            </div>
	               
            <div class="grid grid-cols-3 sm:grid-cols-5 gap-4">
                    <form action="${pageContext.request.contextPath}/select-city" method="post">
	   					<input type="hidden" name="city" value="Mumbai">
		   					<button type="submit" class="city-button flex flex-col items-center p-3 bg-violet-50 rounded-lg border-2 border-transparent hover:border-violet-500 transition-colors w-full">
		       					<img src="https://b.zmtcdn.com/data/edition_assets/17436021106764.png" alt="Mumbai" class="h-20 w-20 object-contain">
		   					</button>
					</form>
					<form action="${pageContext.request.contextPath}/select-city" method="post">
					    <input type="hidden" name="city" value="Delhi">
						    <button type="submit" class="city-button flex flex-col items-center p-3 bg-violet-50 rounded-lg border-2 border-transparent hover:border-violet-500 transition-colors w-full">
						        <img src="https://b.zmtcdn.com/data/edition_assets/174358689776715.png" alt="Delhi" class="h-20 w-20 object-contain">
						    </button>
					</form>
					<form action="${pageContext.request.contextPath}/select-city" method="post">
					    <input type="hidden" name="city" value="Kolkata">
						    <button class="city-button flex flex-col items-center p-3 bg-violet-50 rounded-lg border-2 border-transparent hover:border-violet-500 transition-colors" data-city="Kolkata">
		                       	<img src="https://b.zmtcdn.com/data/edition_assets/174360421506910.png" alt="Kolkata" class="h-20 w-20 object-contain">
		                   	</button>
					</form>
					<form action="${pageContext.request.contextPath}/select-city" method="post">
					    <input type="hidden" name="city" value="Ahmedabad">
						    <button class="city-button flex flex-col items-center p-3 bg-violet-50 rounded-lg border-2 border-transparent hover:border-violet-500 transition-colors" data-city="Ahmedabad">
		                       	<img src="https://b.zmtcdn.com/data/edition_assets/174358689776514.png" alt="Ahmedabad" class="h-20 w-20 object-contain">
		                   	</button>
					</form>
					<form action="${pageContext.request.contextPath}/select-city" method="post">
					    <input type="hidden" name="city" value="Chennai">
						    <button class="city-button flex flex-col items-center p-3 bg-violet-50 rounded-lg border-2 border-transparent hover:border-violet-500 transition-colors" data-city="Chennai">
		                       	<img src="https://b.zmtcdn.com/data/edition_assets/17436033389708.png" alt="Chennai" class="h-20 w-20 object-contain">
		                   	</button>
					</form>
            </div>
	     </div>
	</div>
</div>