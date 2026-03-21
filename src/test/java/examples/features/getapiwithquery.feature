Feature:Get Api Query Parameter

Scenario:get all active users
* def query = {status: 'active'}   
Given url baseUrl + '/public/v2/users'
And params query
When method GET
Then status 200
* print response

Scenario:get all active users for female
* def query = {status: 'active', gender: 'female'}   
Given url baseUrl + '/public/v2/users'
And params query
When method GET
Then status 200
* print response

Scenario:get all active users and get the account
* def query = {status: 'active'}   
Given url baseUrl + '/public/v2/users'
And params query
When method GET
Then status 200
* def jsonResponse = response
* print response
* def userCount = response.length
* print userCount
# * match userCount == 10


