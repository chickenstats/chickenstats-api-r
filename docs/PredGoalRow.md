# chickenstats.api::PredGoalRow


## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**game_id** | **integer** |  | [optional] 
**event_idx** | **integer** |  | [optional] 
**season** | **integer** |  | [optional] 
**session** | **character** |  | [optional] 
**event** | **character** |  | [optional] 
**period** | **integer** |  | [optional] 
**period_seconds** | **integer** |  | [optional] 
**player_1_api_id** | **integer** |  | [optional] 
**base_xg** | **numeric** | Expected goals from where the shot was taken and what kind of shot it was. Null for anything but a shot, miss or goal, or before the game is scored. | [optional] 
**context_xg** | **numeric** | Expected goals from base_xg&#39;s inputs plus what led up to the shot. | [optional] 
**pred_goal** | **numeric** | Expected goals from context_xg&#39;s inputs plus who took the shot and who faced it. | [optional] 
**player_1** | **character** | Name of the player in player_1_api_id. | [optional] 
**game_date** | **character** | Date of the game, such as 2023-10-10. | [optional] 


