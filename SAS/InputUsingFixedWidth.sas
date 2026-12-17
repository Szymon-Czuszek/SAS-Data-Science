/*============================================================================*/
/* STEP 1: Create the PERSONNEL dataset                                      */
/*============================================================================*/

/*
    Create a dataset named PERSONNEL containing employee information.

    Variables:
    IDENTIFIER - Employee's name (character)
    YEARS      - Employee's age in years (numeric)
    SEX        - Employee's gender (character)
    MASS       - Employee's weight (numeric)
*/
DATA personnel;

    /*-----------------------------------------------------------------------*/
    /* STEP 2: Define the column positions for each variable                */
    /*-----------------------------------------------------------------------*/

    /*
        IDENTIFIER $1-5 - Read a character value from columns 1–5.

        YEARS 6-7      - Read a numeric value from columns 6–7.

        SEX $8         - Read a character value from column 8.

        MASS 9-15      - Read a numeric value from columns 9–15.
    */
    INPUT
        identifier $1-5
        years 6-7
        sex $8
        mass 9-15;

    /*-----------------------------------------------------------------------*/
    /* STEP 3: Provide the inline fixed-width data                           */
    /*-----------------------------------------------------------------------*/

    CARDS;
Jack 48M128.6
Ethan58.158.3
Alice .F115.5
Noah 28M170.1
;

RUN;