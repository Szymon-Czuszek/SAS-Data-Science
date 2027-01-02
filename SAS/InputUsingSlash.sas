/*============================================================================*/
/* STEP 1: Create the PERSONAL_DATA dataset */
/*============================================================================*/

/*
    Create a dataset named PERSONAL_DATA containing personal information.

        Variables:
            first_name: First name of the individual (character, length 10)
                LAST_NAME  - Last name (character)
                    SEX        - Gender (character)
                        YEARS      - Age in years (numeric)
                            MASS       - Body mass (numeric)
*/

DATA personal_data;

/*-----------------------------------------------------------------------*/
/* STEP 2: Define the input structure */
/*-----------------------------------------------------------------------*/

/*
        FIRST_NAME :$10. - Read the first name using a character informat with a width of 10 characters.
        LAST_NAME  - Last name (character)
        SEX        - Gender (character)
        YEARS      - Age in years (numeric)
        MASS       - Body mass (numeric)
*/

    INPUT
        first_name :$10.
        last_name $13.
        /
        sex $
        years
        mass;

/*-----------------------------------------------------------------------*/
/* STEP 3: Provide the inline data */
CARDS;
Alice       White		 
F 35 110.2
Michael     Brown
M 42 155.8
Emily       Green
F 27 125.4
David       Jones 
M 51 180.6
;
RUN;