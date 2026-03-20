Feature: Update user using put api

Background:
    * url 'https://gorest.co.in/public/v2/users'
    * def requestPayload =
    """
    {
       
        "status": "inactive",
        "email": "dubashi@gmail.com"
    }
    """
Scenario: Update a user with a given data
Given url 'https://gorest.co.in/public/v2/users/8403564'
And request requestPayload
And header Authorization = 'Bearer ' + tokenID
When method PUT
Then status 200
And match response.id == '#present'
And match response.name == '#present'
And match response.name == 'Sudeva Dubashi'
And match response.email == 'dubashi@gmail.com'
