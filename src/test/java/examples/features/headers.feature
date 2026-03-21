Feature: Get Api headers feature

Scenario: Pass the user request with headers
Given header Content-Type = 'text/xml;charset=ISO-8859-1'
And header Accept-Encoding = 'gzip,deflate'
And header Connection = 'Keep-Alive'
And header Expect = '100-continue'
And header User-Agent = 'Mozilla/4.0(compatible;IE;GACV7.1.5192.22378)'
And header Authorization = 'Bearer 5e6cffea5cce482f657f23430c523b5c6a5fbc7d8c38a87cee2c9d7879fcf580'
    
When url baseUrl + '/public/v2/users'
And path '8401616'
When method GET
Then status 200
* print response

Scenario: Pass the user request with headers_part2
* def request_headers = { 'Content-Type': 'text/xml;charset=ISO-8859-1', 'Accept-Encoding': 'gzip,deflate', 'Connection': 'Keep-Alive', 'Expect': '100-continue', 'User-Agent': 'Mozilla/4.0(compatible;IE;GACV7.1.5192.22378)', 'Authorization': 'Bearer 5e6cffea5cce482f657f23430c523b5c6a5fbc7d8c38a87cee2c9d7879fcf580' }
When url baseUrl + '/public/v2/users'
And path '8401616'
When method GET
Then status 200
* print response

Scenario: Pass the user request with headers_part3
* configure headers = { 'Content-Type': 'text/xml;charset=ISO-8859-1', 'Accept-Encoding': 'gzip,deflate', 'Connection': 'Keep-Alive', 'Expect': '100-continue', 'User-Agent': 'Mozilla/4.0(compatible;IE;GACV7.1.5192.22378)', 'Authorization': 'Bearer 5e6cffea5cce482f657f23430c523b5c6a5fbc7d8c38a87cee2c9d7879fcf580' }
When url baseUrl + '/public/v2/users'
And path '8401616'
When method GET
Then status 200
* print response



