Feature: Uploading a file in the home page
  As a user

  @Reg @smoke
  Scenario: TC_12 Verify file upload functionality in home page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    # And User validate upload progress bar is displayed in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User Validate the MappingCompleted contains Text "Mapping Complete" in mapping page
    Then User Validate the MappingCompletedText contains Text "This will finalise your current mapping configuration. Do you want to proceed with completing the mapping?" in mapping page
    Then User Validate the ContinueMappingBtn is displayed in mapping page
    Then User clicks on CloseBtn in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file     |
      | 95Record |

  @Reg
  Scenario: TC_13 Search functionality of Add in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User clicks on Add Button in mapping page
    And User Enters value input SearchInputBox "<inputValue>" in mapping page
    Then User Validate the "<inputValue>" is displayed in mapping page
    And User Enters value input SearchInputBox "<inputValueDifferentCase>" in mapping page
    Then User Validate the "<inputValue>" is displayed in mapping page
    And User Enters value input SearchInputBox "<PartialInputValue>" in mapping page
    Then User Validate the "<inputValue>" is displayed in mapping page
    And User Enters value input SearchInputBox "<UnmatchedInputValue>" in mapping page
    Then User Validate the "<UnmatchedInputValue>" is not displayed in mapping page
    # And User clicks on NewRFP Button in home page to navigate back to home page
    # Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file                         | inputValue      | inputValueDifferentCase | PartialInputValue | UnmatchedInputValue |
      | Supplier quotes target _Test | Unit of measure | UNIT OF MEASURE         | Unit of           | Unmatched           |

  @Reg
  Scenario: TC_14 Search functionality in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User Enters value input SearchInputField "<inputValue>" in mapping page
    Then User Validate the "<inputValue>" in Mapped value is displayed in mapping page
    And User Enters value input SearchInputField "<inputValueDifferentCase>" in mapping page
    Then User Validate the "<inputValue>" in Mapped value is displayed in mapping page
    And User Enters value input SearchInputField "<PartialInputValue>" in mapping page
    Then User Validate the "<inputValue>" in Mapped value is displayed in mapping page
    And User Enters value input SearchInputField "<UnmatchedInputValue>" in mapping page
    Then User Validate the SearchInputField "<UnmatchedInputValue>" is not displayed in mapping page
    # Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file                         | inputValue      | inputValueDifferentCase | PartialInputValue | UnmatchedInputValue |
      | Supplier quotes target _Test | Unit of measure | UNIT OF MEASURE         | Unit of           | Unmatched           |

  @Reg 
  Scenario: TC_15 Verify Your File Is Being Processed and Data Extraction In Progress text in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    # And User validate upload progress bar is displayed in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User Validate the MappingCompleted contains Text "Mapping Complete" in mapping page
    Then User Validate the MappingCompletedText contains Text "This will finalise your current mapping configuration. Do you want to proceed with completing the mapping?" in mapping page
    Then User Validate the ContinueMappingBtn is displayed in mapping page
    And User clicks on ContinueMappingBtn in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on CloseBtn in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file     |
      | 95Record |

  @Reg 
  Scenario: TC_16 Verify the ReUpload functionality of the Vertical three dot in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    And validate the VerticalThreeDot is displayed in mapping page
    And User clicks on VerticalThreeDot in mapping page
    Then User Validate the DropdownMenu is displayed in mapping page
    # And User presses the Esc button in mapping page
    # Then User Validate the DropdownMenu is not displayed in mapping page
    # And User clicks on VerticalThreeDot in mapping page
    Then User Validate the ReUpload is displayed in mapping page
    And User clicks on ReUpload in mapping page
    Then validate home page Re_Upload File should be displayed
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file     |
      | 95Record |

  @Reg
  Scenario: TC_17 Verify Rename functionality of the Vertical three dot in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    And validate the VerticalThreeDot is displayed in mapping page
    And User clicks on VerticalThreeDot in mapping page
    Then User Validate the DropdownMenu is displayed in mapping page
    And User clicks on VerticalThreeDot in mapping page
    Then User Validate the Rename is displayed in mapping page
    And User clicks on Rename in mapping page
    And User enters the new file name "<Renamed>" in Rename input field in mapping page
    Then User Validate the "<Renamed>" is renamed successfully in mapping page
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file     | Renamed     |
      | 95Record | RenamedFile |

  @Reg  
  Scenario: TC_18 Verify functionality of the Vertical three dot in mapping page
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    And validate the VerticalThreeDot is displayed in mapping page
    And User clicks on VerticalThreeDot in mapping page
    Then User Validate the DropdownMenu is displayed in mapping page
    And User clicks on VerticalThreeDot in mapping page
    Then User Validate the Rename is displayed in mapping page
    And User clicks on Delete in mapping page
    Then User Validate the Delete Project is displayed in mapping page
    And User Validate Are you sure you want to delete this project? This action cannot be undone. is displayed in mapping page
    And User Validate the CancelBtn is displayed in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate "<Renamed>" is not displayed in mapping page

    Examples:
      | file     | Renamed     |
      | 95Record | RenamedFile2 |

  @Reg
  Scenario: TC_19 Verify Browser Navigation functionality
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    Then User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User Validate the MappingCompleted contains Text "Mapping Complete" in mapping page
    Then User Validate the MappingCompletedText contains Text "This will finalise your current mapping configuration. Do you want to proceed with completing the mapping?" in mapping page
    Then User Validate the ContinueMappingBtn is displayed in mapping page
    And User clicks on ContinueMappingBtn in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on CloseBtn in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User Validate the MappingCompleted contains Text "Complete"
    And User navigates back using browser back button
    Then User Validate CompleteMapping button is displayed in mapping page
    And User navigates forward using browser forward button
    Then User Validate the MappingCompleted contains Text "Complete"
    And User refreshes the browser
    Then User Validate the MappingCompleted contains Text "Complete"
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

    Examples:
      | file     |
      | complete |

  @Reg 
  Scenario: TC_20 complete file uploading functionality
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    # And User clicks on NewRFP in home page
    And User clicks on upload RFP "<file>" in home page
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    And User update the missing value in the table from Excel "<file>" to "<file2>"

    Examples:
      | file     | file2    |
      | Missings| completes |



  @Reg
  Scenario: TC_21 Verify new data source option present in upload page and click on Cancel button
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then User clicks on New Data Source in home page
    Then validate Upload new data source should be displayed
    Then User should see radio options "Supplier quote,Rate card,Other"
    When User clicks on Cancel button
    Then Upload popup should be closed
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

  @Reg
   Scenario Outline: TC_22 Upload new data source option for Supplier quote 
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then User clicks on New Data Source in home page
    Then validate Upload new data source should be displayed
    Then User should see radio options "Supplier quote,Rate card,Other"
    When User selects "<option>" radio option
    Then Verify "<option>" radio option should be selected
    When User uploads file "<file>" from new data source
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page

     Examples:
      | file                  | option         |
      | Supplier quotes target| Supplier quote |

@Reg
   Scenario Outline: TC_23 Upload new data source option for Rate card 
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then User clicks on New Data Source in home page
    Then validate Upload new data source should be displayed
    Then User should see radio options "Supplier quote,Rate card,Other"
    When User selects "<option>" radio option
    Then Verify "<option>" radio option should be selected
    When User uploads file "<file>" from new data source
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User Validate the MappingCompleted contains Text "Complete"
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page
    

     Examples:
      | file                                | option         |
      | CardAndPoster_Optimised_RFP_complete| Rate card      |

@Reg
Scenario Outline: TC_24 Upload new data source option for Supplier quote and Submit Quotes
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then User clicks on New Data Source in home page
    Then validate Upload new data source should be displayed
    Then User should see radio options "Supplier quote,Rate card,Other"
    When User selects "<option>" radio option
    Then Verify "<option>" radio option should be selected
    When User uploads file "<file>" from new data source
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User Validate the MappingCompleted contains Text "Complete"
    When User clicks "<submit>" button
   # Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page
    

     Examples:
      | file                                | option         | submit            |
      | CardAndPoster_Optimised_RFP_complete| Supplier quote | Submit Quotes     |

@Reg
Scenario Outline: TC_25 Upload new data source option for Rate card and Submit Rate Cards
    Given User navigates to login page
    When User enters username "testaccount.gamma@northell.com"
    And User enters password "TreeMaroonCharacter7531"
    And User clicks login button
    Then User validate current URL is "https://responseos-portal-test.azurewebsites.net/"
    Then validate home page ResponseOs should be displayed
    Then User clicks on New Data Source in home page
    Then validate Upload new data source should be displayed
    Then User should see radio options "Supplier quote,Rate card,Other"
    When User selects "<option>" radio option
    Then Verify "<option>" radio option should be selected
    When User uploads file "<file>" from new data source
    Then User validates the "<file>" is uploaded successfully in home page
    Then User Validate "<file>" is displayed in mapping page
    And User validate Umapped value is displayed in mapping page
    Then User Validate the Mapped value is displayed in mapping page
    Then User Validate the UnmappedTagBlueBackground is displayed in mapping page
    Then User Validate the MappedTagBackground is displayed in mapping page
    Then User Validate the UnmappedAccordian is displayed in mapping page
    Then User Validate the MappedAccordian is displayed in mapping page
    Then User Validate SearchBox is displayed in mapping page
    Then User Validate SearchIcon is displayed in mapping page
    Then User Validate CompleteMapping button is displayed in mapping page
    Then User clicks on CompleteMapping button in mapping page
    Then User clicks on Confirm button in mapping page
    Then User Validate the Your File Is Being Processed is displayed in mapping page
    Then User Validate the Data Extraction In Progress is displayed in mapping page
    Then User Validate the MappingCompleted contains Text "Complete"
    When User clicks "<submit>" button
    Then User deletes the uploaded file in the home page and validates the confirmation dialog is displayed before removing the file from the left navigation list in home page
    

     Examples:
      | file                                | option         | submit            |
      | CardAndPoster_Optimised_RFP_complete| Rate card      | Submit Rate Cards |