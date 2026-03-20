Feature: Update user using post api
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

Scenario: Update a user with a given data
#1st call: create a user with post call
Given url  baseUrl + '/public/v2/users'
And request requestPayload
And header Authorization = 'Bearer ' + tokenID
When method POST
Then status 201
And match response.id == '#present'
    
# Fetch the user id from the post call feature

* def userId = response.id
* print userId

#2nd: put call -- to update the user
* def requestPutPayload =
    """
    {
        "gender": "female",
        "status": "inactive"
    }
    """
Given url 'https://gorest.co.in/public/v2/users/' + userId
And request requestPutPayload
And header Authorization = 'Bearer ' + tokenID
When method PUT
Then status 200
And match response.id == '#present'
And match response.id == userId
And match response.name == '#present'
And match response.name == 'Motunrayo'
And match response.email == requestPayload.email
