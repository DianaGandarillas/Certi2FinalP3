Feature: Checkout feature


  Background: User should be logged
    Given I am in sauce demo web page
    When I set the user name text box with "standard_user"
    And I set the password text box with "secret_sauce"
    And I click on the login button


  Scenario Outline: User can checkout with an alphanumeric number
    Given The home page should be displayed
    And I add the "Sauce Labs Backpack" to the cart
    And I click on the cart icon
    When I click on the checkout button
    And I fill the checkout information with "<name>" "<lastname>" "<postalcode>"
    And I click on the continue button
    When I click on the finish button
    Then A message that says "Thank you for your order!" should be displayed
    Examples:
      | name  | lastname | postalcode |
      | Diana | Gonzales | A11A11     |



  Scenario Outline: User can checkout with invalid information
    Given The home page should be displayed
    And I click on the cart icon
    When I click on the checkout button
    And I fill the checkout information with "<name>" "<lastname>" "<postalcode>"
    And I click on the continue button
    Then A message that says "Error: First Name is required" or "Error: Last Name is required" or "invalid information:numbers are not accepted in the first and last name."
    Examples:
      | name  | lastname | postalcode |
      |       | Gonzales | 1234       |
      | Pedro |          | 12345      |
      | 231   | 3432     | 4324       |