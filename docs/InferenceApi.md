# InferenceApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadPredGoal**](InferenceApi.md#ReadPredGoal) | **GET** /api/v1/inference/pred_goal | Expected goals (pred_goal)


# **ReadPredGoal**
> PredGoalResponse ReadPredGoal(game_id = var.game_id, season = var.season, sessions = var.sessions, limit = var.limit, offset = 0, with_total = TRUE, fields = var.fields)

Expected goals (pred_goal)

Pre-computed xG for shot/miss/goal events in finished, scored games.  Live games are not scored right now, so nothing here is live.

### Example
```R
library(chickenstats.api)

# Expected goals (pred_goal)
#
# prepare function argument(s)
var_game_id <- c(123) # array[integer] |  (Optional)
var_season <- c(123) # array[integer] |  (Optional)
var_sessions <- c("inner_example") # array[character] |  (Optional)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_with_total <- TRUE # character |  (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. The columns `after` reads, play-by-play's game_id and id, come back too, and `include` still adds its record. (Optional)

api_instance <- InferenceApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPredGoal(game_id = var_game_id, season = var_season, sessions = var_sessions, limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fieldsdata_file = "result.txt")
result <- api_instance$ReadPredGoal(game_id = var_game_id, season = var_season, sessions = var_sessions, limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fields)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **game_id** | list( **integer** )|  | [optional] 
 **season** | list( **integer** )|  | [optional] 
 **sessions** | list( **character** )|  | [optional] 
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **with_total** | **character**|  | [optional] [default to TRUE]
 **fields** | list( **character** )| Columns to return, repeated or comma-separated: &#x60;fields&#x3D;game_id&amp;fields&#x3D;event&#x60; or &#x60;fields&#x3D;game_id,event&#x60;. Leave it out for every column. Names are the columns of this endpoint&#39;s rows; an unknown one is a 422. The columns &#x60;after&#x60; reads, play-by-play&#39;s game_id and id, come back too, and &#x60;include&#x60; still adds its record. | [optional] 

### Return type

[**PredGoalResponse**](PredGoalResponse.md)

### Authorization

[OAuth2PasswordBearer](../README.md#OAuth2PasswordBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful Response |  -  |
| **401** | No token, or an expired or revoked one: error_description is token_expired (refresh), token_revoked (sign in again), recent_sign_in_required (sign in again for this change), or named_token_expired or named_token_revoked (make a new API token). |  -  |
| **422** | Validation Error |  -  |

