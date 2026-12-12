/*============================================================================*/
/* STEP 1: Create the EMPLOYEES dataset                                      */
/*============================================================================*/

/*
    Create a dataset named EMPLOYEES containing employee information.

    Variables:
    NAME   - Employee's name (character)
    GENDER - Employee's gender (character)
    AGE    - Employee's age (numeric)
    WEIGHT - Employee's weight (numeric)
*/
DATA employees;

    /*-----------------------------------------------------------------------*/
    /* STEP 2: Specify the input file and delimiter                          */
    /*-----------------------------------------------------------------------*/

    /*
        CARDS provides the inline data below.

        DELIMITER=',' tells SAS that commas separate individual values
        instead of the default whitespace separators.
    */
    INFILE CARDS DELIMITER=',';

    /*-----------------------------------------------------------------------*/
    /* STEP 3: Define the variables to be read                               */
    /*-----------------------------------------------------------------------*/

    /*
        NAME   $ - Character variable
        GENDER $ - Character variable
        AGE      - Numeric variable
        WEIGHT   - Numeric variable
    */
    INPUT
        name $
        gender $
        age
        weight;

    /*-----------------------------------------------------------------------*/
    /* STEP 4: Provide the inline comma-separated data                       */
    /*-----------------------------------------------------------------------*/

    CARDS;
Alice,F,35,110.2
Michael,M,42,155.8
Emily,F,27,125.4
David,M,51,180.6
;

RUN;