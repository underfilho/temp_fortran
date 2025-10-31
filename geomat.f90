subroutine GEOMAT(COMPI, RAIOI, ESPHI, RESISTII, COMPLII, INDUCTI, n, MEY, MI, RO)
integer n, i
real COMPI(n), RAIOI(n), ESPHI(n)
real RESISTII(n), COMPLII(n), INDUCTI(n)
real MEY, MI, RO
parameter (PI = 3.14)

do i = 1, n
   RESISTII(i) = (8 * MI * COMPI(i)) / (PI * (RAIOI(i)**4))
   COMPLII(i)  = (9 * RO * COMPI(i)) / (4 * PI * (RAIOI(i)**2))
   INDUCTI(i)  = (3 * PI * COMPI(i) * (RAIOI(i)**3)) / (2 * MEY * ESPHI(i))
end do

end subroutine GEOMAT
