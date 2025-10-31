program main
integer n, i, d
real, allocatable :: COMPI(:), RAIOI(:), ESPHI(:)
real, allocatable :: RESISTII(:), COMPLII(:), INDUCTI(:)
real MEY, MI, RO

open(unit=10, file='dados.dat', status='old', action='read')
read(10,*) n

allocate(COMPI(n))
allocate(RAIOI(n))
allocate(ESPHI(n))
allocate(RESISTII(n))
allocate(COMPLII(n))
allocate(INDUCTI(n))

do i = 1, n
   read(10,*) d, COMPI(i), RAIOI(i), ESPHI(i)
end do

read(10,*) MEY, MI, RO

call GEOMAT(COMPI, RAIOI, ESPHI, RESISTII, COMPLII, INDUCTI, n, MEY, MI, RO)

do i = 1, n
   print *, RESISTII(i), COMPLII(i), INDUCTI(i)
end do

close(10)
end program main
