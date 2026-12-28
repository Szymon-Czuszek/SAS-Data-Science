/*============================================================================*/
/* STEP 1: Define a fileref for the Excel file                               */
/*============================================================================*/

/*
    Assign the location of the Excel workbook to the fileref INPUTFILE.

    This allows us to reference the file using INPUTFILE instead of
    repeatedly specifying the full file path.
*/
FILENAME inputfile
    '/home/u62422869/The Simplest Guide to SAS/employee_data.xlsx';

/*============================================================================*/
/* STEP 2: Import the Excel workbook into SAS                                */
/*============================================================================*/

/*
    PROC IMPORT automatically reads an external file and creates
    a SAS dataset based on its contents.
*/
PROC IMPORT
    DATAFILE=inputfile
    DBMS=XLSX
    OUT=employee_data
    REPLACE;

    /*
        GETNAMES=YES tells SAS to use the first row of the Excel worksheet
        as variable names instead of treating it as data.
    */
    GETNAMES=YES;

RUN;