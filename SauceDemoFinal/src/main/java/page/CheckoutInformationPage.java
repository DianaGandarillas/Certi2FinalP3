package page;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.PageFactory;

public class CheckoutInformationPage {

    WebDriver driver;

    @FindBy(id="first-name")
    WebElement firstNameTextBox;

    @FindBy(id="last-name")
    WebElement lastNameTextBox;

    @FindBy(id="postal-code")
    WebElement zipCodeTextBox;

    @FindBy(id="continue")
    WebElement continueButton;

    @FindBy(css = "h3[data-test='error']")
    WebElement failMessage;

    public CheckoutInformationPage(WebDriver driver){
        this.driver = driver;
        PageFactory.initElements(driver, this);
    }

    public void setFirstNameTextBox(String firstName){
        firstNameTextBox.sendKeys(firstName);
    }

    public void setLastNameTextBox(String lastName){
        lastNameTextBox.sendKeys(lastName);
    }

    public void setZipCodeTextBox(String zipCode){
        zipCodeTextBox.sendKeys(zipCode);
    }

    public void clickOnContinueButton(){
        continueButton.click();
    }

    public boolean verifyfailMessage(String m1, String m2, String m3){
        if(failMessage.getText().equalsIgnoreCase(m1) || failMessage.getText().equalsIgnoreCase(m2) || failMessage.getText().equalsIgnoreCase(m3) ){
            return true;
        } else {
            System.out.println("Fail message: " + failMessage.getText());
            return false;
        }
    }
}
