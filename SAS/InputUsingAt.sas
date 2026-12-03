/*============================================================================*/
/* STEP 1: Create the CUSTOM_DATASET dataset                                 */
/*============================================================================*/

/*
    Create a dataset named CUSTOM_DATASET.

    The dataset contains regional information and individual records.
    Each region is followed by information about the individuals belonging
    to that region.
*/
DATA custom_dataset;

    /*-----------------------------------------------------------------------*/
    /* STEP 2: Read the region name                                          */
    /*-----------------------------------------------------------------------*/

    /*
        Read REGION as a character variable.

        The trailing @ holds the current input line so that the next INPUT
        statement can continue reading from the same line if necessary.
    */
    INPUT region $ @;

    /*-----------------------------------------------------------------------*/
    /* STEP 3: Read individual information                                    */
    /*-----------------------------------------------------------------------*/

    /*
        FIRST   - First name, character, maximum length 10
        LAST    - Last name, character, maximum length 13
        SEX     - Character variable
        YEARS   - Numeric variable representing age/years
        MASS    - Numeric variable representing body mass

        The colon modifier allows modified list input using the specified
        character informats.
    */
    INPUT
        first :$10.
        last  :$13.
        sex $
        years
        mass;

    /*-----------------------------------------------------------------------*/
    /* STEP 4: Exclude observations belonging to the Midwest                  */
    /*-----------------------------------------------------------------------*/

    /*
        If REGION equals "Midwest", DELETE removes the current observation
        from the dataset and immediately stops processing that iteration.

        All individuals belonging to the Midwest region will be excluded.
    */
    IF region = 'Midwest' THEN DELETE;

    /*-----------------------------------------------------------------------*/
    /* STEP 5: Provide the inline data                                        */
    /*-----------------------------------------------------------------------*/

    CARDS;
Midwest
John        Doe          M 35 150.2
East
Jane        Smith        F 42 130.8
West
Michael     Johnson      M 28 170.5
South
Emily       Brown        F 38 140.3
;

RUN;