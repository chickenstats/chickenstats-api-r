# StandingsApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadStandings**](StandingsApi.md#ReadStandings) | **GET** /api/v1/chicken_nhl/standings | Standings


# **ReadStandings**
> StandingsResponse ReadStandings(season = var.season, team = var.team)

Standings

### Example
```R
library(chickenstats.api)

# Standings
#
# prepare function argument(s)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_team <- c("inner_example") # array[character] | Three-letter team codes, such as NSH. (Optional)

api_instance <- StandingsApi$new()
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadStandings(season = var_season, team = var_teamdata_file = "result.txt")
result <- api_instance$ReadStandings(season = var_season, team = var_team)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **season** | list( **integer** )| Seasons, as 8-digit numbers: 20232024 is 2023-24. | [optional] 
 **team** | list( **character** )| Three-letter team codes, such as NSH. | [optional] 

### Return type

[**StandingsResponse**](StandingsResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful Response |  -  |
| **401** | No token, or an expired or revoked one. code is not_authenticated or invalid_token; token_expired (refresh); token_revoked or no_account (sign in again); recent_sign_in_required (sign in again for this change); or named_token_expired or named_token_revoked (make a new API token). error_description repeats the token codes. |  -  |
| **400** | limit_exceeded: &#x60;limit&#x60; is over the maximum rows per request, which the message names. cursor_with_offset or invalid_cursor: a bad &#x60;after&#x60;. |  -  |
| **403** | Your tier doesn&#39;t include this: tier_season_not_allowed, tier_players_not_allowed, tier_live_not_allowed, tier_gar_not_allowed or tier_pbp_files_not_allowed. Or email_not_verified, or account_disabled. |  -  |
| **422** | validation_error, with FastAPI&#39;s list of problems as detail. query_too_broad: name a season, game_id or player. unknown_fields: a &#x60;fields&#x60; column the rows don&#39;t have. |  -  |
| **429** | rate_limited: wait for Retry-After. quota_exceeded: the monthly allowance is spent until next month, or an upgrade. |  -  |
| **4XX** | A client error. See &#x60;code&#x60;. |  -  |
| **5XX** | A server error: internal_error, server_busy, query_timeout, auth_unavailable or service_unavailable. Quote the request_id if you report it. |  -  |

