program exerA
    implicit none 

    real(8) :: x, d, G, inverso, x_aprox, x_real
    real(8) :: x0, r, eps1, eps2
    real(8) :: r_values(3), x_iter, x_next, x_fixed, r_check
    real(8) :: sum_i, sum_log, sum_i2, sum_i_log, slope, expected_slope
    real(8) :: x_values(0:150)
    integer :: unidade_out, i, j, k, unit_series, unit_cobweb, n_fit
    character(len=32) :: series_file, cobweb_file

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
    ! open(unit=unidade_out, ffile="arq2_out.dat", status="replace")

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

    ! Dados da serie temporal e do cobweb para r = 1, 2 e 3.
    r_values = (/ 1.0d0, 2.0d0, 3.0d0 /)
    x0 = 0.2d0
    do k = 1, 3
        write(series_file, '("serie_r", I1, ".dat")') k
        write(cobweb_file, '("cobweb_r", I1, ".dat")') k
        unit_series = 20 + 2*k
        unit_cobweb = unit_series + 1
        open(unit=unit_series, file=trim(series_file), status="replace")
        open(unit=unit_cobweb, file=trim(cobweb_file), status="replace")

        x_iter = x0
        write(unit_series, *) 0, x_iter
        write(unit_cobweb, *) x_iter, 0.0d0
        do i = 1, 100
            x_next = r_values(k) * x_iter * (1.0d0 - x_iter)
            write(unit_series, *) i, x_next
            write(unit_cobweb, *) x_iter, x_next
            write(unit_cobweb, *) x_next, x_next
            x_iter = x_next
        end do
        close(unit_series)
        close(unit_cobweb)
    end do

    ! Dados e inclinacao de ln|x_i - x*| para r = 2.8.
    r_check = 2.8d0
    x_fixed = 1.0d0 - 1.0d0/r_check
    x_values(0) = 0.2d0
    do i = 1, 150
        x_values(i) = r_check * x_values(i-1) * (1.0d0 - x_values(i-1))
    end do

    open(unit=30, file="convergencia_r28.dat", status="replace")
    sum_i = 0.0d0
    sum_log = 0.0d0
    sum_i2 = 0.0d0
    sum_i_log = 0.0d0
    n_fit = 0
    do i = 0, 150
        write(30, *) i, x_values(i), log(abs(x_values(i) - x_fixed))
        if (i >= 20 .and. i <= 100) then
            sum_i = sum_i + real(i, 8)
            sum_log = sum_log + log(abs(x_values(i) - x_fixed))
            sum_i2 = sum_i2 + real(i, 8)**2
            sum_i_log = sum_i_log + real(i, 8) * log(abs(x_values(i) - x_fixed))
            n_fit = n_fit + 1
        end if
    end do
    close(30)
    slope = (real(n_fit, 8)*sum_i_log - sum_i*sum_log) / &
            (real(n_fit, 8)*sum_i2 - sum_i**2)
    expected_slope = log(abs(2.0d0 - r_check))
    print *, "Inclinacao ajustada para r=2.8: ", slope
    print *, "Valor previsto ln|2-r|:          ", expected_slope

end program