#' Create a new PbpFile
#'
#' @description
#' PbpFile Class
#'
#' @docType class
#' @title PbpFile
#' @description PbpFile Class
#' @format An \code{R6Class} generator object
#' @field url Signed GET URL to the parquet file. character
#' @field expires_at When the URL stops working. character
#' @field season Season in the file, such as 20232024. integer
#' @field rows Rows in the file. integer
#' @field bytes Size of the file in bytes. integer
#' @field updated_at When the file was written. character
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
PbpFile <- R6::R6Class(
  "PbpFile",
  public = list(
    `url` = NULL,
    `expires_at` = NULL,
    `season` = NULL,
    `rows` = NULL,
    `bytes` = NULL,
    `updated_at` = NULL,

    #' @description
    #' Initialize a new PbpFile class.
    #'
    #' @param url Signed GET URL to the parquet file.
    #' @param expires_at When the URL stops working.
    #' @param season Season in the file, such as 20232024.
    #' @param rows Rows in the file.
    #' @param bytes Size of the file in bytes.
    #' @param updated_at When the file was written.
    #' @param ... Other optional arguments.
    initialize = function(`url`, `expires_at`, `season`, `rows`, `bytes`, `updated_at`, ...) {
      if (!missing(`url`)) {
        if (!(is.character(`url`) && length(`url`) == 1)) {
          stop(paste("Error! Invalid data for `url`. Must be a string:", `url`))
        }
        self$`url` <- `url`
      }
      if (!missing(`expires_at`)) {
        if (!(is.character(`expires_at`) && length(`expires_at`) == 1)) {
          stop(paste("Error! Invalid data for `expires_at`. Must be a string:", `expires_at`))
        }
        self$`expires_at` <- `expires_at`
      }
      if (!missing(`season`)) {
        if (!(is.numeric(`season`) && length(`season`) == 1)) {
          stop(paste("Error! Invalid data for `season`. Must be an integer:", `season`))
        }
        self$`season` <- `season`
      }
      if (!missing(`rows`)) {
        if (!(is.numeric(`rows`) && length(`rows`) == 1)) {
          stop(paste("Error! Invalid data for `rows`. Must be an integer:", `rows`))
        }
        self$`rows` <- `rows`
      }
      if (!missing(`bytes`)) {
        if (!(is.numeric(`bytes`) && length(`bytes`) == 1)) {
          stop(paste("Error! Invalid data for `bytes`. Must be an integer:", `bytes`))
        }
        self$`bytes` <- `bytes`
      }
      if (!missing(`updated_at`)) {
        if (!(is.character(`updated_at`) && length(`updated_at`) == 1)) {
          stop(paste("Error! Invalid data for `updated_at`. Must be a string:", `updated_at`))
        }
        self$`updated_at` <- `updated_at`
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
    #' @return PbpFile as a base R list.
    #' @examples
    #' # convert array of PbpFile (x) to a data frame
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
    #' Convert PbpFile to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      PbpFileObject <- list()
      if (!is.null(self$`url`)) {
        PbpFileObject[["url"]] <-
          self$`url`
      }
      if (!is.null(self$`expires_at`)) {
        PbpFileObject[["expires_at"]] <-
          self$`expires_at`
      }
      if (!is.null(self$`season`)) {
        PbpFileObject[["season"]] <-
          self$`season`
      }
      if (!is.null(self$`rows`)) {
        PbpFileObject[["rows"]] <-
          self$`rows`
      }
      if (!is.null(self$`bytes`)) {
        PbpFileObject[["bytes"]] <-
          self$`bytes`
      }
      if (!is.null(self$`updated_at`)) {
        PbpFileObject[["updated_at"]] <-
          self$`updated_at`
      }
      return(PbpFileObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of PbpFile
    #'
    #' @param input_json the JSON input
    #' @return the instance of PbpFile
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`url`)) {
        self$`url` <- this_object$`url`
      }
      if (!is.null(this_object$`expires_at`)) {
        self$`expires_at` <- this_object$`expires_at`
      }
      if (!is.null(this_object$`season`)) {
        self$`season` <- this_object$`season`
      }
      if (!is.null(this_object$`rows`)) {
        self$`rows` <- this_object$`rows`
      }
      if (!is.null(this_object$`bytes`)) {
        self$`bytes` <- this_object$`bytes`
      }
      if (!is.null(this_object$`updated_at`)) {
        self$`updated_at` <- this_object$`updated_at`
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return PbpFile in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of PbpFile
    #'
    #' @param input_json the JSON input
    #' @return the instance of PbpFile
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`url` <- this_object$`url`
      self$`expires_at` <- this_object$`expires_at`
      self$`season` <- this_object$`season`
      self$`rows` <- this_object$`rows`
      self$`bytes` <- this_object$`bytes`
      self$`updated_at` <- this_object$`updated_at`
      self
    },

    #' @description
    #' Validate JSON input with respect to PbpFile and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `url`
      if (!is.null(input_json$`url`)) {
        if (!(is.character(input_json$`url`) && length(input_json$`url`) == 1)) {
          stop(paste("Error! Invalid data for `url`. Must be a string:", input_json$`url`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `url` is missing."))
      }
      # check the required field `expires_at`
      if (!is.null(input_json$`expires_at`)) {
        if (!(is.character(input_json$`expires_at`) && length(input_json$`expires_at`) == 1)) {
          stop(paste("Error! Invalid data for `expires_at`. Must be a string:", input_json$`expires_at`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `expires_at` is missing."))
      }
      # check the required field `season`
      if (!is.null(input_json$`season`)) {
        if (!(is.numeric(input_json$`season`) && length(input_json$`season`) == 1)) {
          stop(paste("Error! Invalid data for `season`. Must be an integer:", input_json$`season`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `season` is missing."))
      }
      # check the required field `rows`
      if (!is.null(input_json$`rows`)) {
        if (!(is.numeric(input_json$`rows`) && length(input_json$`rows`) == 1)) {
          stop(paste("Error! Invalid data for `rows`. Must be an integer:", input_json$`rows`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `rows` is missing."))
      }
      # check the required field `bytes`
      if (!is.null(input_json$`bytes`)) {
        if (!(is.numeric(input_json$`bytes`) && length(input_json$`bytes`) == 1)) {
          stop(paste("Error! Invalid data for `bytes`. Must be an integer:", input_json$`bytes`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `bytes` is missing."))
      }
      # check the required field `updated_at`
      if (!is.null(input_json$`updated_at`)) {
        if (!(is.character(input_json$`updated_at`) && length(input_json$`updated_at`) == 1)) {
          stop(paste("Error! Invalid data for `updated_at`. Must be a string:", input_json$`updated_at`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for PbpFile: the required field `updated_at` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of PbpFile
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `url` is null
      if (is.null(self$`url`)) {
        return(FALSE)
      }

      # check if the required `expires_at` is null
      if (is.null(self$`expires_at`)) {
        return(FALSE)
      }

      # check if the required `season` is null
      if (is.null(self$`season`)) {
        return(FALSE)
      }

      # check if the required `rows` is null
      if (is.null(self$`rows`)) {
        return(FALSE)
      }

      # check if the required `bytes` is null
      if (is.null(self$`bytes`)) {
        return(FALSE)
      }

      # check if the required `updated_at` is null
      if (is.null(self$`updated_at`)) {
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
      # check if the required `url` is null
      if (is.null(self$`url`)) {
        invalid_fields["url"] <- "Non-nullable required field `url` cannot be null."
      }

      # check if the required `expires_at` is null
      if (is.null(self$`expires_at`)) {
        invalid_fields["expires_at"] <- "Non-nullable required field `expires_at` cannot be null."
      }

      # check if the required `season` is null
      if (is.null(self$`season`)) {
        invalid_fields["season"] <- "Non-nullable required field `season` cannot be null."
      }

      # check if the required `rows` is null
      if (is.null(self$`rows`)) {
        invalid_fields["rows"] <- "Non-nullable required field `rows` cannot be null."
      }

      # check if the required `bytes` is null
      if (is.null(self$`bytes`)) {
        invalid_fields["bytes"] <- "Non-nullable required field `bytes` cannot be null."
      }

      # check if the required `updated_at` is null
      if (is.null(self$`updated_at`)) {
        invalid_fields["updated_at"] <- "Non-nullable required field `updated_at` cannot be null."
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
# PbpFile$unlock()
#
## Below is an example to define the print function
# PbpFile$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# PbpFile$lock()

