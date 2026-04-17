const xlsx = require('xlsx');

/**
 * Get Excel cell value using row & column index
 * @param {string} filePath
 * @param {string} sheetName
 * @param {number} rowIndex (0-based)
 * @param {number} colIndex (0-based)
 */

function getCellValueByIndex(filePath, sheetName, rowIndex, colIndex) {
    const workbook = xlsx.readFile(filePath);
    const sheet = workbook.Sheets[sheetName];

    if (!sheet || !sheet['!ref']) return '';

    const cellAddress = xlsx.utils.encode_cell({
        r: rowIndex,
        c: colIndex
    });

    const cell = sheet[cellAddress];
    return cell ? cell.v : '';
}

/**
 * Get all data from an Excel sheet
 * @param {string} filePath
 * @param {string} sheetName
 * @returns {Array<Array<string>>} 2D array of cell values
 */
function getAllSheetData(filePath, sheetName) {
    const workbook = xlsx.readFile(filePath);
    const sheet = workbook.Sheets[sheetName];
    const range = xlsx.utils.decode_range(sheet['!ref']);

    const data = [];
    for (let row = range.s.r; row <= range.e.r; row++) {
        const rowData = [];
        for (let col = range.s.c; col <= range.e.c; col++) {
            const cellAddress = xlsx.utils.encode_cell({ r: row, c: col });
            const cell = sheet[cellAddress];
            rowData.push(cell ? cell.v : '');
        }
        data.push(rowData);
    }
    return data;
}

module.exports = { getCellValueByIndex, getAllSheetData };
