#' Create a new ShiftsPublic
#'
#' @description
#' ShiftsPublic Class
#'
#' @docType class
#' @title ShiftsPublic
#' @description ShiftsPublic Class
#' @format An \code{R6Class} generator object
#' @field season  integer [optional]
#' @field session  character [optional]
#' @field game_id  integer [optional]
#' @field api_id  integer [optional]
#' @field team  character [optional]
#' @field shift_count  integer [optional]
#' @field period  integer [optional]
#' @field start_time_seconds  integer [optional]
#' @field end_time_seconds  integer [optional]
#' @field duration_seconds  integer [optional]
#' @field goalie  integer [optional]
#' @field is_home  integer [optional]
#' @field is_away  integer [optional]
#' @field player_name The player's name, such as FILIP FORSBERG. character [optional]
#' @field eh_id The player's Evolving Hockey ID, such as FILIP.FORSBERG. character [optional]
#' @field game_date Date of the game, such as 2023-10-10. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ShiftsPublic <- R6::R6Class(
  "ShiftsPublic",
  public = list(
    `season` = NULL,
    `session` = NULL,
    `game_id` = NULL,
    `api_id` = NULL,
    `team` = NULL,
    `shift_count` = NULL,
    `period` = NULL,
    `start_time_seconds` = NULL,
    `end_time_seconds` = NULL,
    `duration_seconds` = NULL,
    `goalie` = NULL,
    `is_home` = NULL,
    `is_away` = NULL,
    `player_name` = NULL,
    `eh_id` = NULL,
    `game_date` = NULL,

    #' @description
    #' Initialize a new ShiftsPublic class.
    #'
    #' @param season season
    #' @param session session
    #' @param game_id game_id
    #' @param api_id api_id
    #' @param team team
    #' @param shift_count shift_count
    #' @param period period
    #' @param start_time_seconds start_time_seconds
    #' @param end_time_seconds end_time_seconds
    #' @param duration_seconds duration_seconds
    #' @param goalie goalie. Default to 0.
    #' @param is_home is_home
    #' @param is_away is_away
    #' @param player_name The player's name, such as FILIP FORSBERG.
    #' @param eh_id The player's Evolving Hockey ID, such as FILIP.FORSBERG.
    #' @param game_date Date of the game, such as 2023-10-10.
    #' @param ... Other optional arguments.
    initialize = function(`season` = NULL, `session` = NULL, `game_id` = NULL, `api_id` = NULL, `team` = NULL, `shift_count` = NULL, `period` = NULL, `start_time_seconds` = NULL, `end_time_seconds` = NULL, `duration_seconds` = NULL, `goalie` = 0, `is_home` = NULL, `is_away` = NULL, `player_name` = NULL, `eh_id` = NULL, `game_date` = NULL, ...) {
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
      if (!is.null(`api_id`)) {
        if (!(is.numeric(`api_id`) && length(`api_id`) == 1)) {
          stop(paste("Error! Invalid data for `api_id`. Must be an integer:", `api_id`))
        }
        self$`api_id` <- `api_id`
      }
      if (!is.null(`team`)) {
        if (!(is.character(`team`) && length(`team`) == 1)) {
          stop(paste("Error! Invalid data for `team`. Must be a string:", `team`))
        }
        self$`team` <- `team`
      }
      if (!is.null(`shift_count`)) {
        if (!(is.numeric(`shift_count`) && length(`shift_count`) == 1)) {
          stop(paste("Error! Invalid data for `shift_count`. Must be an integer:", `shift_count`))
        }
        self$`shift_count` <- `shift_count`
      }
      if (!is.null(`period`)) {
        if (!(is.numeric(`period`) && length(`period`) == 1)) {
          stop(paste("Error! Invalid data for `period`. Must be an integer:", `period`))
        }
        self$`period` <- `period`
      }
      if (!is.null(`start_time_seconds`)) {
        if (!(is.numeric(`start_time_seconds`) && length(`start_time_seconds`) == 1)) {
          stop(paste("Error! Invalid data for `start_time_seconds`. Must be an integer:", `start_time_seconds`))
        }
        self$`start_time_seconds` <- `start_time_seconds`
      }
      if (!is.null(`end_time_seconds`)) {
        if (!(is.numeric(`end_time_seconds`) && length(`end_time_seconds`) == 1)) {
          stop(paste("Error! Invalid data for `end_time_seconds`. Must be an integer:", `end_time_seconds`))
        }
        self$`end_time_seconds` <- `end_time_seconds`
      }
      if (!is.null(`duration_seconds`)) {
        if (!(is.numeric(`duration_seconds`) && length(`duration_seconds`) == 1)) {
          stop(paste("Error! Invalid data for `duration_seconds`. Must be an integer:", `duration_seconds`))
        }
        self$`duration_seconds` <- `duration_seconds`
      }
      if (!is.null(`goalie`)) {
        if (!(is.numeric(`goalie`) && length(`goalie`) == 1)) {
          stop(paste("Error! Invalid data for `goalie`. Must be an integer:", `goalie`))
        }
        self$`goalie` <- `goalie`
      }
      if (!is.null(`is_home`)) {
        if (!(is.numeric(`is_home`) && length(`is_home`) == 1)) {
          stop(paste("Error! Invalid data for `is_home`. Must be an integer:", `is_home`))
        }
        self$`is_home` <- `is_home`
      }
      if (!is.null(`is_away`)) {
        if (!(is.numeric(`is_away`) && length(`is_away`) == 1)) {
          stop(paste("Error! Invalid data for `is_away`. Must be an integer:", `is_away`))
        }
        self$`is_away` <- `is_away`
      }
      if (!is.null(`player_name`)) {
        if (!(is.character(`player_name`) && length(`player_name`) == 1)) {
          stop(paste("Error! Invalid data for `player_name`. Must be a string:", `player_name`))
        }
        self$`player_name` <- `player_name`
      }
      if (!is.null(`eh_id`)) {
        if (!(is.character(`eh_id`) && length(`eh_id`) == 1)) {
          stop(paste("Error! Invalid data for `eh_id`. Must be a string:", `eh_id`))
        }
        self$`eh_id` <- `eh_id`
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
    #' @return ShiftsPublic as a base R list.
    #' @examples
    #' # convert array of ShiftsPublic (x) to a data frame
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
    #' Convert ShiftsPublic to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ShiftsPublicObject <- list()
      if (!is.null(self$`season`)) {
        ShiftsPublicObject[["season"]] <-
          self$`season`
      }
      if (!is.null(self$`session`)) {
        ShiftsPublicObject[["session"]] <-
          self$`session`
      }
      if (!is.null(self$`game_id`)) {
        ShiftsPublicObject[["game_id"]] <-
          self$`game_id`
      }
      if (!is.null(self$`api_id`)) {
        ShiftsPublicObject[["api_id"]] <-
          self$`api_id`
      }
      if (!is.null(self$`team`)) {
        ShiftsPublicObject[["team"]] <-
          self$`team`
      }
      if (!is.null(self$`shift_count`)) {
        ShiftsPublicObject[["shift_count"]] <-
          self$`shift_count`
      }
      if (!is.null(self$`period`)) {
        ShiftsPublicObject[["period"]] <-
          self$`period`
      }
      if (!is.null(self$`start_time_seconds`)) {
        ShiftsPublicObject[["start_time_seconds"]] <-
          self$`start_time_seconds`
      }
      if (!is.null(self$`end_time_seconds`)) {
        ShiftsPublicObject[["end_time_seconds"]] <-
          self$`end_time_seconds`
      }
      if (!is.null(self$`duration_seconds`)) {
        ShiftsPublicObject[["duration_seconds"]] <-
          self$`duration_seconds`
      }
      if (!is.null(self$`goalie`)) {
        ShiftsPublicObject[["goalie"]] <-
          self$`goalie`
      }
      if (!is.null(self$`is_home`)) {
        ShiftsPublicObject[["is_home"]] <-
          self$`is_home`
      }
      if (!is.null(self$`is_away`)) {
        ShiftsPublicObject[["is_away"]] <-
          self$`is_away`
      }
      if (!is.null(self$`player_name`)) {
        ShiftsPublicObject[["player_name"]] <-
          self$`player_name`
      }
      if (!is.null(self$`eh_id`)) {
        ShiftsPublicObject[["eh_id"]] <-
          self$`eh_id`
      }
      if (!is.null(self$`game_date`)) {
        ShiftsPublicObject[["game_date"]] <-
          self$`game_date`
      }
      return(ShiftsPublicObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ShiftsPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of ShiftsPublic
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
      if (!is.null(this_object$`api_id`)) {
        self$`api_id` <- this_object$`api_id`
      }
      if (!is.null(this_object$`team`)) {
        self$`team` <- this_object$`team`
      }
      if (!is.null(this_object$`shift_count`)) {
        self$`shift_count` <- this_object$`shift_count`
      }
      if (!is.null(this_object$`period`)) {
        self$`period` <- this_object$`period`
      }
      if (!is.null(this_object$`start_time_seconds`)) {
        self$`start_time_seconds` <- this_object$`start_time_seconds`
      }
      if (!is.null(this_object$`end_time_seconds`)) {
        self$`end_time_seconds` <- this_object$`end_time_seconds`
      }
      if (!is.null(this_object$`duration_seconds`)) {
        self$`duration_seconds` <- this_object$`duration_seconds`
      }
      if (!is.null(this_object$`goalie`)) {
        self$`goalie` <- this_object$`goalie`
      }
      if (!is.null(this_object$`is_home`)) {
        self$`is_home` <- this_object$`is_home`
      }
      if (!is.null(this_object$`is_away`)) {
        self$`is_away` <- this_object$`is_away`
      }
      if (!is.null(this_object$`player_name`)) {
        self$`player_name` <- this_object$`player_name`
      }
      if (!is.null(this_object$`eh_id`)) {
        self$`eh_id` <- this_object$`eh_id`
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
    #' @return ShiftsPublic in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ShiftsPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of ShiftsPublic
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`season` <- this_object$`season`
      self$`session` <- this_object$`session`
      self$`game_id` <- this_object$`game_id`
      self$`api_id` <- this_object$`api_id`
      self$`team` <- this_object$`team`
      self$`shift_count` <- this_object$`shift_count`
      self$`period` <- this_object$`period`
      self$`start_time_seconds` <- this_object$`start_time_seconds`
      self$`end_time_seconds` <- this_object$`end_time_seconds`
      self$`duration_seconds` <- this_object$`duration_seconds`
      self$`goalie` <- this_object$`goalie`
      self$`is_home` <- this_object$`is_home`
      self$`is_away` <- this_object$`is_away`
      self$`player_name` <- this_object$`player_name`
      self$`eh_id` <- this_object$`eh_id`
      self$`game_date` <- this_object$`game_date`
      self
    },

    #' @description
    #' Validate JSON input with respect to ShiftsPublic and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ShiftsPublic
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
# ShiftsPublic$unlock()
#
## Below is an example to define the print function
# ShiftsPublic$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ShiftsPublic$lock()

