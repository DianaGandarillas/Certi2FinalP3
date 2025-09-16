Feature: HomePage feature


  Background: User should be logged
    Given I am in sauce demo web page
    When I set the user name text box with "standard_user"
    And I set the password text box with "secret_sauce"
    And I click on the login button


  Scenario: Verify remove cart
    Given The home page should be displayed
    And I add the "Sauce Labs Backpack" to the cart
    And I add the "Sauce Labs Bike Light" to the cart
    Then I verify the cart icon is "2"
    And I remove the "Sauce Labs Backpack" product
    Then I verify the cart icon is "1"