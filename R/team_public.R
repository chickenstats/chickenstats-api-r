#' Create a new TeamPublic
#'
#' @description
#' TeamPublic Class
#'
#' @docType class
#' @title TeamPublic
#' @description TeamPublic Class
#' @format An \code{R6Class} generator object
#' @field code Three-letter team code, such as NSH. character
#' @field team_name Full team name, such as Nashville Predators. character [optional]
#' @field division Division, such as Central. character [optional]
#' @field conference Conference, such as Western. character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
TeamPublic <- R6::R6Class(
  "TeamPublic",
  public = list(
    `code` = NULL,
    `team_name` = NULL,
    `division` = NULL,
    `conference` = NULL,

    #' @description
    #' Initialize a new TeamPublic class.
    #'
    #' @param code Three-letter team code, such as NSH.
    #' @param team_name Full team name, such as Nashville Predators.
    #' @param division Division, such as Central.
    #' @param conference Conference, such as Western.
    #' @param ... Other optional arguments.
    initialize = function(`code`, `team_name` = NULL, `division` = NULL, `conference` = NULL, ...) {
      if (!missing(`code`)) {
        if (!(is.character(`code`) && length(`code`) == 1)) {
          stop(paste("Error! Invalid data for `code`. Must be a string:", `code`))
        }
        self$`code` <- `code`
      }
      if (!is.null(`team_name`)) {
        if (!(is.character(`team_name`) && length(`team_name`) == 1)) {
          stop(paste("Error! Invalid data for `team_name`. Must be a string:", `team_name`))
        }
        self$`team_name` <- `team_name`
      }
      if (!is.null(`division`)) {
        if (!(is.character(`division`) && length(`division`) == 1)) {
          stop(paste("Error! Invalid data for `division`. Must be a string:", `division`))
        }
        self$`division` <- `division`
      }
      if (!is.null(`conference`)) {
        if (!(is.character(`conference`) && length(`conference`) == 1)) {
          stop(paste("Error! Invalid data for `conference`. Must be a string:", `conference`))
        }
        self$`conference` <- `conference`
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
    #' @return TeamPublic as a base R list.
    #' @examples
    #' # convert array of TeamPublic (x) to a data frame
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
    #' Convert TeamPublic to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      TeamPublicObject <- list()
      if (!is.null(self$`code`)) {
        TeamPublicObject[["code"]] <-
          self$`code`
      }
      if (!is.null(self$`team_name`)) {
        TeamPublicObject[["team_name"]] <-
          self$`team_name`
      }
      if (!is.null(self$`division`)) {
        TeamPublicObject[["division"]] <-
          self$`division`
      }
      if (!is.null(self$`conference`)) {
        TeamPublicObject[["conference"]] <-
          self$`conference`
      }
      return(TeamPublicObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of TeamPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of TeamPublic
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`code`)) {
        self$`code` <- this_object$`code`
      }
      if (!is.null(this_object$`team_name`)) {
        self$`team_name` <- this_object$`team_name`
      }
      if (!is.null(this_object$`division`)) {
        self$`division` <- this_object$`division`
      }
      if (!is.null(this_object$`conference`)) {
        self$`conference` <- this_object$`conference`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return TeamPublic in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of TeamPublic
    #'
    #' @param input_json the JSON input
    #' @return the instance of TeamPublic
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`code` <- this_object$`code`
      self$`team_name` <- this_object$`team_name`
      self$`division` <- this_object$`division`
      self$`conference` <- this_object$`conference`
      self
    },

    #' @description
    #' Validate JSON input with respect to TeamPublic and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `code`
      if (!is.null(input_json$`code`)) {
        if (!(is.character(input_json$`code`) && length(input_json$`code`) == 1)) {
          stop(paste("Error! Invalid data for `code`. Must be a string:", input_json$`code`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for TeamPublic: the required field `code` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of TeamPublic
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `code` is null
      if (is.null(self$`code`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `code` is null
      if (is.null(self$`code`)) {
        invalid_fields["code"] <- "Non-nullable required field `code` cannot be null."
      }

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
# TeamPublic$unlock()
#
## Below is an example to define the print function
# TeamPublic$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# TeamPublic$lock()

