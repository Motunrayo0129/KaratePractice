Feature: Delete user using post api

  Background:
    * url 'https://gorest.co.in/public/v2/users'

    * def random_string =
    """
    function(s){
        var text = "";
        var pattern = "ABCDEFGHIJKLMNOPQRSTUWXYZabcdefghijklmnopqrstuvwxyz";
        for(var i = 0; i < s; i++)
        text += pattern.charAt(Math.floor(Math.random() * pattern.length()));
        return text;
    }
    """

    * def randomString = random_string(10)
    * print randomString

    * def requestPayload =
    """
    {
        "name": "Busayo",
        "gender": "female",
        "status": "inactive"
    }
    """
    * set requestPayload.email = randomString + "@gmail.com"
    * print requestPayload

  Scenario: Delete a user with a given user id
    #1. create a user using post call
    Given url  baseUrl + '/public/v2/users'
    And request requestPayload
    And header Authorization = 'Bearer ' + tokenID
    When method POST
    Then status 201
    And match response.id == '#present'
    
    #Fetch the userId from the response

    * def userId = response.id
    * print userId

    #2 Delete the same user
    Given url 'https://gorest.co.in/public/v2/users/' + userId
    And header Authorization = 'Bearer ' + tokenID
    When method DELETE
    Then status 204
    
    # get the same with userId
    Given url baseUrl + '/public/v2/users/' + userId
    When method GET
    Then status 404
    And match response.message == 'Resource not found'