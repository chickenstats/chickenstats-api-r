#' Create a new ChangesPublic
#'
#' @description
#' ChangesPublic Class
#'
#' @docType class
#' @title ChangesPublic
#' @description ChangesPublic Class
#' @format An \code{R6Class} generator object
#' @field season  integer [optional]
#' @field session  character [optional]
#' @field game_id  integer [optional]
#' @field event_team  character [optional]
#' @field event  character [optional]
#' @field event_type  character [optional]
#' @field description  character [optional]
#' @field period  integer [optional]
#' @field period_seconds  integer [optional]
#' @field game_seconds  integer [optional]
#' @field change_on_count  integer [optional]
#' @field change_off_count  integer [optional]
#' @field change_on_api_id  character [optional]
#' @field change_off_api_id  character [optional]
#' @field change_on_forwards_count  integer [optional]
#' @field change_off_forwards_count  integer [optional]
#' @field change_on_forwards_api_id  character [optional]
#' @field change_off_forwards_api_id  character [optional]
#' @field change_on_defense_count  integer [optional]
#' @field change_off_defense_count  integer [optional]
#' @field change_on_defense_api_id  character [optional]
#' @field change_off_defense_api_id  character [optional]
#' @field change_on_goalie_count  integer [optional]
#' @field change_off_goalie_count  integer [optional]
#' @field change_on_goalie_api_id  character [optional]
#' @field change_off_goalie_api_id  character [optional]
#' @field is_home  integer [optional]
#' @field game_date Date of the game, such as 2023-10-10. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ChangesPublic <- R6::R6Class(
  "ChangesPublic",
  public = list(
    `season` = NULL,
    `session` = NULL,
    `game_id` = NULL,
    `event_team` = NULL,
    `event` = NULL,
    `event_type` = NULL,
    `description` = NULL,
    `period` = NULL,
    `period_seconds` = NULL,
    `game_seconds` = NULL,
    `change_on_count` = NULL,
    `change_off_count` = NULL,
    `change_on_api_id` = NULL,
    `change_off_api_id` = NULL,
    `change_on_forwards_count` = NULL,
    `change_off_forwards_count` = NULL,
    `change_on_forwards_api_id` = NULL,
    `change_off_forwards_api_id` = NULL,
    `change_on_defense_count` = NULL,
    `change_off_defense_count` = NULL,
    `change_on_defense_api_id` = NULL,
    `change_off_defense_api_id` = NULL,
    `change_on_goalie_count` = NULL,
    `change_off_goalie_count` = NULL,
    `change_on_goalie_api_id` = NULL,
    `change_off_goalie_api_id` = NULL,
    `is_home` = NULL,
    `game_date` = NULL,

    #' @description
    #' Initialize a new ChangesPublic class.
    #'
    #' @param season season
    #' @param session session
    #' @param game_id game_id
    #' @param event_team event_team
    #' @param event event
    #' @param event_type event_type
    #' @param description description
    #' @param period period
    #' @param period_seconds period_seconds
    #' @param game_seconds game_seconds
    #' @param change_on_count change_on_count
    #' @param change_off_count change_off_count
    #' @param change_on_api_id change_on_api_id
    #' @param change_off_api_id change_off_api_id
    #' @param change_on_forwards_count change_on_forwards_count
    #' @param change_off_forwards_count change_off_forwards_count
    #' @param change_on_forwards_api_id change_on_forwards_api_id
    #' @param change_off_forwards_api_id change_off_forwards_api_id
    #' @param change_on_defense_count change_on_defense_count
    #' @param change_off_defense_count change_off_defense_count
    #' @param change_on_defense_api_id change_on_defense_api_id
    #' @param change_off_defense_api_id change_off_defense_api_id
    #' @param change_on_goalie_count change_on_goalie_count
    #' @param change_off_goalie_count change_off_goalie_count
    #' @param change_on_goalie_api_id change_on_goalie_api_id
    #' @param change_off_goalie_api_id change_off_goalie_api_id
    #' @param is_home is_home
    #' @param game_date Date of the game, such as 2023-10-10.
    #' @param ... Other optional arguments.
    initialize = function(`season` = NULL, `session` = NULL, `game_id` = NULL, `event_team` = NULL, `event` = NULL, `event_type` = NULL, `description` = NULL, `period` = NULL, `period_seconds` = NULL, `game_seconds` = NULL, `change_on_count` = NULL, `change_off_count` = NULL, `change_on_api_id` = NULL, `change_off_api_id` = NULL, `change_on_forwards_count` = NULL, `change_off_forwards_count` = NULL, `change_on_forwards_api_id` = NULL, `change_off_forwards_api_id` = NULL, `change_on_defense_count` = NULL, `change_off_defense_count` = NULL, `change_on_defense_api_id` = NULL, `change_off_defense_api_id` = NULL, `change_on_goalie_count` = NULL, `change_off_goalie_count` = NULL, `change_on_goalie_api_id` = NULL, `change_off_goalie_api_id` = NULL, `is_home` = NULL, `game_date` = NULL, ...) {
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
      if (!is.null(`game_id`)) {
        if (!(is.numeric(`game_id`) && length(`game_id`) == 1)) {
          stop(paste("Error! Invalid data for `game_id`. Must be an integer:", `game_id`))
        }
        self$`game_id` <- `game_id`
      }
      if (!is.null(`event_team`)) {
        if (!(is.character(`event_team`) && length(`event_team`) == 1)) {
          stop(paste("Error! Invalid data for `event_team`. Must be a string:", `event_team`))
        }
        self$`event_team` <- `event_team`
      }
      if (!is.null(`event`)) {
        if (!(is.character(`event`) && length(`event`) == 1)) {
          stop(paste("Error! Invalid data for `event`. Must be a string:", `event`))
        }
        self$`event` <- `event`
      }
      if (!is.null(`event_type`)) {
        if (!(is.character(`event_type`) && length(`event_type`) == 1)) {
          stop(paste("Error! Invalid data for `event_type`. Must be a string:", `event_type`))
        }
        self$`event_type` <- `event_type`
      }
      if (!is.null(`description`)) {
        if (!(is.character(`description`) && length(`description`) == 1)) {
          stop(paste("Error! Invalid data for `description`. Must be a string:", `description`))
        }
        self$`description` <- `description`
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
      if (!is.null(`game_seconds`)) {
        if (!(is.numeric(`game_seconds`) && length(`game_seconds`) == 1)) {
          stop(paste("Error! Invalid data for `game_seconds`. Must be an integer:", `game_seconds`))
        }
        self$`game_seconds` <- `game_seconds`
      }
      if (!is.null(`change_on_count`)) {
        if (!(is.numeric(`change_on_count`) && length(`change_on_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_count`. Must be an integer:", `change_on_count`))
        }
        self$`change_on_count` <- `change_on_count`
      }
      if (!is.null(`change_off_count`)) {
        if (!(is.numeric(`change_off_count`) && length(`change_off_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_count`. Must be an integer:", `change_off_count`))
        }
        self$`change_off_count` <- `change_off_count`
      }
      if (!is.null(`change_on_api_id`)) {
        if (!(is.character(`change_on_api_id`) && length(`change_on_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_api_id`. Must be a string:", `change_on_api_id`))
        }
        self$`change_on_api_id` <- `change_on_api_id`
      }
      if (!is.null(`change_off_api_id`)) {
        if (!(is.character(`change_off_api_id`) && length(`change_off_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_api_id`. Must be a string:", `change_off_api_id`))
        }
        self$`change_off_api_id` <- `change_off_api_id`
      }
      if (!is.null(`change_on_forwards_count`)) {
        if (!(is.numeric(`change_on_forwards_count`) && length(`change_on_forwards_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_forwards_count`. Must be an integer:", `change_on_forwards_count`))
        }
        self$`change_on_forwards_count` <- `change_on_forwards_count`
      }
      if (!is.null(`change_off_forwards_count`)) {
        if (!(is.numeric(`change_off_forwards_count`) && length(`change_off_forwards_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_forwards_count`. Must be an integer:", `change_off_forwards_count`))
        }
        self$`change_off_forwards_count` <- `change_off_forwards_count`
      }
      if (!is.null(`change_on_forwards_api_id`)) {
        if (!(is.character(`change_on_forwards_api_id`) && length(`change_on_forwards_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_forwards_api_id`. Must be a string:", `change_on_forwards_api_id`))
        }
        self$`change_on_forwards_api_id` <- `change_on_forwards_api_id`
      }
      if (!is.null(`change_off_forwards_api_id`)) {
        if (!(is.character(`change_off_forwards_api_id`) && length(`change_off_forwards_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_forwards_api_id`. Must be a string:", `change_off_forwards_api_id`))
        }
        self$`change_off_forwards_api_id` <- `change_off_forwards_api_id`
      }
      if (!is.null(`change_on_defense_count`)) {
        if (!(is.numeric(`change_on_defense_count`) && length(`change_on_defense_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_defense_count`. Must be an integer:", `change_on_defense_count`))
        }
        self$`change_on_defense_count` <- `change_on_defense_count`
      }
      if (!is.null(`change_off_defense_count`)) {
        if (!(is.numeric(`change_off_defense_count`) && length(`change_off_defense_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_defense_count`. Must be an integer:", `change_off_defense_count`))
        }
        self$`change_off_defense_count` <- `change_off_defense_count`
      }
      if (!is.null(`change_on_defense_api_id`)) {
        if (!(is.character(`change_on_defense_api_id`) && length(`change_on_defense_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_defense_api_id`. Must be a string:", `change_on_defense_api_id`))
        }
        self$`change_on_defense_api_id` <- `change_on_defense_api_id`
      }
      if (!is.null(`change_off_defense_api_id`)) {
        if (!(is.character(`change_off_defense_api_id`) && length(`change_off_defense_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_defense_api_id`. Must be a string:", `change_off_defense_api_id`))
        }
        self$`change_off_defense_api_id` <- `change_off_defense_api_id`
      }
      if (!is.null(`change_on_goalie_count`)) {
        if (!(is.numeric(`change_on_goalie_count`) && length(`change_on_goalie_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_goalie_count`. Must be an integer:", `change_on_goalie_count`))
        }
        self$`change_on_goalie_count` <- `change_on_goalie_count`
      }
      if (!is.null(`change_off_goalie_count`)) {
        if (!(is.numeric(`change_off_goalie_count`) && length(`change_off_goalie_count`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_goalie_count`. Must be an integer:", `change_off_goalie_count`))
        }
        self$`change_off_goalie_count` <- `change_off_goalie_count`
      }
      if (!is.null(`change_on_goalie_api_id`)) {
        if (!(is.character(`change_on_goalie_api_id`) && length(`change_on_goalie_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_on_goalie_api_id`. Must be a string:", `change_on_goalie_api_id`))
        }
        self$`change_on_goalie_api_id` <- `change_on_goalie_api_id`
      }
      if (!is.null(`change_off_goalie_api_id`)) {
        if (!(is.character(`change_off_goalie_api_id`) && length(`change_off_goalie_api_id`) == 1)) {
          stop(paste("Error! Invalid data for `change_off_goalie_api_id`. Must be a string:", `change_off_goalie_api_id`))
        }
        self$`change_off_goalie_api_id` <- `change_off_goalie_api_id`
      }
      if (!is.null(`is_home`)) {
        if (!(is.numeric(`is_home`) && length(`is_home`) == 1)) {
          stop(paste("Error! Invalid data for `is_home`. Must be an integer:", `is_home`))
        }
        self$`is_home` <- `is_home`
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
    #' @return ChangesPublic as a base R list.
    #' @examples
    #' # convert array of ChangesPublic (x) to a data frame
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
    #' Convert ChangesPublic to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ChangesPublicObject <- list()
      if (!is.null(self$`season`)) {
        ChangesPublicObject[["season"]] <-
          self$`season`
      }
      if (!is.null(self$`session`)) {
        ChangesPublicObject[["session"]] <-
          self$`session`
      }
      if (!is.null(self$`game_id`)) {
        ChangesPublicObject[["game_id"]] <-
          self$`game_id`
      }
      if (!is.null(self$`event_team`)) {
        ChangesPublicObject[["event_team"]] <-
          self$`event_team`
      }
      if (!is.null(self$`event`)) {
        ChangesPublicObject[["event"]] <-
          self$`event`
      }
      if (!is.null(self$`event_type`)) {
        ChangesPublicObject[["event_type"]] <-
          self$`event_type`
      }
      if (!is.null(self$`description`)) {
        ChangesPublicObject[["description"]] <-
          self$`description`
      }
      if (!is.null(self$`period`)) {
        ChangesPublicObject[["period"]] <-
          self$`period`
      }
      if (!is.null(self$`period_seconds`)) {
        ChangesPublicObject[["period_seconds"]] <-
          self$`period_seconds`
      }
      if (!is.null(self$`game_seconds`)) {
        ChangesPublicObject[["game_seconds"]] <-
          self$`game_seconds`
      }
      if (!is.null(self$`change_on_count`)) {
        ChangesPublicObject[["change_on_count"]] <-
          self$`change_on_count`
      }
      if (!is.null(self$`change_off_count`)) {
        ChangesPublicObject[["change_off_count"]] <-
          self$`change_off_count`
      }
      if (!is.null(self$`change_on_api_id`)) {
        ChangesPublicObject[["change_on_api_id"]] <-
          self$`change_on_api_id`
      }
      if (!is.null(self$`change_off_api_id`)) {
        ChangesPublicObject[["change_off_api_id"]] <-
          self$`change_off_api_id`
      }
      if (!is.null(self$`change_on_forwards_count`)) {
        ChangesPublicObject[["change_on_forwards_count"]] <-
          self$`change_on_forwards_count`
      }
      if (!is.null(self$`change_off_forwards_count`)) {
        ChangesPublicObject[["change_off_forwards_count"]] <-
          self$`change_off_forwards_count`
      }
      if (!is.null(self$`change_on_forwards_api_id`)) {
        ChangesPublicObject[["change_on_forwards_api_id"]] <-
          self$`change_on_forwards_api_id`
      }
      if (!is.null(self$`change_off_forwards_api_id`)) {
        ChangesPublicObject[["change_off_forwards_api_id"]] <-
          self$`change_off_forwards_api_id`
      }
      if (!is.null(self$`change_on_defense_count`)) {
        ChangesPublicObject[["change_on_defense_count"]] <-
          self$`change_on_defense_count`
      }
      if (!is.null(self$`change_off_defense_count`)) {
        ChangesPublicObject[["change_off_defense_count"]] <-
          self$`change_off_defense_count`
      }
      if (!is.null(self$`change_on_defense_api_id`)) {
        ChangesPublicObject[["change_on_defense_api_id"]] <-
          self$`change_on_defense_api_id`
      }
      if (!is.null(self$`change_off_defense_api_id`)) {
        ChangesPublicObject[["change_off_defense_api_id"]] <-
          self$`change_off_defense_api_id`
      }
      if (!is.null(self$`change_on_goalie_count`)) {
        ChangesPublicObject[["change_on_goalie_count"]] <-
          self$`change_on_goalie_count`
      }
      if (!is.null(self$`change_off_goalie_count`)) {
        ChangesPublicObject[["change_off_goalie_count"]] <-
          self$`change_off_goalie_count`
      }
      if (!is.null(self$`change_on_goalie_api_id`)) {
        ChangesPublicObject[["change_on_goalie_api_id"]] <-
          self$`change_on_goalie_api_id`
      }
      if (!is.null(self$`change_off_goalie_api_id`)) {
        ChangesPublicObject[["change_off_goalie_api_id"]] <-
          self$`change_off_goalie_api_id`
      }
      if (!is.null(self$`is_home`)) {
        ChangesPublicObject[["is_home"]] <-
          self$`is_home`
      }
      if (!is.null(self$`game_date`)) {
        ChangesPublicObject[["game_date"]] <-
          self$`game_date`
      }
      return(ChangesPublicObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ChangesPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChangesPublic
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`season`)) {
        self$`season` <- this_object$`season`
      }
      if (!is.null(this_object$`session`)) {
        self$`session` <- this_object$`session`
      }
      if (!is.null(this_object$`game_id`)) {
        self$`game_id` <- this_object$`game_id`
      }
      if (!is.null(this_object$`event_team`)) {
        self$`event_team` <- this_object$`event_team`
      }
      if (!is.null(this_object$`event`)) {
        self$`event` <- this_object$`event`
      }
      if (!is.null(this_object$`event_type`)) {
        self$`event_type` <- this_object$`event_type`
      }
      if (!is.null(this_object$`description`)) {
        self$`description` <- this_object$`description`
      }
      if (!is.null(this_object$`period`)) {
        self$`period` <- this_object$`period`
      }
      if (!is.null(this_object$`period_seconds`)) {
        self$`period_seconds` <- this_object$`period_seconds`
      }
      if (!is.null(this_object$`game_seconds`)) {
        self$`game_seconds` <- this_object$`game_seconds`
      }
      if (!is.null(this_object$`change_on_count`)) {
        self$`change_on_count` <- this_object$`change_on_count`
      }
      if (!is.null(this_object$`change_off_count`)) {
        self$`change_off_count` <- this_object$`change_off_count`
      }
      if (!is.null(this_object$`change_on_api_id`)) {
        self$`change_on_api_id` <- this_object$`change_on_api_id`
      }
      if (!is.null(this_object$`change_off_api_id`)) {
        self$`change_off_api_id` <- this_object$`change_off_api_id`
      }
      if (!is.null(this_object$`change_on_forwards_count`)) {
        self$`change_on_forwards_count` <- this_object$`change_on_forwards_count`
      }
      if (!is.null(this_object$`change_off_forwards_count`)) {
        self$`change_off_forwards_count` <- this_object$`change_off_forwards_count`
      }
      if (!is.null(this_object$`change_on_forwards_api_id`)) {
        self$`change_on_forwards_api_id` <- this_object$`change_on_forwards_api_id`
      }
      if (!is.null(this_object$`change_off_forwards_api_id`)) {
        self$`change_off_forwards_api_id` <- this_object$`change_off_forwards_api_id`
      }
      if (!is.null(this_object$`change_on_defense_count`)) {
        self$`change_on_defense_count` <- this_object$`change_on_defense_count`
      }
      if (!is.null(this_object$`change_off_defense_count`)) {
        self$`change_off_defense_count` <- this_object$`change_off_defense_count`
      }
      if (!is.null(this_object$`change_on_defense_api_id`)) {
        self$`change_on_defense_api_id` <- this_object$`change_on_defense_api_id`
      }
      if (!is.null(this_object$`change_off_defense_api_id`)) {
        self$`change_off_defense_api_id` <- this_object$`change_off_defense_api_id`
      }
      if (!is.null(this_object$`change_on_goalie_count`)) {
        self$`change_on_goalie_count` <- this_object$`change_on_goalie_count`
      }
      if (!is.null(this_object$`change_off_goalie_count`)) {
        self$`change_off_goalie_count` <- this_object$`change_off_goalie_count`
      }
      if (!is.null(this_object$`change_on_goalie_api_id`)) {
        self$`change_on_goalie_api_id` <- this_object$`change_on_goalie_api_id`
      }
      if (!is.null(this_object$`change_off_goalie_api_id`)) {
        self$`change_off_goalie_api_id` <- this_object$`change_off_goalie_api_id`
      }
      if (!is.null(this_object$`is_home`)) {
        self$`is_home` <- this_object$`is_home`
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
    #' @return ChangesPublic in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ChangesPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of ChangesPublic
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`season` <- this_object$`season`
      self$`session` <- this_object$`session`
      self$`game_id` <- this_object$`game_id`
      self$`event_team` <- this_object$`event_team`
      self$`event` <- this_object$`event`
      self$`event_type` <- this_object$`event_type`
      self$`description` <- this_object$`description`
      self$`period` <- this_object$`period`
      self$`period_seconds` <- this_object$`period_seconds`
      self$`game_seconds` <- this_object$`game_seconds`
      self$`change_on_count` <- this_object$`change_on_count`
      self$`change_off_count` <- this_object$`change_off_count`
      self$`change_on_api_id` <- this_object$`change_on_api_id`
      self$`change_off_api_id` <- this_object$`change_off_api_id`
      self$`change_on_forwards_count` <- this_object$`change_on_forwards_count`
      self$`change_off_forwards_count` <- this_object$`change_off_forwards_count`
      self$`change_on_forwards_api_id` <- this_object$`change_on_forwards_api_id`
      self$`change_off_forwards_api_id` <- this_object$`change_off_forwards_api_id`
      self$`change_on_defense_count` <- this_object$`change_on_defense_count`
      self$`change_off_defense_count` <- this_object$`change_off_defense_count`
      self$`change_on_defense_api_id` <- this_object$`change_on_defense_api_id`
      self$`change_off_defense_api_id` <- this_object$`change_off_defense_api_id`
      self$`change_on_goalie_count` <- this_object$`change_on_goalie_count`
      self$`change_off_goalie_count` <- this_object$`change_off_goalie_count`
      self$`change_on_goalie_api_id` <- this_object$`change_on_goalie_api_id`
      self$`change_off_goalie_api_id` <- this_object$`change_off_goalie_api_id`
      self$`is_home` <- this_object$`is_home`
      self$`game_date` <- this_object$`game_date`
      self
    },

    #' @description
    #' Validate JSON input with respect to ChangesPublic and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ChangesPublic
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
# ChangesPublic$unlock()
#
## Below is an example to define the print function
# ChangesPublic$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ChangesPublic$lock()

