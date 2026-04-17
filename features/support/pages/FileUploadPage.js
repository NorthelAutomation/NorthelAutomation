const BasePage = require('./BasePage');
const LoginPage = require('./LoginPage');
const HomePage = require('./HomePage');
const OrderPage = require('./OrderPage');
const FeedbackPage = require('./Feedback');
const { getCellValueByIndex } = require('../../../utils/excelUtil');
const path = require('path');

/**
 * LoginPage - Page object for login functionality
 * Example page object implementation
 */
class FileUploadPage extends FeedbackPage {


    // Selectors
    get UploadingText() {
        return "//*[contains(text(),'Uploading')]";
    }

    get InfoBlock() {
        return "//*[@class='info-block ']";
    }
    get VerticalThreeDot() {
        return "//div[@id='mapping-menu']";
    }
    get VerticalThreeDotDropdown() {
        return "//div[@class='mud-list mud-menu-list']";
    }
    get ReUpload() {
        return "//p[normalize-space(text())='Re-Upload']";
    }
    get Rename() {
        return "//li[normalize-space(text())='Rename']";
    }
    get Delete() {
        return "//li[normalize-space(text())='Delete']";
    }
    get DeleteProject() {
        return "//h6[normalize-space(text())='Delete project']";
    }
    get AreYouSureYouWantToDelete() {
        return "//p[normalize-space(text())='Are you sure you want to delete this project? This action cannot be undone.']";
    }

    get ConfirmBtn() {
        return "//button[normalize-space(text())='Confirm']";
    }
    get fileNameEditInputbox() {
        return "//div[@class='file-name-edit']//input[1]";
    }

    get MapperSearchSpan() {
        return "(//div[@id='mapping-search']//div)[1]";
    }

    get UploadRFP() {
        return "//button[normalize-space(text())='RFP']";
    }

    get UploadNewDataSource(){
        return "//button[normalize-space(text())='New data source']";
    }

    get UploadNewDataSourceTitle(){
        return "//div[normalize-space(text())='Upload new data source']";
    }

    get supplierQuoteRadioBtn(){
        return "//label[normalize-space(text())='Supplier quote']";
    }

    get rateCardRadioBtn(){
        return "//label[normalize-space(text())='Rate card']";
    }

    get chooseFileBtn(){
        return "//button[normalize-space(text())='Choose file']";
    }

    get CancelBtn(){
        return "//button[text()='Cancel']";
    }

    get UploadPopup() {
    return "//div[contains(@class,'e-dlg-container') and .//div[text()='Upload new data source']]";
    }

    getRadioOption(option) {
     return `//div[contains(@class,'e-dlg-container')]//label[normalize-space()='${option}']`;
}

    get radioSection() {
    return "//div[contains(@class,'form_radio')]";
    }

    getRadioInput(option) {
    return `${this.radioSection}//label[normalize-space()='${option}']/preceding-sibling::input`;
    }


    get FirstFileName() {
        return "(//h6[@class='nav-menu_files-subheading']/following::div[contains(@class,'nav-menu-file_main has-ellipsis')])[1]//a";
    }
    get FileNameInMapperPage() {
        return "//div[contains(@class,'d-flex gap-8')]//div[1]";
    }
    get CompleteMapping() {
        return "//span[normalize-space(text())='Complete Mapping']";
    }
    get SearchBox() {
        return "//div[contains(@class,'search-wrapper d-flex')]//input[1]";
    }
    get SearchIcon() {
        return "(//div[contains(@class,'search-bar-wrapper d-flex')]//div)[2]";
    }
    get UnmappedText() {
        return "//span[normalize-space(text())='Unmapped']";
    }
    get MappedText() {
        return "//span[normalize-space(text())='Mapped']";
    }

    get UploadNewDataSourceRadioBtn(){
        return "input[name='dataSourceType']";
    }

    get UnmappedTagBlueBackground() {
        return "(//span[@class='tag is-blue-background'])[2]";
    }
    get MappedTagBlueBackground() {
        return "(//span[@class='tag is-blue-background'])[3]";
    }
    get UnmappedAccordian() {
        return "(//*[@class='mud-icon-root mud-svg-icon mud-icon-size-medium mud-expand-panel-icon mud-transform'])[1]";
    }
    get MappedAccordian() {
        return "(//*[@class='mud-icon-root mud-svg-icon mud-icon-size-medium mud-expand-panel-icon mud-transform'])[2]";
    }
    get UnmappedFieldArea() {
        return "(//div[@class='mud-collapse-wrapper-inner']//div)[1]";
    }
    get MappedFieldArea() {
        return "(//div[@class='mud-collapse-wrapper-inner']//div)[3]";
    }
    get MappingComplete() {
        return "//h6[normalize-space(text())='Mapping Complete']";
    }
    get MappingCompleteText() {
        return "//p[normalize-space(text())='This will finalise your current mapping configuration. Do you want to proceed with completing the mapping?']";
    }
    get ContinueMappingBtn() {
        return "//button[normalize-space(text())='Continue Mapping']";
    }
    // get ConfirmBtn() {
    //     return "//span[normalize-space(text())='Confirm']";
    // }
    get CloseBtn() {
        return "(//button[@aria-label='Close'])[1]";
    }
    get AddBtn() {
        return "(//span[@class='mud-button-label'])[3]";
    }
    get SearchInputBox() {
        return "//input[@inputmode='text']";
    }
    get YourFileIsBeingProcessed() {
        return "//h2[normalize-space(text())='Your file is being processed']";
    }
    get DataExtractionInProgress() {
        return "//h4[normalize-space(text())='Data extraction in progress…']";
    }

    get CurrentProjectName() {
        return "//*[@id='current-project']";
    }
    get ExportBtn() {
        return "//button[normalize-space(text())='Export']";
    }
    get MissingAttribute() {
        return "(//div[@role='presentation'])[1]";
    }
    get Complete() {
        return "//div[@class='e-tab-text' and contains(text(),'Complete')]";
    }
    get TableEditBtn() {
        return "(//button[@id='edit']//i)[1]";
    }
    get BulkEditBtn() {
        return "//button[@id='bulk-edit']//i[1]";
    }
    get DeleteBtn() {
        return "//button[@id='delete-selected']//i[1]";
    }
    get DeleteBtn() {
        return "//button[@id='switch-selection']";
    }

    /**
     * Locates the main data table container
     */
    get dataTableGrid() {
        return "div[role='grid'].e-grid";
    }

    /**
     * Gets all rows within the visible table body
     */
    get tableRows() {
        return `${this.dataTableGrid} tbody tr[role='row']`;
    }

    /**
     * Method to get status text from a specific row
     * @param {number} rowIndex - 1-based index of the row
     */
    async getStatusValue(rowIndex) {
        // We look for the 'pill-chip' class identified in image_87119b.png
        // inside the specific row index
        const statusLocator = `${this.tableRows}:nth-child(${rowIndex}) .data-table-cell_pill-chip`;
        
        await this.page.waitForSelector(statusLocator, { state: 'visible' });
        const statusText = await this.page.locator(statusLocator).innerText();
        
        return statusText.trim();
    }

    /**
     * Optional: Method to get row data by Product Type
     * Use this if you want to find "2 pager" and check its status
     */
    async getStatusByProductType(productName) {
        const rowLocator = this.page.locator(this.tableRows, { hasText: productName });
        const statusPill = rowLocator.locator('.data-table-cell_pill-chip');
        return (await statusPill.innerText()).trim();
    }




// ===== Popup Validation =====
  async isPopupClosed() {
    return await this.page.locator(this.UploadPopup).isHidden();
}


 async UploadNewDataSourceRadioText() {
     await this.page.waitForTimeout(15000);
        const texts = await this.page.locator("label.form_radio-label").allTextContents();
        return texts.map(t => t.trim());
    }


    async selectRadioOption(option) {
    const locator = this.getRadioOption(option);
    await this.click(locator);
}

    async selectRadioOption(option) {
    await this.click(this.getRadioLabel(option));
    }

    async isRadioOptionSelected(option) {
    return await this.page.locator(this.getRadioInput(option)).isChecked();
    }

    async uploadFile(file) {
        await this.page.waitForTimeout(15000);

        // const [fileChooser] = await Promise.all([
        //     this.page.waitForEvent('filechooser'),
        //     this.page.click(this.UploadRFP)
        //     // this.page.click("//span[normalize-space(text())='Upload RFP']")
        // ]);
        // await fileChooser.setFiles(`D:\\Anitha\\Project_Northell\\features\\support\\TestData\\${file}.xlsx`);
        // await this.page.waitForTimeout(30000);
        const [fileChooser] = await Promise.all([
            this.page.waitForEvent('filechooser'),
            this.page.click(this.UploadRFP)
        ]);

        const filePath = path.join(
            process.cwd(),
            'features',
            'support',
            'TestData',
            `${file}.xlsx`
        );

        await fileChooser.setFiles(filePath);

        // ❌ avoid hard wait
        await this.page.waitForLoadState('networkidle');
    }

     async uploadFileNewDataSource(file) {
        await this.page.waitForTimeout(15000);
        const [fileChooser] = await Promise.all([
            this.page.waitForEvent('filechooser'),
            this.page.click(this.chooseFileBtn)
        ]);

        const filePath = path.join(
            process.cwd(),
            'features',
            'support',
            'TestData',
            `${file}.xlsx`
        );

        await fileChooser.setFiles(filePath);

        // ❌ avoid hard wait
        await this.page.waitForLoadState('networkidle');
    }

    async uploadNewDataSource(file) {
        await this.page.waitForTimeout(15000);

        // const [fileChooser] = await Promise.all([
        //     this.page.waitForEvent('filechooser'),
        //     this.page.click(this.UploadRFP)
        //     // this.page.click("//span[normalize-space(text())='Upload RFP']")
        // ]);
        // await fileChooser.setFiles(`D:\\Anitha\\Project_Northell\\features\\support\\TestData\\${file}.xlsx`);
        // await this.page.waitForTimeout(30000);
        const [fileChooser] = await Promise.all([
            this.page.waitForEvent('filechooser'),
            this.page.click(this.UploadNewDataSource)
        ]);

        const filePath = path.join(
            process.cwd(),
            'features',
            'support',
            'TestData',
            `${file}.xlsx`
        );

        await fileChooser.setFiles(filePath);

        // ❌ avoid hard wait
        await this.page.waitForLoadState('networkidle');
    }

     async clickNewDataSourceButton() {
        await this.click(this.UploadNewDataSource);
    }


    async getValueFromExcel(file) {
        await this.page.waitForLoadState('networkidle');
        await this.page.waitForTimeout(90000);

        const tableXPath = "//table[@class='e-table']";
        const rows = this.page.locator(`${tableXPath}//tbody//tr`);
        const rowCount = await rows.count();
        console.log("Total rows in the table: ", rowCount);
        for (let rowIndex = 0; rowIndex < rowCount; rowIndex++) {
            const cells = rows.nth(rowIndex).locator('td');
            const colCount = await cells.count();
            for (let colIndex = 1; colIndex < colCount - 1; colIndex++) {
                const cellXPath =
                    `${tableXPath}//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]`;
                let cellValue = await this.page
                    .locator(cellXPath)
                    .textContent();
                cellValue = cellValue?.trim() || '';
                // ✅ If web cell is empty → read from Excel
                if (!cellValue) {
                    const excelValue = getCellValueByIndex(
                        `D:\\Anitha\\Project_Northell\\features\\support\\TestData\\${file}.xlsx`,
                        'ALL',
                        rowIndex + 1,
                        colIndex - 1
                    );
                    console.log("Excel returns value : ", String(excelValue));
                    console.log(`Row :${rowIndex + 1}, Col :${colIndex + 1}`);
                    await this.page.waitForLoadState('load');
                    // await this.page.locator(`//table[@class='e-table']//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]`).hover();
                    let inputbox = await this.page.locator(`//table[@class='e-table']//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]`).hover();
                    // inputbox.waitFor({ state: 'visible' });
                    console.log("Hovered to the cell");
                    await this.page.waitForTimeout(10000);
                    await this.page.waitForLoadState('domcontentloaded');
                    await this.page.locator(`//table[@class='e-table']//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]//button`).click();
                    await this.page.waitForTimeout(5000);
                    await this.page.waitForLoadState('domcontentloaded');
                    const button = this.page.locator(`(//table)[2]//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]//form[1]//input//following-sibling::span`);
                    await this.page.waitForLoadState('domcontentloaded');
                    if (await button.count() > 0 && await button.isVisible()) {
                        await button.click();
                        console.log("Step1");
                        await this.page.waitForTimeout(4000);
                        await this.page.locator("//input[@role='combobox']").type(String(excelValue));
                        await this.page.waitForTimeout(4000);
                        console.log("Step2");
                        await this.page.keyboard.press('Enter');
                        // await this.page.waitForTimeout(5000);
                        // await this.page.locator(`//*[contains(text(),'${excelValue}')]`).click();
                        console.log("Step3");

                    } else {
                        await this.page.waitForTimeout(10000);
                        await this.page.locator(`(//table)[2]//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]//form[1]//input`).click();
                        await this.page.waitForTimeout(6000);
                        await this.page.locator(`(//table)[2]//tbody//tr[${rowIndex + 1}]//td[${colIndex + 1}]//form[1]//input`).fill(excelValue);
                        await this.page.keyboard.press('Enter');
                        await this.page.waitForTimeout(5000);
                        // await this.page.locator("//button[contains(text(),'Save')]").click();
                        // await this.page.waitForTimeout(5000);
                        // await this.page.waitForLoadState('domcontentloaded');
                        // await this.page.locator("(//button[@id='edit'])[1]").click();
                        await this.page.waitForLoadState('domcontentloaded');
                    }
                }

            }
        }
        await this.page.locator("//button[contains(text(),'Save')]").click();

    };

}

module.exports = FileUploadPage;
