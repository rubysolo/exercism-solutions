module hello_world
  implicit none
  private
  public :: hello

contains

  function hello() result(greeting)
    character(:), allocatable :: greeting
    greeting = "Hello World"
  end function hello

end module hello_world