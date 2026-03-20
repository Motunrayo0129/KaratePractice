Feature: Create user using post api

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
        "name": "Motunrayo",
        "gender": "female",
        "status": "active"
    }
    """
    * set requestPayload.email = randomString + "@gmail.com"
    * print requestPayload

  Scenario: Create a user with a given data
    Given url  baseUrl + '/public/v2/users'
    And request requestPayload
    And header Authorization = 'Bearer ' + tokenID
    When method POST
    Then status 201
    And match response.id == '#present'
    And match response.name == '#present'
    And match response.name == 'Motunrayo'
    And match response.email == requestPayload.email
