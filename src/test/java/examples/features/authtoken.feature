Feature: Get api feature with auth-token

Scenario: get user details
* print tokenID
Given header Authorization = 'Bearer ' + tokenID
Given url baseUrl + '/public/v2/users'
And path '8401609'
When method GET
Then status 200

