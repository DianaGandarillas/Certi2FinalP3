package stepDefinitions;

import Utilities.DriverManager;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import org.junit.Assert;
import page.CheckoutInformationPage;

import java.util.List;

public class CheckoutInformationSteps {
    CheckoutInformationPage checkoutInformationPage = new CheckoutInformationPage(DriverManager.getDriver());

    @And("I fill the checkout information with {string} {string} {string}")
    public void fillCheckoutInformation(String name, String lastname, String postalcode){
        checkoutInformationPage.setFirstNameTextBox(name);
        checkoutInformationPage.setLastNameTextBox(lastname);
        checkoutInformationPage.setZipCodeTextBox(postalcode);
    }

    @And("I click on the continue button")
    public void clickOnContinue(){
        checkoutInformationPage.clickOnContinueButton();
    }

    @Then("A message that says {string} or {string} or {string}")
    public void verifyfailmessage(String message1, String message2, String message3){
        Assert.assertTrue(checkoutInformationPage.verifyfailMessage(message1, message2, message3));
    }

}