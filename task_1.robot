*** Settings ***
Documentation    This suite is for the initial task of
...    adding the job postings to the system

Library     String
Library     DataDriver    datadriver_tasks.csv    delimiter=;
Resource    rpa_exercise.resource

Task Template      Add One Job


*** Tasks ***
Add Job    job_title    job_description
...    hiring_department    education_level    posting_start_date
...    posting_end_date   remote    job_type


*** Keywords ***
Add One Job
    [Arguments]    ${job_title}    ${job_description}
    ...    ${hiring_department}    ${education_level}    ${posting_start_date}
    ...    ${posting_end_date}    ${remote}    ${job_type}
    Click    ${NEW_JOB_POSTING_BUTTON}
    Fill Text    ${JOB_TITLE_FIELD}    ${job_title}
    Fill Text    ${JOB_DESCRIPTION_FIELD}    ${job_description}
    Select Options By    ${HIRING_DEPARTMENT_SELECT}    value    ${hiring_department}
    Select options By    ${EDUCATION_LEVEL_SELECT}    value    ${education_level}
    Fill Text    ${POSTING_START_DATE_FIELD}    ${posting_start_date}
    Fill Text    ${POSTING_END_DATE_FIELD}    ${posting_end_date}
    IF    "${remote}" == "Yes"
        Click    ${REMOTE_RADIO_YES_BUTTON}
    ELSE IF    "${remote}" == "No"
        Click    ${REMOTE_RADIO_NO_BUTTON}
    END
    ${job_types}=    Split String    ${job_type}    separator=/
    FOR    ${type}    IN    @{job_types}
        IF    "${type}" == "Full-time"
            Check Checkbox    //*[@id="jobTypeFullTime"]
        ELSE IF    "${type}" == "Part-time"
            Check Checkbox    //*[@id="jobTypePartTime"]
        ELSE
            Check Checkbox    //*[@id="jobType${type}"]
        END
    END
    Click    ${JOB_POSTING_SUBMIT_BUTTON}