!> Gauss-Legendre quadrature.
!>
!> Returns nodes x_i and weights w_i such that
!>
!>     \int_{-1}^{1} f(x) dx  ~  sum_i w_i f(x_i)
!>
!> The roots of P_n are bracketed by the standard Tricomi initial guess
!> and refined by Newton iteration on (P_n, P_n').
module radiox_quadrature
  use radiox_kinds,     only : wp
  use radiox_constants, only : PI
  implicit none
  private

  public :: gauss_legendre, double_gauss

contains

  !> Compute n Gauss-Legendre nodes/weights on [-1, 1].
  !> The arrays x and w are (re)allocated to length n.
  subroutine gauss_legendre(n, x, w)
    integer,  intent(in)                 :: n
    real(wp), intent(out), allocatable   :: x(:), w(:)

    integer  :: i, j, m
    real(wp) :: z, z1, p1, p2, p3, pp
    real(wp), parameter :: eps = 3.0e-14_wp

    if (allocated(x)) deallocate(x)
    if (allocated(w)) deallocate(w)
    allocate(x(n), w(n))

    m = (n + 1) / 2
    do i = 1, m
       ! Tricomi-style initial guess.
       z = cos(PI * (real(i, wp) - 0.25_wp) / (real(n, wp) + 0.5_wp))
       do
          p1 = 1.0_wp
          p2 = 0.0_wp
          do j = 1, n
             p3 = p2
             p2 = p1
             p1 = ((2.0_wp*j - 1.0_wp) * z * p2 - (j - 1) * p3) / real(j, wp)
          end do
          ! P_n'(z) from the standard relation (1-z^2) P_n' = n (P_{n-1} - z P_n).
          pp = real(n, wp) * (z*p1 - p2) / (z*z - 1.0_wp)
          z1 = z
          z  = z1 - p1 / pp
          if (abs(z - z1) <= eps) exit
       end do
       x(i)         = -z
       x(n + 1 - i) =  z
       w(i)         = 2.0_wp / ((1.0_wp - z*z) * pp * pp)
       w(n + 1 - i) = w(i)
    end do
  end subroutine gauss_legendre

  !> Double-Gauss quadrature for DISORT.  Maps the n nodes from [-1,1]
  !> onto (0,1] (upward hemisphere) and returns weights normalised so
  !> that  sum_i w_i  =  1.
  subroutine double_gauss(nstr, mu, w)
    integer,  intent(in)               :: nstr
    real(wp), intent(out), allocatable :: mu(:), w(:)

    real(wp), allocatable :: xg(:), wg(:)
    integer :: i, n2

    n2 = nstr / 2
    call gauss_legendre(n2, xg, wg)
    allocate(mu(n2), w(n2))
    do i = 1, n2
       ! shift from [-1,1] to (0,1]
       mu(i) = 0.5_wp * (xg(i) + 1.0_wp)
       w(i)  = 0.5_wp * wg(i)
    end do
    deallocate(xg, wg)
  end subroutine double_gauss

end module radiox_quadrature
