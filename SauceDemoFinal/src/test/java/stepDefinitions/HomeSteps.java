package stepDefinitions;
import Utilities.DriverManager;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.jupiter.api.Assertions;
import page.HomePage;

public class HomeSteps {
    HomePage homePage = new HomePage(DriverManager.getDriver());

    @And("The home page should be displayed")
    public void verifyHomePageIsDisplayed(){
        Assertions.assertTrue(homePage.sauceDemoTitleIsDisplayed());
    }

    @Then("The product {string} should be displayed")
    public void verifyProductIsDisplayed(String product){
        Assertions.assertTrue(homePage.productIsDisplayed(product));
    }

    @And("I add the {string} to the cart")
    public void addProductToCart(String productName){
        homePage.addProductToCart(productName);

    }

    @And("I remove the {string} product")
    public void removeProductToCart(String productName){
        homePage.removeProductToCart(productName);

    }

    @Then("I verify the cart icon is {string}")
    public void verifyCartIcon(String number){
        homePage.verifyCartIcon(number);

    }

    @When("I click on the cart icon")
    public void clickOnCartIcon(){
        homePage.clickOnCartIcon();
    }
}
