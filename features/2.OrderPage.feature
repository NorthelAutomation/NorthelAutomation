@Reg
Feature: home Page Functionality
  As a user
  I want to validate the home page
  So that I can ensure it functions correctly

  @Reg
  Scenario:TC_02 Successful login with valid credentials
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then validate home page NewRFP should be displayed
    Then validate home page Upload RFP should be displayed
    Then validate home page N Icon should be displayed
    Then validate home page Book Icon should be displayed
    Then validate home page Feedback should be displayed
    Then validate home page Profile should be displayed

  @Reg
  Scenario:TC_03 validate left navigation bar on home page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then validate home page Left Nav Bar should be displayed
    And User scrolls the left navigate bar in home page
    And User cilcks on Book Icon
    Then validate left navigation bar is not displayed on home page

  @Reg1
  Scenario:TC_04 validate left navigation bar on home page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then validate home page Left Nav Bar should be displayed
    And User validate three dots are displayed in left navigation bar in home page
    And User clicks on three dots options in the left navigation bar in home page
    Then validate three dots options Rename and delete are displayed in left navigation bar in home page
    Then validate three dots options Rename and delete are available for all files in the home page

  @Reg  
  Scenario:TC_05 Editing a file name updates the label in the left navigation list.
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then validate home page Left Nav Bar should be displayed
    Then User renames a file in the home page and validates the renamed file name is updated in the left navigation list in home page

  @Reg 
  Scenario:TC_06 Choosing 'Delete' opens a confirmation dialog before removal.
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    And User Valiates Upload RFP buttton is displayed in home page
    Then User uploads a file in home page
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

  @Reg
  Scenario:TC_07 Bottom-left area shows user name and copyright text for Northell Partners
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then validate home page Profile should be displayed
    Then validate home page Bottom-left area should display user name and copyright text for Northell Partners
    And User validates the user name and copyright text for Northell Partners in the bottom-left area
