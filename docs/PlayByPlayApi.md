# PlayByPlayApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadPbp**](PlayByPlayApi.md#ReadPbp) | **GET** /api/v1/chicken_nhl/play_by_play | Play-by-play
[**ReadPbpFile**](PlayByPlayApi.md#ReadPbpFile) | **GET** /api/v1/chicken_nhl/play_by_play/files/{season} | Season play-by-play file
[**ReadPbpGameIds**](PlayByPlayApi.md#ReadPbpGameIds) | **GET** /api/v1/chicken_nhl/play_by_play/game_ids | Game IDs with play-by-play
[**ReadPbpPlayIds**](PlayByPlayApi.md#ReadPbpPlayIds) | **GET** /api/v1/chicken_nhl/play_by_play/play_ids | Play IDs


# **ReadPbp**
> PbpResponse ReadPbp(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, fields = var.fields, season = var.season, sessions = var.sessions, game_id = var.game_id, play_id = var.play_id, event = var.event, player_1 = var.player_1, player_1_api_id = var.player_1_api_id, goalie = var.goalie, goalie_api_id = var.goalie_api_id, event_team = var.event_team, opp_team = var.opp_team, strength_state = var.strength_state, include = var.include)

Play-by-play

### Example
```R
library(chickenstats.api)

# Play-by-play
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. Play-by-play's game_id and id come back too, and `include` still adds its record. (Optional)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_sessions <- c("R") # array[character] | R for the regular season, P for the playoffs. Leave it out for both. (Optional)
var_game_id <- c(123) # array[integer] | NHL game IDs, such as 2023020001. (Optional)
var_play_id <- c(123) # array[integer] | Play IDs, the game ID then event_idx: 20230200010012. (Optional)
var_event <- c("inner_example") # array[character] | Event types, such as GOAL, SHOT or FAC. (Optional)
var_player_1 <- c("inner_example") # array[character] | Names of the player who made the event, in any case. (Optional)
var_player_1_api_id <- c(123) # array[integer] | NHL API IDs of the player who made the event. (Optional)
var_goalie <- c("inner_example") # array[character] | Names of the goalie the event was against, in any case. (Optional)
var_goalie_api_id <- c(123) # array[integer] | NHL API IDs of the goalie the event was against. (Optional)
var_event_team <- c("inner_example") # array[character] | Three-letter codes of the team the event is for, such as NSH. (Optional)
var_opp_team <- c("inner_example") # array[character] | Opponents' three-letter team codes, such as TBL. (Optional)
var_strength_state <- c("5v5") # array[character] | Strength states, such as 5v5 or 5v4, with the row's own team first. E is an empty net. (Optional)
var_include <- c("player") # array[character] | Records to add to each row, repeated or comma-separated. `include=player` adds the player's columns, such as shoots, birth_date and height, and `include=game` the game's, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row's value wins. Rows carry the player's name in `player` and the game's `game_date` without it. (Optional)

api_instance <- PlayByPlayApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPbp(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, play_id = var_play_id, event = var_event, player_1 = var_player_1, player_1_api_id = var_player_1_api_id, goalie = var_goalie, goalie_api_id = var_goalie_api_id, event_team = var_event_team, opp_team = var_opp_team, strength_state = var_strength_state, include = var_includedata_file = "result.txt")
result <- api_instance$ReadPbp(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, play_id = var_play_id, event = var_event, player_1 = var_player_1, player_1_api_id = var_player_1_api_id, goalie = var_goalie, goalie_api_id = var_goalie_api_id, event_team = var_event_team, opp_team = var_opp_team, strength_state = var_strength_state, include = var_include)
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
 **season** | list( **integer** )| Seasons, as 8-digit numbers: 20232024 is 2023-24. | [optional] 
 **sessions** | Enum [R, P] | R for the regular season, P for the playoffs. Leave it out for both. | [optional] 
 **game_id** | list( **integer** )| NHL game IDs, such as 2023020001. | [optional] 
 **play_id** | list( **integer** )| Play IDs, the game ID then event_idx: 20230200010012. | [optional] 
 **event** | list( **character** )| Event types, such as GOAL, SHOT or FAC. | [optional] 
 **player_1** | list( **character** )| Names of the player who made the event, in any case. | [optional] 
 **player_1_api_id** | list( **integer** )| NHL API IDs of the player who made the event. | [optional] 
 **goalie** | list( **character** )| Names of the goalie the event was against, in any case. | [optional] 
 **goalie_api_id** | list( **integer** )| NHL API IDs of the goalie the event was against. | [optional] 
 **event_team** | list( **character** )| Three-letter codes of the team the event is for, such as NSH. | [optional] 
 **opp_team** | list( **character** )| Opponents&#39; three-letter team codes, such as TBL. | [optional] 
 **strength_state** | Enum [5v5, 4v4, 3v3, 5v4, 5v3, 4v3, 4v5, 3v4, 3v5, 5vE, 4vE, 3vE, Ev5, Ev4, Ev3, EvE, 1v0, 0v1, ILLEGAL] | Strength states, such as 5v5 or 5v4, with the row&#39;s own team first. E is an empty net. | [optional] 
 **include** | Enum [player, game] | Records to add to each row, repeated or comma-separated. &#x60;include&#x3D;player&#x60; adds the player&#39;s columns, such as shoots, birth_date and height, and &#x60;include&#x3D;game&#x60; the game&#39;s, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row&#39;s value wins. Rows carry the player&#39;s name in &#x60;player&#x60; and the game&#39;s &#x60;game_date&#x60; without it. | [optional] 

### Return type

[**PbpResponse**](PbpResponse.md)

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

# **ReadPbpFile**
> PbpFile ReadPbpFile(season)

Season play-by-play file

A link to download a whole season of play-by-play as one parquet file, for the pro and elite tiers.  - The `url` works for 15 minutes; ask again for a fresh one. - Each call counts as 100 requests against the monthly quota. - The file's columns are exactly the rows of `/play_by_play`, in the same order and with the same names, ordered by `game_id` then `id`, compressed with zstd. - `rows`, `bytes` and `updated_at` describe the file the URL points to. It's rewritten whenever the season's play-by-play changes.

### Example
```R
library(chickenstats.api)

# Season play-by-play file
#
# prepare function argument(s)
var_season <- 56 # integer | 

api_instance <- PlayByPlayApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPbpFile(var_seasondata_file = "result.txt")
result <- api_instance$ReadPbpFile(var_season)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **season** | **integer**|  | 

### Return type

[**PbpFile**](PbpFile.md)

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

# **ReadPbpGameIds**
> IdsResponse ReadPbpGameIds(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, season = var.season, sessions = var.sessions)

Game IDs with play-by-play

### Example
```R
library(chickenstats.api)

# Game IDs with play-by-play
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_sessions <- c("R") # array[character] | R for the regular season, P for the playoffs. Leave it out for both. (Optional)

api_instance <- PlayByPlayApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPbpGameIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessionsdata_file = "result.txt")
result <- api_instance$ReadPbpGameIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessions)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **after** | **character**| Cursor from the previous page&#39;s &#x60;next_cursor&#x60;. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large &#x60;offset&#x60;. Send the same filters with it. Not combined with &#x60;offset&#x60;; &#x60;total&#x60; is -1 on a cursor page. | [optional] 
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **season** | list( **integer** )| Seasons, as 8-digit numbers: 20232024 is 2023-24. | [optional] 
 **sessions** | Enum [R, P] | R for the regular season, P for the playoffs. Leave it out for both. | [optional] 

### Return type

[**IdsResponse**](IdsResponse.md)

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

# **ReadPbpPlayIds**
> IdsResponse ReadPbpPlayIds(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, season = var.season, sessions = var.sessions, game_id = var.game_id)

Play IDs

### Example
```R
library(chickenstats.api)

# Play IDs
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_sessions <- c("R") # array[character] | R for the regular season, P for the playoffs. Leave it out for both. (Optional)
var_game_id <- c(123) # array[integer] | NHL game IDs, such as 2023020001. (Optional)

api_instance <- PlayByPlayApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadPbpPlayIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessions, game_id = var_game_iddata_file = "result.txt")
result <- api_instance$ReadPbpPlayIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessions, game_id = var_game_id)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **after** | **character**| Cursor from the previous page&#39;s &#x60;next_cursor&#x60;. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large &#x60;offset&#x60;. Send the same filters with it. Not combined with &#x60;offset&#x60;; &#x60;total&#x60; is -1 on a cursor page. | [optional] 
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **season** | list( **integer** )| Seasons, as 8-digit numbers: 20232024 is 2023-24. | [optional] 
 **sessions** | Enum [R, P] | R for the regular season, P for the playoffs. Leave it out for both. | [optional] 
 **game_id** | list( **integer** )| NHL game IDs, such as 2023020001. | [optional] 

### Return type

[**IdsResponse**](IdsResponse.md)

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

