program exerA
    implicit none 

    real(8) :: x, G, inverso, x_aprox, x_real, x_fixo
    real(8) :: x0, r, eps1, eps2, y, distancia, p, q
    real(8) :: soma_i, soma_log, soma_i2, soma_i_log, inclinacao
    integer :: unidade_out, i, j, k

    !read(*,*) x0
    !read(*,*) r
    !read(*,*) eps

    ! unidade_out = 10
    ! open(unit=unidade_out, file="arq1_out.dat", status="replace")

    ! r = 1.0d0

    ! do j = 1, 1000

    !     x = 0.0d0 + real(j/1000.0d0)

    !     do i = 1, 1000

    !         G = r * x * (1.0d0 - x)
    !         write(unidade_out, *) G, x

    !         x = G

    !     end do
    ! end do

    ! close(unidade_out)

    ! unidade_out = 11
    ! open(unit=unidade_out, file="arq2_out.dat", status="replace")

    ! r = -0.001d0

    ! do j = 1, 1000

    !     x = 0.0d0 + real(j/1000.0d0)

    !     do i = 1, 1000

    !         G = r * x * (1.0d0 - x)
    !         write(unidade_out, *) G, x

    !         x = G

    !     end do
    ! end do

    ! close(unidade_out)

    ! eps1 = -0.3d0
    ! eps2 = -2.0d0/15.0d0
    ! i = 0
    ! do
    
    !     print *, (i), eps1, eps2, eps1 + 2.2e-16, eps2 + 2.2e-16

    !     if ((eps1 + 2.2e-16) > 0.0d0 .and. (eps2 + 2.2e-16) > 0.0d0) then
    !         exit
    !     end if

    !     eps1 = - 2.0d0 * eps1 * eps1
    !     eps2 = - 1.5d0 * eps2 * eps2 + eps2 * 0.5d0
    !     i = i + 1

    ! end do

    ! unidade_out = 12
    ! open(unit=unidade_out, file="arq3_out.dat", status="replace")
    ! x_aprox = 0.2d0
    ! x_real = 0.2d0
    ! do i = 1, 1000000
        
    !     x_aprox = 1.0d0 / (1.0d0 / x_aprox + 1.0d0)
    !     x_real = x_real * (1 - x_real)
    !     write(unidade_out, *) i, x_aprox, x_real, 1.0d0/i

    ! end do
    ! close(unidade_out)

    ! character(10), parameter :: nomes(6) = (/ "tempo1.dat", "tempo2.dat", &
    !     "tempo3.dat", "coweb1.dat", "coweb2.dat", "coweb3.dat" /)
    ! r_values = (/ 1.0d0, 2.0d0, 3.0d0 /)
    ! x0 = 0.2d0

    ! do k = 1, 3

    !     x = x0
    !     open(12 + k, file=nomes(k), status="replace")
    !     write(12 + k, *) 0, x

    !     open(15 + k, file=nomes(k+3), status="replace")
    !     write(15 + k, *) x, 0.0d0

    !     do i = 1, 1000

    !         G = dble(k) * x * (1.0d0 - x)
    !         write(12 + k, *) i, G
    !         write(15 + k, *) x, G
    !         write(15 + k, *) G, G

    !         x = G

    !     end do

    !     close(12 + k)
    !     close(15 + k)

    ! end do

    ! Dados e inclinacao de ln|x_i - x*| para r = 2.8.
    ! x_fixo = 1.0d0 - 1.0d0/3.0d0
    ! x = 0.2d0
    
    ! open(unit=19, file="convergencia_r3.dat", status="replace")
    
    ! soma_i = 0.0d0
    ! soma_i2 = 0.0d0
    ! soma_log = 0.0d0
    ! soma_i_log = 0.0d0
    
    ! ! Aqui yᵢ = ln|x_i - x*| 
    ! do i = 0, 10000000

    !     distancia = abs(x - x_fixo)

    !     if (distancia == 0.0d0) then ! seguranca para nao quebrar com ln(0)
    !         exit
    !     end if

    !     y = log(distancia)

    !     write(19, *) i, y

    !     x = 3.0d0 * x * (1.0d0 - x)

    !     soma_i = soma_i + dble(i)
    !     soma_i2 = soma_i2 + dble(i)**2
    !     soma_log = soma_log + y
    !     soma_i_log = soma_i_log + dble(i) * y

    ! end do

    ! close(19)

    ! ! aqui ajusta por mínimos quadrados:
    ! ! m = (i * Σiyᵢ − Σi * Σyᵢ) / (i * Σi² − (Σi)²)
    ! inclinacao = (dble(i)*soma_i_log - soma_i*soma_log) / (dble(i)*soma_i2 - soma_i**2)
    ! ! a inclinação teórica seria G'= -0.8

    ! print *, inclinacao
    ! print *, log(0.8d0)

    ! do k = 0, 2, 2
    !     r = 3.2d0 + dble(k)/10.0d0

    !     p = (r + 1.0d0 - sqrt((r + 1.0d0)*(r - 3.0d0))) / (2.0d0*r)
    !     q = (r + 1.0d0 + sqrt((r + 1.0d0)*(r - 3.0d0))) / (2.0d0*r)

    !     x0 = 0.2d0
    !     do i = 1, 1000
    !         x0 = r * x0 * (1.0d0 - x0)
    !     end do

    !     x = r * x0 * (1.0d0 - x0)


    !     print *,  r
    !     print *, 'p, q: ', p, q
    !     print *, x0, x

    ! end do

    ! open(unit=20, file="caos.dat", status="replace")

    ! do i = 0, 1200

    !     r = 2.8d0 + dble(i)/1000.0d0

    !     x = 0.2d0
    !     do j = 1, 1000
    !         x = r * x * (1.0d0 - x)
    !     end do
        
    !     do j = 1, 10000
    !         write(20, *) r, x
    !         x0 = r * x * (1.0d0 - x)
    !         if (x0 == x) then
    !             exit
    !         end if
    !         x = x0
    !     end do


    ! end do

    !close(20)



end program