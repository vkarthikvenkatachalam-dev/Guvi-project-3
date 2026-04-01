*** Settings ***
Documentation    Common / shared keywords used across all test suites.
...                  Handles browser lifecycle and YAML data loading.
Library          SeleniumLibrary
Library          Collections
Library          OperatingSystem
Library          ${CURDIR}/yaml_loader.py

*** Variables ***
${BROWSER}          Edge
${IMPLICIT_WAIT}    0s
${PAGE_LOAD}        30s


*** Keywords ***
Load Test Data
    [Documentation]    Load the YAML test data file and return it as a Python dict.
    [Arguments]    ${yaml_path}=test-data/test_data.yaml
    ${data}=    Load Yaml File    ${yaml_path}
    RETURN    ${data}

Open Browser To SauceDemo
    [Documentation]    Launch Edge, maximise window, navigate to given URL.
    [Arguments]    ${url}
    Open Browser    ${url}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Set Selenium Page Load Timeout    ${PAGE_LOAD}

Close Test Browser
    [Documentation]    Close all open browser windows after suite completes.
    Close All Browsers

Take Failure Screenshot
    [Documentation]    Capture a screenshot automatically when any test fails.
    Run Keyword If Test Failed    Capture Page Screenshot


