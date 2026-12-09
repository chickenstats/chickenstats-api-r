#' Create a new PredGoalRow
#'
#' @description
#' PredGoalRow Class
#'
#' @docType class
#' @title PredGoalRow
#' @description PredGoalRow Class
#' @format An \code{R6Class} generator object
#' @field game_id  integer [optional]
#' @field event_idx  integer [optional]
#' @field season  integer [optional]
#' @field session  character [optional]
#' @field event  character [optional]
#' @field period  integer [optional]
#' @field period_seconds  integer [optional]
#' @field player_1_api_id  integer [optional]
#' @field base_xg Expected goals from where the shot was taken and what kind of shot it was. Null for anything but a shot, miss or goal, or before the game is scored. numeric [optional]
#' @field context_xg Expected goals from base_xg's inputs plus what led up to the shot. numeric [optional]
#' @field pred_goal Expected goals from context_xg's inputs plus who took the shot and who faced it. numeric [optional]
#' @field player_1 Name of the player in player_1_api_id. character [optional]
#' @field game_date Date of the game, such as 2023-10-10. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
PredGoalRow <- R6::R6Class(
  "PredGoalRow",
  public = list(
    `game_id` = NULL,
    `event_idx` = NULL,
    `season` = NULL,
    `session` = NULL,
    `event` = NULL,
    `period` = NULL,
    `period_seconds` = NULL,
    `player_1_api_id` = NULL,
    `base_xg` = NULL,
    `context_xg` = NULL,
    `pred_goal` = NULL,
    `player_1` = NULL,
    `game_date` = NULL,

    #' @description
    #' Initialize a new PredGoalRow class.
    #'
    #' @param game_id game_id
    #' @param event_idx event_idx
    #' @param season season
    #' @param session session
    #' @param event event
    #' @param period period
    #' @param period_seconds period_seconds
    #' @param player_1_api_id player_1_api_id
    #' @param base_xg Expected goals from where the shot was taken and what kind of shot it was. Null for anything but a shot, miss or goal, or before the game is scored.
    #' @param context_xg Expected goals from base_xg's inputs plus what led up to the shot.
    #' @param pred_goal Expected goals from context_xg's inputs plus who took the shot and who faced it.
    #' @param player_1 Name of the player in player_1_api_id.
    #' @param game_date Date of the game, such as 2023-10-10.
    #' @param ... Other optional arguments.
    initialize = function(`game_id` = NULL, `event_idx` = NULL, `season` = NULL, `session` = NULL, `event` = NULL, `period` = NULL, `period_seconds` = NULL, `player_1_api_id` = NULL, `base_xg` = NULL, `context_xg` = NULL, `pred_goal` = NULL, `player_1` = NULL, `game_date` = NULL, ...) {
      if (!is.null(`game_id`)) {
        if (!(is.numeric(`game_id`) && length(`game_id`) == 1)) {
          stop(paste("Error! Invalid data for `game_id`. Must be an integer:", `game_id`))
        }
        self$`game_id` <- `game_id`
      }
      if (!is.null(`event_idx`)) {
        if (!(is.numeric(`event_idx`) && length(`event_idx`) == 1)) {
          stop(paste("Error! Invalid data for `event_idx`. Must be an integer:", `event_idx`))
        }
        self$`event_idx` <- `event_idx`
      }
      if (!is.null(`season`)) {
        if (!(is.numeric(`season`) && length(`season`) == 1)) {
          stop(paste("Error! Invalid data for `season`. Must be an integer:", `season`))
        }
        self$`season` <- `season`
      }
      if (!is.null(`session`)) {
        if (!(is.character(`session`) && length(`session`) == 1)) {
          stop(paste("Error! Invalid data for `session`. Must be a string:", `session`))
        }
        self$`session` <- `session`
      }
      if (!is.null(`event`)) {
        if (!(is.character(`event`) && length(`event`) == 1)) {
          stop(paste("Error! Invalid data for `event`. Must be a string:", `event`))
        }
        self$`event` <- `event`
      }
      if (!is.null(`period`)) {
        if (!(is.numeric(`period`) && length(`period`) == 1)) {
          stop(paste("Error! Invalid data for `period`. Must be an integer:", `period`))
        }
        self$`period` <- `period`
      }
      if (!is.null(`period_seconds`)) {
        if (!(is.numeric(`period_seconds`) && length(`period_seconds`) == 1)) {
          stop(paste("Error! Invalid data for `period_seconds`. Must be an integer:", `period_seconds`))
        }
        self$`period_seconds` <- `period_seconds`
      }
      if (!is.null(`player_1_api_id`)) {
        if (!(is.numeric(`player_1_api_id`) && length(`player_1_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `player_1_api_id`. Must be an integer:", `player_1_api_id`))
        }
        self$`player_1_api_id` <- `player_1_api_id`
      }
      if (!is.null(`base_xg`)) {
        self$`base_xg` <- `base_xg`
      }
      if (!is.null(`context_xg`)) {
        self$`context_xg` <- `context_xg`
      }
      if (!is.null(`pred_goal`)) {
        self$`pred_goal` <- `pred_goal`
      }
      if (!is.null(`player_1`)) {
        if (!(is.character(`player_1`) && length(`player_1`) == 1)) {
          stop(paste("Error! Invalid data for `player_1`. Must be a string:", `player_1`))
        }
        self$`player_1` <- `player_1`
      }
      if (!is.null(`game_date`)) {
        if (!(is.character(`game_date`) && length(`game_date`) == 1)) {
          stop(paste("Error! Invalid data for `game_date`. Must be a string:", `game_date`))
        }
        self$`game_date` <- `game_date`
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert to a List
    #'
    #' Convert the R6 object to a list to work more easily with other tooling.
    #'
    #' @return PredGoalRow as a base R list.
    #' @examples
    #' # convert array of PredGoalRow (x) to a data frame
    #' \dontrun{
    #' library(purrr)
    #' library(tibble)
    #' df <- x |> map(\(y)y$toList()) |> map(as_tibble) |> list_rbind()
    #' df
    #' }
    toList = function() {
      return(self$toSimpleType())
    },

    #' @description
    #' Convert PredGoalRow to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      PredGoalRowObject <- list()
      if (!is.null(self$`game_id`)) {
        PredGoalRowObject[["game_id"]] <-
          self$`game_id`
      }
      if (!is.null(self$`event_idx`)) {
        PredGoalRowObject[["event_idx"]] <-
          self$`event_idx`
      }
      if (!is.null(self$`season`)) {
        PredGoalRowObject[["season"]] <-
          self$`season`
      }
      if (!is.null(self$`session`)) {
        PredGoalRowObject[["session"]] <-
          self$`session`
      }
      if (!is.null(self$`event`)) {
        PredGoalRowObject[["event"]] <-
          self$`event`
      }
      if (!is.null(self$`period`)) {
        PredGoalRowObject[["period"]] <-
          self$`period`
      }
      if (!is.null(self$`period_seconds`)) {
        PredGoalRowObject[["period_seconds"]] <-
          self$`period_seconds`
      }
      if (!is.null(self$`player_1_api_id`)) {
        PredGoalRowObject[["player_1_api_id"]] <-
          self$`player_1_api_id`
      }
      if (!is.null(self$`base_xg`)) {
        PredGoalRowObject[["base_xg"]] <-
          self$`base_xg`
      }
      if (!is.null(self$`context_xg`)) {
        PredGoalRowObject[["context_xg"]] <-
          self$`context_xg`
      }
      if (!is.null(self$`pred_goal`)) {
        PredGoalRowObject[["pred_goal"]] <-
          self$`pred_goal`
      }
      if (!is.null(self$`player_1`)) {
        PredGoalRowObject[["player_1"]] <-
          self$`player_1`
      }
      if (!is.null(self$`game_date`)) {
        PredGoalRowObject[["game_date"]] <-
          self$`game_date`
      }
      return(PredGoalRowObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of PredGoalRow
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredGoalRow
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`game_id`)) {
        self$`game_id` <- this_object$`game_id`
      }
      if (!is.null(this_object$`event_idx`)) {
        self$`event_idx` <- this_object$`event_idx`
      }
      if (!is.null(this_object$`season`)) {
        self$`season` <- this_object$`season`
      }
      if (!is.null(this_object$`session`)) {
        self$`session` <- this_object$`session`
      }
      if (!is.null(this_object$`event`)) {
        self$`event` <- this_object$`event`
      }
      if (!is.null(this_object$`period`)) {
        self$`period` <- this_object$`period`
      }
      if (!is.null(this_object$`period_seconds`)) {
        self$`period_seconds` <- this_object$`period_seconds`
      }
      if (!is.null(this_object$`player_1_api_id`)) {
        self$`player_1_api_id` <- this_object$`player_1_api_id`
      }
      if (!is.null(this_object$`base_xg`)) {
        self$`base_xg` <- this_object$`base_xg`
      }
      if (!is.null(this_object$`context_xg`)) {
        self$`context_xg` <- this_object$`context_xg`
      }
      if (!is.null(this_object$`pred_goal`)) {
        self$`pred_goal` <- this_object$`pred_goal`
      }
      if (!is.null(this_object$`player_1`)) {
        self$`player_1` <- this_object$`player_1`
      }
      if (!is.null(this_object$`game_date`)) {
        self$`game_date` <- this_object$`game_date`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return PredGoalRow in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of PredGoalRow
    #'
    #' @param input_json the JSON input
    #' @return the instance of PredGoalRow
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`game_id` <- this_object$`game_id`
      self$`event_idx` <- this_object$`event_idx`
      self$`season` <- this_object$`season`
      self$`session` <- this_object$`session`
      self$`event` <- this_object$`event`
      self$`period` <- this_object$`period`
      self$`period_seconds` <- this_object$`period_seconds`
      self$`player_1_api_id` <- this_object$`player_1_api_id`
      self$`base_xg` <- this_object$`base_xg`
      self$`context_xg` <- this_object$`context_xg`
      self$`pred_goal` <- this_object$`pred_goal`
      self$`player_1` <- this_object$`player_1`
      self$`game_date` <- this_object$`game_date`
      self
    },

    #' @description
    #' Validate JSON input with respect to PredGoalRow and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of PredGoalRow
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      invalid_fields
    },

    #' @description
    #' Print the object
    print = function() {
      print(jsonlite::prettify(self$toJSONString()))
      invisible(self)
    }
  ),
  # Lock the class to prevent modifications to the method or field
  lock_class = TRUE
)
## Uncomment below to unlock the class to allow modifications of the method or field
# PredGoalRow$unlock()
#
## Below is an example to define the print function
# PredGoalRow$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# PredGoalRow$lock()

