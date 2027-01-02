Feature: Search Base - Searching by keyword
      As a site visitor
      I want the keyword bar to search the site's content
      So that I only see the content that matches what I typed.

  @check @local @development @staging @production
  Scenario: A keyword returns the content that carries it
    Given I am an anonymous user
     When I go to "/search"
      And wait
      And I search for "Varbasesearchtest"
     Then the search results summary should show a total of 15
      And the search results should list 10 items

  @check @local @development @staging @production
  Scenario: A keyword only one item carries narrows the results to that item
    Given I am an anonymous user
     When I go to "/search"
      And wait
      And I search for "Varbasesearchsingle"
     Then the search results summary should show a total of 1
      And the search results should include "Varbase Example Search Blog 07"
      And the search results should not include "Varbase Example Search Blog 01"

  @check @local @development @staging @production
  Scenario: A keyword nothing carries says so
    Given I am an anonymous user
     When I go to "/search"
      And wait
      And I search for "Zzzznothingmatchesthis"
     Then I should see "No results match your search. Try other keywords or clear the filters."
      And the search results should not include "Varbase Example Search Blog 01"

  @check @local @development @staging @production
  Scenario: A word of two letters lists only what carries it
    Given I am an anonymous user
     When I go to "/search"
      And wait
      And I search for "Zq"
     Then I should see "No results match your search. Try other keywords or clear the filters."

  @check @local @development @staging @production
  Scenario: A single letter asks for a longer keyword
    Given I am an anonymous user
     When I go to "/search"
      And wait
      And I search for "a"
     Then I should see "at least 2 characters"
      And the search results should not include "Varbase Example Search Blog 01"

  @check @local @development @staging @production
  Scenario: A search opens the page of the content it found
    Given I am an anonymous user
     When I go to "/search?keywords=Varbasesearchsingle"
      And wait
      And I open the "Varbase Example Search Blog 07" search result
      And wait
     Then the response status code should be 200
      And I should see "Varbase Example Search Blog 07"

  @check @local @development @staging @production
  Scenario: The results pager carries the visitor past the first page
    Given I am an anonymous user
     When I go to "/search?keywords=Varbasesearchtest"
      And wait
     Then I should see text matching "1 - 10 of 15"
      And I see visible search pager
     When I go to "/search?keywords=Varbasesearchtest&page=1"
      And wait
     Then I should see text matching "11 - 15 of 15"
      And the search results should list 5 items
