Feature: Employees endpoint

  Background: Employees endpoints should allow to get, put, post and delete



  Scenario: /bookingid should return all the bookingid
    Given I perform a GET call to the employees endpoint
    Then I verify that the status code is 200



  Scenario: /booking/{id} should return an specific booking
    Given I perform a GET call to the employees endpoint with id "3"
    Then I verify that the status code is 200
    And I verify that the following fields are present in the root
      | firstname | lastname | totalprice | depositpaid | bookingdates | additionalneeds |
    And I verify that the following fields are present inside "bookingdates"
      | checkin | checkout |


  Scenario: /booking/{id} should no return an specific booking with an id that does not exist
    Given I perform a GET call to the employees endpoint with id "99999"
    Then I verify that the status code is 404
    And verify that it displays the message "Not Found"


  Scenario Outline: /create should create a new booking
    Given I perform a POST call to the create endpoint with the following data
      | <firstname> | <lasttname> | <totalprice> | <depositpaid> | <checkin> | <checkout> | <additionalneeds> |
    Then I verify that the status code is 200
    And I verify that the field "booking.firstname" contains "<firstname>"
    And I verify that the field "booking.lastname" contains "<lasttname>"
    And I verify that the field "booking.totalprice" contains "<totalprice>"
    And I verify that the field "booking.depositpaid" contains "<depositpaid>"
    And I verify that the field "booking.bookingdates.checkin" contains "<checkin>"
    And I verify that the field "booking.bookingdates.checkout" contains "<checkout>"
    And I verify that the field "additionalneeds" contains "<additionalneeds>"
    Examples:
      | firstname | lasttname   | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | diana     | gandarillas | 346        | true        | 2018-01-01 | 2018-01-01 | breakfast       |



  Scenario Outline: /create should not create a new booking
    Given I perform a POST call to the create endpoint with the following data
      | <firstname> | <lasttname> | <totalprice> | <depositpaid> | <checkin> | <checkout> | <additionalneeds> |
    Then I verify that the status code is 400
    Examples:
      | firstname | lasttname   | totalprice | depositpaid | checkin    | checkout   | additionalneeds |
      | 123       | gandarillas | 346        | true        | 2018-01-01 | 2018-01-01 | breakfast       |
      | juan      | gandarillas | 346        | 23          | 2018-01-01 | 2018-01-01 | breakfast       |
      | cami      | gandarillas | prueba     | true        | 2018-01-01 | 2018-01-01 | breakfast       |

