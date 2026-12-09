#' Create a new RosterPublic
#'
#' @description
#' RosterPublic Class
#'
#' @docType class
#' @title RosterPublic
#' @description RosterPublic Class
#' @format An \code{R6Class} generator object
#' @field season  integer [optional]
#' @field session  character [optional]
#' @field game_id  integer [optional]
#' @field api_id  integer [optional]
#' @field team  character [optional]
#' @field jersey  integer [optional]
#' @field position  character [optional]
#' @field starter  integer [optional]
#' @field rookie 1 for a rookie. integer [optional]
#' @field captain 1 for the captain. integer [optional]
#' @field alternate_captain 1 for an alternate captain. integer [optional]
#' @field status  character [optional]
#' @field active 1 for a player on the active roster. integer [optional]
#' @field player_name The player's name, such as FILIP FORSBERG. character [optional]
#' @field eh_id The player's Evolving Hockey ID, such as FILIP.FORSBERG. character [optional]
#' @field game_date Date of the game, such as 2023-10-10. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
RosterPublic <- R6::R6Class(
  "RosterPublic",
  public = list(
    `season` = NULL,
    `session` = NULL,
    `game_id` = NULL,
    `api_id` = NULL,
    `team` = NULL,
    `jersey` = NULL,
    `position` = NULL,
    `starter` = NULL,
    `rookie` = NULL,
    `captain` = NULL,
    `alternate_captain` = NULL,
    `status` = NULL,
    `active` = NULL,
    `player_name` = NULL,
    `eh_id` = NULL,
    `game_date` = NULL,

    #' @description
    #' Initialize a new RosterPublic class.
    #'
    #' @param season season
    #' @param session session
    #' @param game_id game_id
    #' @param api_id api_id
    #' @param team team
    #' @param jersey jersey
    #' @param position position
    #' @param starter starter
    #' @param rookie 1 for a rookie.
    #' @param captain 1 for the captain.
    #' @param alternate_captain 1 for an alternate captain.
    #' @param status status
    #' @param active 1 for a player on the active roster.
    #' @param player_name The player's name, such as FILIP FORSBERG.
    #' @param eh_id The player's Evolving Hockey ID, such as FILIP.FORSBERG.
    #' @param game_date Date of the game, such as 2023-10-10.
    #' @param ... Other optional arguments.
    initialize = function(`season` = NULL, `session` = NULL, `game_id` = NULL, `api_id` = NULL, `team` = NULL, `jersey` = NULL, `position` = NULL, `starter` = NULL, `rookie` = NULL, `captain` = NULL, `alternate_captain` = NULL, `status` = NULL, `active` = NULL, `player_name` = NULL, `eh_id` = NULL, `game_date` = NULL, ...) {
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
      if (!is.null(`jersey`)) {
        if (!(is.numeric(`jersey`) && length(`jersey`) == 1)) {
          stop(paste("Error! Invalid data for `jersey`. Must be an integer:", `jersey`))
        }
        self$`jersey` <- `jersey`
      }
      if (!is.null(`position`)) {
        if (!(is.character(`position`) && length(`position`) == 1)) {
          stop(paste("Error! Invalid data for `position`. Must be a string:", `position`))
        }
        self$`position` <- `position`
      }
      if (!is.null(`starter`)) {
        if (!(is.numeric(`starter`) && length(`starter`) == 1)) {
          stop(paste("Error! Invalid data for `starter`. Must be an integer:", `starter`))
        }
        self$`starter` <- `starter`
      }
      if (!is.null(`rookie`)) {
        if (!(is.numeric(`rookie`) && length(`rookie`) == 1)) {
          stop(paste("Error! Invalid data for `rookie`. Must be an integer:", `rookie`))
        }
        self$`rookie` <- `rookie`
      }
      if (!is.null(`captain`)) {
        if (!(is.numeric(`captain`) && length(`captain`) == 1)) {
          stop(paste("Error! Invalid data for `captain`. Must be an integer:", `captain`))
        }
        self$`captain` <- `captain`
      }
      if (!is.null(`alternate_captain`)) {
        if (!(is.numeric(`alternate_captain`) && length(`alternate_captain`) == 1)) {
          stop(paste("Error! Invalid data for `alternate_captain`. Must be an integer:", `alternate_captain`))
        }
        self$`alternate_captain` <- `alternate_captain`
      }
      if (!is.null(`status`)) {
        if (!(is.character(`status`) && length(`status`) == 1)) {
          stop(paste("Error! Invalid data for `status`. Must be a string:", `status`))
        }
        self$`status` <- `status`
      }
      if (!is.null(`active`)) {
        if (!(is.numeric(`active`) && length(`active`) == 1)) {
          stop(paste("Error! Invalid data for `active`. Must be an integer:", `active`))
        }
        self$`active` <- `active`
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
    #' @return RosterPublic as a base R list.
    #' @examples
    #' # convert array of RosterPublic (x) to a data frame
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
    #' Convert RosterPublic to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      RosterPublicObject <- list()
      if (!is.null(self$`season`)) {
        RosterPublicObject[["season"]] <-
          self$`season`
      }
      if (!is.null(self$`session`)) {
        RosterPublicObject[["session"]] <-
          self$`session`
      }
      if (!is.null(self$`game_id`)) {
        RosterPublicObject[["game_id"]] <-
          self$`game_id`
      }
      if (!is.null(self$`api_id`)) {
        RosterPublicObject[["api_id"]] <-
          self$`api_id`
      }
      if (!is.null(self$`team`)) {
        RosterPublicObject[["team"]] <-
          self$`team`
      }
      if (!is.null(self$`jersey`)) {
        RosterPublicObject[["jersey"]] <-
          self$`jersey`
      }
      if (!is.null(self$`position`)) {
        RosterPublicObject[["position"]] <-
          self$`position`
      }
      if (!is.null(self$`starter`)) {
        RosterPublicObject[["starter"]] <-
          self$`starter`
      }
      if (!is.null(self$`rookie`)) {
        RosterPublicObject[["rookie"]] <-
          self$`rookie`
      }
      if (!is.null(self$`captain`)) {
        RosterPublicObject[["captain"]] <-
          self$`captain`
      }
      if (!is.null(self$`alternate_captain`)) {
        RosterPublicObject[["alternate_captain"]] <-
          self$`alternate_captain`
      }
      if (!is.null(self$`status`)) {
        RosterPublicObject[["status"]] <-
          self$`status`
      }
      if (!is.null(self$`active`)) {
        RosterPublicObject[["active"]] <-
          self$`active`
      }
      if (!is.null(self$`player_name`)) {
        RosterPublicObject[["player_name"]] <-
          self$`player_name`
      }
      if (!is.null(self$`eh_id`)) {
        RosterPublicObject[["eh_id"]] <-
          self$`eh_id`
      }
      if (!is.null(self$`game_date`)) {
        RosterPublicObject[["game_date"]] <-
          self$`game_date`
      }
      return(RosterPublicObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of RosterPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of RosterPublic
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
      if (!is.null(this_object$`jersey`)) {
        self$`jersey` <- this_object$`jersey`
      }
      if (!is.null(this_object$`position`)) {
        self$`position` <- this_object$`position`
      }
      if (!is.null(this_object$`starter`)) {
        self$`starter` <- this_object$`starter`
      }
      if (!is.null(this_object$`rookie`)) {
        self$`rookie` <- this_object$`rookie`
      }
      if (!is.null(this_object$`captain`)) {
        self$`captain` <- this_object$`captain`
      }
      if (!is.null(this_object$`alternate_captain`)) {
        self$`alternate_captain` <- this_object$`alternate_captain`
      }
      if (!is.null(this_object$`status`)) {
        self$`status` <- this_object$`status`
      }
      if (!is.null(this_object$`active`)) {
        self$`active` <- this_object$`active`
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
    #' @return RosterPublic in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of RosterPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of RosterPublic
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`season` <- this_object$`season`
      self$`session` <- this_object$`session`
      self$`game_id` <- this_object$`game_id`
      self$`api_id` <- this_object$`api_id`
      self$`team` <- this_object$`team`
      self$`jersey` <- this_object$`jersey`
      self$`position` <- this_object$`position`
      self$`starter` <- this_object$`starter`
      self$`rookie` <- this_object$`rookie`
      self$`captain` <- this_object$`captain`
      self$`alternate_captain` <- this_object$`alternate_captain`
      self$`status` <- this_object$`status`
      self$`active` <- this_object$`active`
      self$`player_name` <- this_object$`player_name`
      self$`eh_id` <- this_object$`eh_id`
      self$`game_date` <- this_object$`game_date`
      self
    },

    #' @description
    #' Validate JSON input with respect to RosterPublic and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of RosterPublic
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
# RosterPublic$unlock()
#
## Below is an example to define the print function
# RosterPublic$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# RosterPublic$lock()

