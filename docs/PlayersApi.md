# PlayersApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadPlayer**](PlayersApi.md#ReadPlayer) | **GET** /api/v1/chicken_nhl/players/{api_id} | One player
[**ReadPlayers**](PlayersApi.md#ReadPlayers) | **GET** /api/v1/chicken_nhl/players | Players


# **ReadPlayer**
> PlayerPublic ReadPlayer(api_id)

One player

### Example
```R
library(chickenstats.api)

# One player
#
# prepare function argument(s)
var_api_id <- 56 # integer | 

api_instance <- PlayersApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPlayer(var_api_iddata_file = "result.txt")
result <- api_instance$ReadPlayer(var_api_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **api_id** | **integer**|  | 

### Return type

[**PlayerPublic**](PlayerPublic.md)

### Authorization

[OAuth2PasswordBearer](../README.md#OAuth2PasswordBearer)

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
| **404** | game_not_found, player_not_found or pbp_file_not_found. |  -  |
| **4XX** | A client error. See &#x60;code&#x60;. |  -  |
| **5XX** | A server error: internal_error, server_busy, query_timeout, auth_unavailable or service_unavailable. Quote the request_id if you report it. |  -  |

# **ReadPlayers**
> PlayerResponse ReadPlayers(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, fields = var.fields, name = var.name, eh_id = var.eh_id, api_id = var.api_id)

Players

### Example
```R
library(chickenstats.api)

# Players
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. Play-by-play's game_id and id come back too, and `include` still adds its record. (Optional)
var_name <- c("inner_example") # array[character] | Part of a player's name, in any case: forsberg finds FILIP FORSBERG. (Optional)
var_eh_id <- c("inner_example") # array[character] | Evolving Hockey player IDs, such as FILIP.FORSBERG. (Optional)
var_api_id <- c(123) # array[integer] | NHL API player IDs, such as 8476887. (Optional)

api_instance <- PlayersApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPlayers(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, name = var_name, eh_id = var_eh_id, api_id = var_api_iddata_file = "result.txt")
result <- api_instance$ReadPlayers(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, name = var_name, eh_id = var_eh_id, api_id = var_api_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **after** | **character**| Cursor from the previous page&#39;s &#x60;next_cursor&#x60;. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large &#x60;offset&#x60;. Send the same filters with it. Not combined with &#x60;offset&#x60;; &#x60;total&#x60; is -1 on a cursor page. | [optional] 
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **fields** | list( **character** )| Columns to return, repeated or comma-separated: &#x60;fields&#x3D;game_id&amp;fields&#x3D;event&#x60; or &#x60;fields&#x3D;game_id,event&#x60;. Leave it out for every column. Names are the columns of this endpoint&#39;s rows; an unknown one is a 422. Play-by-play&#39;s game_id and id come back too, and &#x60;include&#x60; still adds its record. | [optional] 
 **name** | list( **character** )| Part of a player&#39;s name, in any case: forsberg finds FILIP FORSBERG. | [optional] 
 **eh_id** | list( **character** )| Evolving Hockey player IDs, such as FILIP.FORSBERG. | [optional] 
 **api_id** | list( **integer** )| NHL API player IDs, such as 8476887. | [optional] 

### Return type

[**PlayerResponse**](PlayerResponse.md)

### Authorization

[OAuth2PasswordBearer](../README.md#OAuth2PasswordBearer)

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

