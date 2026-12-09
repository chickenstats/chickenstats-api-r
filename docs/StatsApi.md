# StatsApi

All URIs are relative to *https://api.chickenstats.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ReadGameStats**](StatsApi.md#ReadGameStats) | **GET** /api/v1/chicken_nhl/stats/game | Skater stats by game
[**ReadSeasonStats**](StatsApi.md#ReadSeasonStats) | **GET** /api/v1/chicken_nhl/stats/season | Skater stats by season
[**ReadStatsGameIds**](StatsApi.md#ReadStatsGameIds) | **GET** /api/v1/chicken_nhl/stats/game_ids | Game IDs with skater stats


# **ReadGameStats**
> StatsGameResponse ReadGameStats(limit = var.limit, offset = 0, with_total = TRUE, fields = var.fields, season = var.season, sessions = var.sessions, game_id = var.game_id, level = var.level, player = var.player, api_id = var.api_id, eh_id = var.eh_id, team = var.team, opp_team = var.opp_team, strength_state = var.strength_state, score_state = var.score_state, teammates = var.teammates, opposition = var.opposition, include = var.include)

Skater stats by game

### Example
```R
library(chickenstats.api)

# Skater stats by game
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. The columns `after` reads, play-by-play's game_id and id, come back too, and `include` still adds its record. (Optional)
var_season <- c(123) # array[integer] |  (Optional)
var_sessions <- c("R") # array[character] |  (Optional)
var_game_id <- c(123) # array[integer] |  (Optional)
var_level <- "level_example" # character |  (Optional)
var_player <- c("inner_example") # array[character] |  (Optional)
var_api_id <- c(123) # array[integer] |  (Optional)
var_eh_id <- c("inner_example") # array[character] |  (Optional)
var_team <- c("inner_example") # array[character] |  (Optional)
var_opp_team <- c("inner_example") # array[character] |  (Optional)
var_strength_state <- c("5v5") # array[character] |  (Optional)
var_score_state <- "score_state_example" # character |  (Optional)
var_teammates <- "teammates_example" # character |  (Optional)
var_opposition <- "opposition_example" # character |  (Optional)
var_include <- c("player") # array[character] | Records to add to each row, repeated or comma-separated. `include=player` adds the player's columns, such as shoots, birth_date and height, and `include=game` the game's, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row's value wins. Rows carry the player's name in `player` and the game's `game_date` without it. (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadGameStats(limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, level = var_level, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_includedata_file = "result.txt")
result <- api_instance$ReadGameStats(limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, game_id = var_game_id, level = var_level, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_include)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **fields** | list( **character** )| Columns to return, repeated or comma-separated: &#x60;fields&#x3D;game_id&amp;fields&#x3D;event&#x60; or &#x60;fields&#x3D;game_id,event&#x60;. Leave it out for every column. Names are the columns of this endpoint&#39;s rows; an unknown one is a 422. The columns &#x60;after&#x60; reads, play-by-play&#39;s game_id and id, come back too, and &#x60;include&#x60; still adds its record. | [optional] 
 **season** | list( **integer** )|  | [optional] 
 **sessions** | Enum [R, P] |  | [optional] 
 **game_id** | list( **integer** )|  | [optional] 
 **level** | Enum [game, period] |  | [optional] 
 **player** | list( **character** )|  | [optional] 
 **api_id** | list( **integer** )|  | [optional] 
 **eh_id** | list( **character** )|  | [optional] 
 **team** | list( **character** )|  | [optional] 
 **opp_team** | list( **character** )|  | [optional] 
 **strength_state** | Enum [5v5, 4v4, 3v3, 5v4, 5v3, 4v3, 4v5, 3v4, 3v5] |  | [optional] 
 **score_state** | **character**|  | [optional] 
 **teammates** | **character**|  | [optional] 
 **opposition** | **character**|  | [optional] 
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
| **401** | No token, or an expired or revoked one: error_description is token_expired (refresh), token_revoked (sign in again), recent_sign_in_required (sign in again for this change), or named_token_expired or named_token_revoked (make a new API token). |  -  |
| **422** | Validation Error |  -  |

# **ReadSeasonStats**
> StatsSeasonResponse ReadSeasonStats(limit = var.limit, offset = 0, with_total = TRUE, fields = var.fields, season = var.season, sessions = var.sessions, player = var.player, api_id = var.api_id, eh_id = var.eh_id, team = var.team, opp_team = var.opp_team, strength_state = var.strength_state, score_state = var.score_state, teammates = var.teammates, opposition = var.opposition, include = var.include)

Skater stats by season

### Example
```R
library(chickenstats.api)

# Skater stats by season
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_fields <- c("inner_example") # array[character] | Columns to return, repeated or comma-separated: `fields=game_id&fields=event` or `fields=game_id,event`. Leave it out for every column. Names are the columns of this endpoint's rows; an unknown one is a 422. The columns `after` reads, play-by-play's game_id and id, come back too, and `include` still adds its record. (Optional)
var_season <- c(123) # array[integer] |  (Optional)
var_sessions <- c("R") # array[character] |  (Optional)
var_player <- c("inner_example") # array[character] |  (Optional)
var_api_id <- c(123) # array[integer] |  (Optional)
var_eh_id <- c("inner_example") # array[character] |  (Optional)
var_team <- c("inner_example") # array[character] |  (Optional)
var_opp_team <- c("inner_example") # array[character] |  (Optional)
var_strength_state <- c("5v5") # array[character] |  (Optional)
var_score_state <- "score_state_example" # character |  (Optional)
var_teammates <- "teammates_example" # character |  (Optional)
var_opposition <- "opposition_example" # character |  (Optional)
var_include <- c("player") # array[character] | Records to add to each row, repeated or comma-separated. `include=player` adds the player's columns, such as shoots, birth_date and height, and `include=game` the game's, such as home_team, start_time and venue, flat on the row. Where the row already has a column, such as position, season or game_id, the row's value wins. Rows carry the player's name in `player` and the game's `game_date` without it. (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadSeasonStats(limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_includedata_file = "result.txt")
result <- api_instance$ReadSeasonStats(limit = var_limit, offset = var_offset, with_total = var_with_total, fields = var_fields, season = var_season, sessions = var_sessions, player = var_player, api_id = var_api_id, eh_id = var_eh_id, team = var_team, opp_team = var_opp_team, strength_state = var_strength_state, score_state = var_score_state, teammates = var_teammates, opposition = var_opposition, include = var_include)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **fields** | list( **character** )| Columns to return, repeated or comma-separated: &#x60;fields&#x3D;game_id&amp;fields&#x3D;event&#x60; or &#x60;fields&#x3D;game_id,event&#x60;. Leave it out for every column. Names are the columns of this endpoint&#39;s rows; an unknown one is a 422. The columns &#x60;after&#x60; reads, play-by-play&#39;s game_id and id, come back too, and &#x60;include&#x60; still adds its record. | [optional] 
 **season** | list( **integer** )|  | [optional] 
 **sessions** | Enum [R, P] |  | [optional] 
 **player** | list( **character** )|  | [optional] 
 **api_id** | list( **integer** )|  | [optional] 
 **eh_id** | list( **character** )|  | [optional] 
 **team** | list( **character** )|  | [optional] 
 **opp_team** | list( **character** )|  | [optional] 
 **strength_state** | Enum [5v5, 4v4, 3v3, 5v4, 5v3, 4v3, 4v5, 3v4, 3v5] |  | [optional] 
 **score_state** | **character**|  | [optional] 
 **teammates** | **character**|  | [optional] 
 **opposition** | **character**|  | [optional] 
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
| **401** | No token, or an expired or revoked one: error_description is token_expired (refresh), token_revoked (sign in again), recent_sign_in_required (sign in again for this change), or named_token_expired or named_token_revoked (make a new API token). |  -  |
| **422** | Validation Error |  -  |

# **ReadStatsGameIds**
> array[integer] ReadStatsGameIds(limit = var.limit, offset = 0, with_total = TRUE, season = var.season, sessions = var.sessions)

Game IDs with skater stats

### Example
```R
library(chickenstats.api)

# Game IDs with skater stats
#
# prepare function argument(s)
var_limit <- 56 # integer | Rows per page. When omitted, 10,000 or your tier's maximum, whichever is smaller; the response's `limit` says which. A value over your tier's maximum is refused with a 400. (Optional)
var_offset <- 0 # integer | Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. (Optional)
var_with_total <- TRUE # character | Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. `total` is then -1 and `has_next` still works. (Optional)
var_season <- c(123) # array[integer] |  (Optional)
var_sessions <- c("R") # array[character] |  (Optional)

api_instance <- StatsApi$new()
# Configure OAuth2 access token for authorization: OAuth2PasswordBearer
api_instance$api_client$access_token <- Sys.getenv("ACCESS_TOKEN")
# to save the result into a file, simply add the optional `data_file` parameter, e.g.
# result <- api_instance$ReadStatsGameIds(limit = var_limit, offset = var_offset, with_total = var_with_total, season = var_season, sessions = var_sessionsdata_file = "result.txt")
result <- api_instance$ReadStatsGameIds(limit = var_limit, offset = var_offset, with_total = var_with_total, season = var_season, sessions = var_sessions)
dput(result)
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **integer**| Rows per page. When omitted, 10,000 or your tier&#39;s maximum, whichever is smaller; the response&#39;s &#x60;limit&#x60; says which. A value over your tier&#39;s maximum is refused with a 400. | [optional] 
 **offset** | **integer**| Rows to skip. At most 10,000,000; past that, narrow the query with a filter such as season or game_id. | [optional] [default to 0]
 **with_total** | **character**| Include the exact total row count. Set false on broad queries: the count scans every matching row, which on a season-wide filter costs far more than the page itself. &#x60;total&#x60; is then -1 and &#x60;has_next&#x60; still works. | [optional] [default to TRUE]
 **season** | list( **integer** )|  | [optional] 
 **sessions** | Enum [R, P] |  | [optional] 

### Return type

**array[integer]**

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

