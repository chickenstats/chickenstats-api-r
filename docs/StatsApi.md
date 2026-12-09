# StatsApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadGameStats**](StatsApi.md#ReadGameStats) | **GET** /api/v1/chicken_nhl/stats/game | Skater stats by game
[**ReadSeasonStats**](StatsApi.md#ReadSeasonStats) | **GET** /api/v1/chicken_nhl/stats/season | Skater stats by season
[**ReadStatsGameIds**](StatsApi.md#ReadStatsGameIds) | **GET** /api/v1/chicken_nhl/stats/game_ids | Game IDs with skater stats


# **ReadGameStats**
> StatsGameResponse ReadGameStats(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, fields = var.fields, season = var.season, sessions = var.sessions, game_id = var.game_id, level = var.level, player = var.player, api_id = var.api_id, eh_id = var.eh_id, team = var.team, opp_team = var.opp_team, strength_state = var.strength_state, score_state = FALSE, teammates = FALSE, opposition = FALSE, include = var.include)

Skater stats by game

### Example
```R
library(chickenstats.api)

# Skater stats by game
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
var_level <- "level_example" # character | game for one row per game, period for one per period. (Optional)
var_player <- c("inner_example") # array[character] | Player names, such as FILIP FORSBERG, in any case. (Optional)
var_api_id <- c(123) # array[integer] | NHL API player IDs, such as 8476887. (Optional)
var_eh_id <- c("inner_example") # array[character] | Evolving Hockey player IDs, such as FILIP.FORSBERG. (Optional)
var_team <- c("inner_example") # array[character] | Three-letter team codes, such as NSH. (Optional)
var_opp_team <- c("inner_example") # array[character] | Opponents' three-letter team codes, such as TBL. (Optional)
var_strength_state <- c("5v5") # array[character] | Strength states, such as 5v5 or 5v4, with the row's own team first. E is an empty net. (Optional)
var_score_state <- FALSE # character | Split rows by the score, such as 2v1 for a one-goal lead, with the row's own team first. (Optional)
var_teammates <- FALSE # character | Split rows by the forwards, defense and goalie on the ice with the player. (Optional)
var_opposition <- FALSE # character | Split rows by the opposing forwards, defense and goalie on the ice. (Optional)
var_include <- c("player") # array[character] | Records to add to each row, repeated or comma-separated. `include=player` adds the player's columns, such as shoots, birth_date and height, and `include=game` the game's, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row's value wins. Rows carry the player's name in `player` and the game's `game_date` without it. (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadGameStats(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, level = var_level, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_includedata_file = "result.txt")
result <- api_instance$ReadGameStats(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, level = var_level, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_include)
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
 **level** | Enum [game, period] | game for one row per game, period for one per period. | [optional] 
 **player** | list( **character** )| Player names, such as FILIP FORSBERG, in any case. | [optional] 
 **api_id** | list( **integer** )| NHL API player IDs, such as 8476887. | [optional] 
 **eh_id** | list( **character** )| Evolving Hockey player IDs, such as FILIP.FORSBERG. | [optional] 
 **team** | list( **character** )| Three-letter team codes, such as NSH. | [optional] 
 **opp_team** | list( **character** )| Opponents&#39; three-letter team codes, such as TBL. | [optional] 
 **strength_state** | Enum [5v5, 4v4, 3v3, 5v4, 5v3, 4v3, 4v5, 3v4, 3v5, 5vE, 4vE, 3vE, Ev5, Ev4, Ev3, EvE, 1v0, 0v1, ILLEGAL] | Strength states, such as 5v5 or 5v4, with the row&#39;s own team first. E is an empty net. | [optional] 
 **score_state** | **character**| Split rows by the score, such as 2v1 for a one-goal lead, with the row&#39;s own team first. | [optional] [default to FALSE]
 **teammates** | **character**| Split rows by the forwards, defense and goalie on the ice with the player. | [optional] [default to FALSE]
 **opposition** | **character**| Split rows by the opposing forwards, defense and goalie on the ice. | [optional] [default to FALSE]
 **include** | Enum [player, game] | Records to add to each row, repeated or comma-separated. &#x60;include&#x3D;player&#x60; adds the player&#39;s columns, such as shoots, birth_date and height, and &#x60;include&#x3D;game&#x60; the game&#39;s, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row&#39;s value wins. Rows carry the player&#39;s name in &#x60;player&#x60; and the game&#39;s &#x60;game_date&#x60; without it. | [optional] 

### Return type

[**StatsGameResponse**](StatsGameResponse.md)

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

# **ReadSeasonStats**
> StatsSeasonResponse ReadSeasonStats(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, fields = var.fields, season = var.season, sessions = var.sessions, player = var.player, api_id = var.api_id, eh_id = var.eh_id, team = var.team, opp_team = var.opp_team, strength_state = var.strength_state, score_state = FALSE, teammates = FALSE, opposition = FALSE, include = var.include)

Skater stats by season

### Example
```R
library(chickenstats.api)

# Skater stats by season
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. Play-by-play's game_id and id come back too, and `include` still adds its record. (Optional)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_sessions <- c("R") # array[character] | R for the regular season, P for the playoffs. Leave it out for both. (Optional)
var_player <- c("inner_example") # array[character] | Player names, such as FILIP FORSBERG, in any case. (Optional)
var_api_id <- c(123) # array[integer] | NHL API player IDs, such as 8476887. (Optional)
var_eh_id <- c("inner_example") # array[character] | Evolving Hockey player IDs, such as FILIP.FORSBERG. (Optional)
var_team <- c("inner_example") # array[character] | Three-letter team codes, such as NSH. (Optional)
var_opp_team <- c("inner_example") # array[character] | Opponents' three-letter team codes, such as TBL. (Optional)
var_strength_state <- c("5v5") # array[character] | Strength states, such as 5v5 or 5v4, with the row's own team first. E is an empty net. (Optional)
var_score_state <- FALSE # character | Split rows by the score, such as 2v1 for a one-goal lead, with the row's own team first. (Optional)
var_teammates <- FALSE # character | Split rows by the forwards, defense and goalie on the ice with the player. (Optional)
var_opposition <- FALSE # character | Split rows by the opposing forwards, defense and goalie on the ice. (Optional)
var_include <- c("player") # array[character] | Records to add to each row, repeated or comma-separated. `include=player` adds the player's columns, such as shoots, birth_date and height, and `include=game` the game's, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row's value wins. Rows carry the player's name in `player` and the game's `game_date` without it. (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadSeasonStats(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_includedata_file = "result.txt")
result <- api_instance$ReadSeasonStats(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_include)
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
 **player** | list( **character** )| Player names, such as FILIP FORSBERG, in any case. | [optional] 
 **api_id** | list( **integer** )| NHL API player IDs, such as 8476887. | [optional] 
 **eh_id** | list( **character** )| Evolving Hockey player IDs, such as FILIP.FORSBERG. | [optional] 
 **team** | list( **character** )| Three-letter team codes, such as NSH. | [optional] 
 **opp_team** | list( **character** )| Opponents&#39; three-letter team codes, such as TBL. | [optional] 
 **strength_state** | Enum [5v5, 4v4, 3v3, 5v4, 5v3, 4v3, 4v5, 3v4, 3v5, 5vE, 4vE, 3vE, Ev5, Ev4, Ev3, EvE, 1v0, 0v1, ILLEGAL] | Strength states, such as 5v5 or 5v4, with the row&#39;s own team first. E is an empty net. | [optional] 
 **score_state** | **character**| Split rows by the score, such as 2v1 for a one-goal lead, with the row&#39;s own team first. | [optional] [default to FALSE]
 **teammates** | **character**| Split rows by the forwards, defense and goalie on the ice with the player. | [optional] [default to FALSE]
 **opposition** | **character**| Split rows by the opposing forwards, defense and goalie on the ice. | [optional] [default to FALSE]
 **include** | Enum [player] | Records to add to each row, repeated or comma-separated. &#x60;include&#x3D;player&#x60; adds the player&#39;s columns, such as shoots, birth_date and height, and &#x60;include&#x3D;game&#x60; the game&#39;s, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row&#39;s value wins. Rows carry the player&#39;s name in &#x60;player&#x60; and the game&#39;s &#x60;game_date&#x60; without it. | [optional] 

### Return type

[**StatsSeasonResponse**](StatsSeasonResponse.md)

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

# **ReadStatsGameIds**
> IdsResponse ReadStatsGameIds(limit = var.limit, offset = 0, after = var.after, with_total = TRUE, season = var.season, sessions = var.sessions)

Game IDs with skater stats

### Example
```R
library(chickenstats.api)

# Game IDs with skater stats
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_after <- "after_example" # character | Cursor from the previous page's `next_cursor`. Reads the rows after it, in the same order, at the cost of one page however deep it is: use it instead of a large `offset`. Send the same filters with it. Not combined with `offset`; `total` is -1 on a cursor page. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_season <- c(123) # array[integer] | Seasons, as 8-digit numbers: 20232024 is 2023-24. (Optional)
var_sessions <- c("R") # array[character] | R for the regular season, P for the playoffs. Leave it out for both. (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadStatsGameIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessionsdata_file = "result.txt")
result <- api_instance$ReadStatsGameIds(limit = var_limit, offset = var_offset, after = var_after, with_total = var_with_total, season = var_season, sessions = var_sessions)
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

