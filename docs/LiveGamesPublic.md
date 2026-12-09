# chickenstats.api::LiveGamesPublic


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**game_id** | **integer** | NHL game ID, such as 2026020001. | 
**game_date** | **character** | Date of the game, such as 2026-12-08. | 
**home_team** | **character** | Three-letter code of the home team, such as NSH. | 
**away_team** | **character** | Three-letter code of the away team, such as DAL. | 
**game_state** | **character** | State of the game as the NHL API gives it, such as LIVE or FINAL. | 
**period** | **integer** | The period being played. | 
**time_remaining** | **character** | Time left in the period, such as 12:34. | 
**home_score** | **integer** | Goals scored by the home team. | 
**away_score** | **integer** | Goals scored by the away team. | 
**last_updated** | **character** | When the live scraper last wrote this game. | 
**xg_status** | **character** | Whether this game&#39;s live xG is filled in: &#39;scored&#39;; &#39;disabled&#39;, when live xG scoring is switched off and the xG columns are null on purpose; or &#39;failed&#39;, when scoring was tried and did not finish, so the xG columns are null until the next change to the game is scored. Null for a game not scored since this field was added. | [optional] [Enum: [scored, disabled, failed]] 


