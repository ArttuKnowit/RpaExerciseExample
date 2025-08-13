*** Settings ***
Documentation    This suite is for the second task
...    where each job posting is processed, and in that process,
...    each job applicant is either approved or rejected

Library     String
Resource    rpa_exercise.resource
Variables    locators.py


*** Test Cases ***
Determine Applicants For All Jobs
    ${buttons}=    Get Element Count    ${VIEW_APPLICANT_LIST_LINK}
    FOR    ${button}    IN RANGE    ${buttons}
        Click    ${VIEW_APPLICANT_LIST_LINK} >> nth=${button}
        Determine Applicants For Single Job
        TRY
            Click    //*[contains(text(),"Back to list")]
        EXCEPT
            Wait For Elements State    //h2[contains(text(9,"Congratulations"))]    ==    visible
        END
    END

*** Keywords ***
Determine Applicants For Single Job
    ${job_edu_level}=    Get Text    ${EDUCATION_LEVEL_TEXT}
    ${rows}=    Get Element Count    //tbody/tr
    FOR    ${row_index}    IN RANGE    1    ${rows+1}    1
        ${applicant_edu_level}=    Get Text    //tbody/tr[${row_index}]/td[4]
        ${score}=    Get Text    //tbody/tr[${row_index}]/td[5]
        IF    "${applicant_edu_level}" == "${job_edu_level}" and ${score} > 70
            Click    //tbody/tr[${row_index}]//span[contains(text(), "Approve")]
        ELSE
            Click    //tbody/tr[${row_index}]//span[contains(text(), "Reject")]
        END
    END
