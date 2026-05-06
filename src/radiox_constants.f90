!> Physical constants in SI units.
!>
!> Values are taken from CODATA-2018 (exact since the 2019 SI redefinition
!> for h, k_B, e and N_A).  Where a constant is *not* exact in the new SI
!> we use the recommended 2018 value with its standard uncertainty
!> dropped.
module radiox_constants
  use radiox_kinds, only : wp
  implicit none
  private

  ! ----- mathematical -----------------------------------------------------
  real(wp), parameter, public :: PI       = 3.141592653589793238_wp
  real(wp), parameter, public :: TWO_PI   = 2.0_wp * PI
  real(wp), parameter, public :: FOUR_PI  = 4.0_wp * PI
  real(wp), parameter, public :: DEG2RAD  = PI / 180.0_wp
  real(wp), parameter, public :: RAD2DEG  = 180.0_wp / PI

  ! ----- universal --------------------------------------------------------
  !> Speed of light in vacuum [m s^-1] (exact).
  real(wp), parameter, public :: C_LIGHT  = 2.99792458e8_wp
  !> Planck constant [J s] (exact since 2019 SI).
  real(wp), parameter, public :: H_PLANCK = 6.62607015e-34_wp
  !> Boltzmann constant [J K^-1] (CODATA-2018 exact).
  real(wp), parameter, public :: K_BOLTZ  = 1.38064852e-23_wp
  !> Avogadro number [mol^-1] (exact).
  real(wp), parameter, public :: N_AVOG   = 6.02214076e23_wp
  !> Universal gas constant [J mol^-1 K^-1].
  real(wp), parameter, public :: R_GAS    = 8.314462618_wp
  !> Stefan-Boltzmann constant [W m^-2 K^-4].
  real(wp), parameter, public :: SIGMA_SB = 5.670374419e-8_wp

  ! ----- atmosphere -------------------------------------------------------
  !> Standard mean sea-level pressure [Pa].
  real(wp), parameter, public :: P_STD       = 101325.0_wp
  !> Standard surface temperature [K].
  real(wp), parameter, public :: T_STD       = 273.15_wp
  !> Loschmidt number at STP [m^-3].
  real(wp), parameter, public :: N_LOSCH     = 2.6867811e25_wp
  !> Mean molecular mass of dry air [kg mol^-1].
  real(wp), parameter, public :: M_DRY_AIR   = 28.9644e-3_wp
  !> King depolarisation factor for dry air at standard conditions.
  !> Bates (1984) gives F_K(0.55 um) ~ 1.0480 - we adopt that value.
  real(wp), parameter, public :: KING_FACTOR = 1.0480_wp

  ! ----- solar ------------------------------------------------------------
  !> Total solar irradiance at 1 AU [W m^-2] (Kopp & Lean 2011).
  real(wp), parameter, public :: SOLAR_CONST = 1361.0_wp

  ! ----- Planck convenience ----------------------------------------------
  !> First radiation constant c1 = 2 h c^2  [W m^2 sr^-1].  Used for
  !> spectral radiance in wavelength.
  real(wp), parameter, public :: C1_RAD = 2.0_wp * H_PLANCK * C_LIGHT**2
  !> Second radiation constant c2 = h c / k  [m K].
  real(wp), parameter, public :: C2_RAD = H_PLANCK * C_LIGHT / K_BOLTZ
end module radiox_constants
