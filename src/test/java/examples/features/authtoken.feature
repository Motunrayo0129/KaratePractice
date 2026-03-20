Feature: Get api feature with aut-token

Scenario: auth token 
* print tokenID
Given header Authorization = 'Bearer ' + tokenID
Given url baseUrl + '/public/v2/users'
And path userID
When method GET
Then status 200

