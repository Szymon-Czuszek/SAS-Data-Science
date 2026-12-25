/*============================================================================*/
/* STEP 1: Create the INDIVIDUAL_INFO dataset                                */
/*============================================================================*/

/*
    Create a dataset named INDIVIDUAL_INFO containing personal information.

    Variables:
    FORENAME - First name (character)
    SURNAME  - Last name (character)
    GENDER   - Gender (character)
    YEARS    - Age in years (numeric)
    MASS     - Body mass (numeric)
*/
DATA individual_info;

    /*-----------------------------------------------------------------------*/
    /* STEP 2: Define the input structure and line pointer controls          */
    /*-----------------------------------------------------------------------*/

    /*
        FORENAME :$10. - Read the first name using a character informat
                         with a width of 10 characters.

        SURNAME $13.   - Read the surname as a character value with
                         a width of 13 characters.

        #2             - Move to the second physical input line of the
                         current observation.

        GENDER $       - Read gender as a character variable.

        #3             - Move to the third physical input line of the
                         current observation.

        YEARS          - Read age as a numeric variable.

        MASS           - Read body mass as a numeric variable.
    */
    INPUT
        forename :$10.
        surname $13.
        #2 gender $
        #3 years mass;

    /*-----------------------------------------------------------------------*/
    /* STEP 3: Provide the inline data                                       */
    /*-----------------------------------------------------------------------*/

    CARDS;
Alice       White
F
35 110.2
Michael     Brown
M
42 155.8
Emily       Green
F
27 125.4
David       Jones
M
51 180.6
;

RUN;