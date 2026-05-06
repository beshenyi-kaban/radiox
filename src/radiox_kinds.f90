!> Numerical kind parameters used throughout radiox.
!>
!> All public floating-point quantities are double precision (`dp`).
!> A few internal kernels use `sp` for storage of large lookup tables
!> where memory dominates over precision (e.g. correlated-k tables).
module radiox_kinds
  use, intrinsic :: iso_fortran_env, only : real32, real64, int32, int64
  implicit none
  private

  integer, parameter, public :: sp = real32
  integer, parameter, public :: dp = real64
  integer, parameter, public :: i4 = int32
  integer, parameter, public :: i8 = int64

  !> Working precision -- everything user-facing is dp.
  integer, parameter, public :: wp = dp
end module radiox_kinds
