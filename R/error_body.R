#' Create a new ErrorBody
#'
#' @description
#' ErrorBody Class
#'
#' @docType class
#' @title ErrorBody
#' @description ErrorBody Class
#' @format An \code{R6Class} generator object
#' @field code  character [optional]
#' @field detail  \link{Detail} [optional]
#' @field request_id  character [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
ErrorBody <- R6::R6Class(
  "ErrorBody",
  public = list(
    `code` = NULL,
    `detail` = NULL,
    `request_id` = NULL,

    #' @description
    #' Initialize a new ErrorBody class.
    #'
    #' @param code code
    #' @param detail detail
    #' @param request_id request_id
    #' @param ... Other optional arguments.
    initialize = function(`code` = NULL, `detail` = NULL, `request_id` = NULL, ...) {
      if (!is.null(`code`)) {
        if (!(is.character(`code`) && length(`code`) == 1)) {
          stop(paste("Error! Invalid data for `code`. Must be a string:", `code`))
        }
        self$`code` <- `code`
      }
      if (!is.null(`detail`)) {
        stopifnot(R6::is.R6(`detail`))
        self$`detail` <- `detail`
      }
      if (!is.null(`request_id`)) {
        if (!(is.character(`request_id`) && length(`request_id`) == 1)) {
          stop(paste("Error! Invalid data for `request_id`. Must be a string:", `request_id`))
        }
        self$`request_id` <- `request_id`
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
    #' @return ErrorBody as a base R list.
    #' @examples
    #' # convert array of ErrorBody (x) to a data frame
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
    #' Convert ErrorBody to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      ErrorBodyObject <- list()
      if (!is.null(self$`code`)) {
        ErrorBodyObject[["code"]] <-
          self$`code`
      }
      if (!is.null(self$`detail`)) {
        ErrorBodyObject[["detail"]] <-
          self$`detail`$toSimpleType()
      }
      if (!is.null(self$`request_id`)) {
        ErrorBodyObject[["request_id"]] <-
          self$`request_id`
      }
      return(ErrorBodyObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of ErrorBody
    #'
    #' @param input_json the JSON input
    #' @return the instance of ErrorBody
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`code`)) {
        self$`code` <- this_object$`code`
      }
      if (!is.null(this_object$`detail`)) {
        `detail_object` <- Detail$new()
        `detail_object`$fromJSON(jsonlite::toJSON(this_object$`detail`, auto_unbox = TRUE, digits = NA))
        self$`detail` <- `detail_object`
      }
      if (!is.null(this_object$`request_id`)) {
        self$`request_id` <- this_object$`request_id`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return ErrorBody in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of ErrorBody
    #'
    #' @param input_json the JSON input
    #' @return the instance of ErrorBody
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`code` <- this_object$`code`
      self$`detail` <- Detail$new()$fromJSON(jsonlite::toJSON(this_object$`detail`, auto_unbox = TRUE, digits = NA))
      self$`request_id` <- this_object$`request_id`
      self
    },

    #' @description
    #' Validate JSON input with respect to ErrorBody and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of ErrorBody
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
# ErrorBody$unlock()
#
## Below is an example to define the print function
# ErrorBody$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# ErrorBody$lock()

