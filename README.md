# Warmer Home Assignment

## Assumptions
- Users stay signed in between app launches once authentication is successful.  
- The `access_token` is regenerated every time the user auto-logs in using the `refresh_token`.  
- The user can authenticate and browse categories and category details without being logged in, as the last does not require authentication.  
- Use test customer credentials to successfully run tests.  

## Architectural Decision
While it would have been a little faster to use MVVM for a smaller-scope project like this, I decided to demonstrate my ability to write extensible code suitable for larger-scale projects by using an MVI-like architecture.  
This approach encourages unidirectional data flow and employs an additional data management layer, such as a Repository, to further decouple data processing and storage.

## What I’d Do Next With More Time (and What I Didn’t Do Due to Time Constraints)
- Create reusable UI components  
- Handle API errors  
- Further refactor :)
