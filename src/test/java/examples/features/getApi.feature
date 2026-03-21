Feature: Get Api Feature

Scenario: Get User Details
Given url baseUrl + '/public/v2/users'
And path '8401609'
When method GET
Then status 200
* print response
* def jsonResponse = response
* print jsonResponse
* def actName = jsonResponse.name
* print actName
* match actName == 'Veda Bhat'

Scenario: Get User Details -- User not found
Given url baseUrl + '/public/v2/users'
And path '30'
When method GET
Then status 404