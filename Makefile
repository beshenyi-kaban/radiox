FC      ?= gfortran
FFLAGS  ?= -O2 -std=f2008 -Wall -Wno-unused-dummy-argument -ffree-line-length-none
MODDIR  := build/mod
OBJDIR  := build/obj
LIBDIR  := build/lib
BINDIR  := build/bin
LIB     := $(LIBDIR)/libradiox.a

SRC := \
  src/radiox_kinds.f90 \
  src/radiox_constants.f90 \
  src/radiox_quadrature.f90 \
  src/radiox_legendre.f90 \
  src/radiox_planck.f90 \
  src/radiox_rayleigh.f90 \
  src/radiox_mie.f90 \
  src/radiox_brdf.f90 \
  src/radiox_atmosphere.f90 \
  src/radiox_gas.f90 \
  src/radiox_delta_m.f90 \
  src/radiox_disort.f90 \
  src/radiox_solver.f90 \
  src/radiox.f90

OBJ := $(patsubst src/%.f90,$(OBJDIR)/%.o,$(SRC))

all: $(LIB)

$(LIB): $(OBJ) | $(LIBDIR)
	ar rcs $@ $^

$(OBJDIR)/%.o: src/%.f90 | $(OBJDIR) $(MODDIR)
	$(FC) $(FFLAGS) -J$(MODDIR) -c $< -o $@

$(OBJDIR) $(MODDIR) $(LIBDIR) $(BINDIR):
	mkdir -p $@

EXAMPLES := $(BINDIR)/clearsky $(BINDIR)/thermal_ir $(BINDIR)/aerosol_load

examples: $(EXAMPLES)

$(BINDIR)/%: examples/%.f90 $(LIB) | $(BINDIR)
	$(FC) $(FFLAGS) -I$(MODDIR) $< $(LIB) -o $@

TESTS := $(BINDIR)/test_planck $(BINDIR)/test_quadrature \
         $(BINDIR)/test_rayleigh $(BINDIR)/test_legendre \
         $(BINDIR)/test_disort

tests: $(TESTS)
	@for t in $(TESTS); do echo "== $$t =="; $$t || exit 1; done

$(BINDIR)/test_%: tests/test_%.f90 $(LIB) | $(BINDIR)
	$(FC) $(FFLAGS) -I$(MODDIR) $< $(LIB) -o $@

clean:
	rm -rf build

.PHONY: all clean tests examples
