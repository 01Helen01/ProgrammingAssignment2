## Put comments here that give an overall description of what your
## functions do

#This assignment(project) use the R functions for computing and cache the matrix
#inverse,which is more efficient and could avoiding calculate repeatably by 
#storing and retrieve.

## Write a short comment describing this function
#the function can store the matrix and cache the inverse

makeCacheMatrix <- function(x = matrix()) {
  inv<-NULL
  set <-function(y){
    x<<-y
    inv<<-NULL
}

get <-function() x
setinverse<-function(inverse) {
  inv<<-inverse
}

getinverse<-function()inv
list(set = set,
     get = get,
     setinverse=setinverse,
     getinverse=getinverse)

}



## Write a short comment describing this function
# The function is for finding matrix inverse and return if it has been calculated
cacheSolve <- function(x, ...) {
  inv <- x$getinverse()
  if(!is.null(inv)) {
    message("getting cached data")
    return(inv)
  }
  
  data<-x$get()
  inv<-solve(data,...)
  x$setinverse(inv)
  
  return(inv)
}

  ## Return a matrix that is the inverse of 'x'



