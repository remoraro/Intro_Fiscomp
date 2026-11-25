program exerB
    implicit none

    real(8), parameter :: pi = 3.14159265358979323846d0
    real(8), parameter :: GM_s = 4.0d0 * pi*pi ! proibido rir aqui
    real(8), parameter :: GM_t = GM_s * 3.01507537688442211055d-6
    real(8) :: rts, rtj, rjs, del_yt, del_yj, del_xt, del_xj, deltat, t, GM_j
    real(8) :: xt0, xt1, xt2, yt0, yt1, yt2, xj0, xj1, xj2, yj0, yj1, yj2
    integer :: i

    character(10), parameter :: nomes(8) = (/ "terra1.dat", "terra2.dat", &
        "terra3.dat", "terra4.dat", "jupit1.dat", "jupit2.dat", &
        "jupit3.dat", "jupit4.dat" /)


    read(*,*) deltat

    
    do i = 1, 4
        
        GM_j = (GM_s * 9.54773869346733668341d-4) * (10.0d0 ** (i-1))
        
        open(i, file=nomes(i), status="replace")
        open((i+4), file=nomes(i+4), status="replace")
        
        xt0 = 1.0d0
        yt0 = 0.0d0
        xj0 = 5.20d0
        yj0 = 0.0d0
        write(i, *) xt0, yt0, 0.0d0
        write((i+4), *) xj0, yj0, 0.0d0
        
        xt1 = 1.0d0
        yt1 = 0.0d0 + 2.0d0 * pi * deltat !v0 é 2pi
        xj1 = 5.20d0
        yj1 = sqrt(GM_s / 5.20d0) * deltat
        write(i, *) xt1, yt1, deltat
        write((i+4), *) xj1, yj1, deltat
        
        t = deltat

        do

            t = t + deltat


            rts = sqrt(xt1 * xt1 + yt1 * yt1)
            rtj = sqrt((xt1 - xj1)*(xt1 - xj1) + (yt1 - yj1) * (yt1 - yj1))
            rjs = sqrt(xj1 * xj1 + yj1 * yj1)

            del_xt = - GM_s * xt1 / rts**3 - GM_j * (xt1 - xj1) / rtj**3
            del_yt = - GM_s * yt1 / rts**3 - GM_j * (yt1 - yj1) / rtj**3

            del_xj = - GM_s * xj1 / rjs**3 - GM_t * (xj1 - xt1) / rtj**3
            del_yj = - GM_s * yj1 / rjs**3 - GM_t * (yj1 - yt1) / rtj**3

            xt2 = 2.0d0 * xt1 - xt0 + del_xt * deltat**2
            yt2 = 2.0d0 * yt1 - yt0 + del_yt * deltat**2

            xj2 = 2.0d0 * xj1 - xj0 + del_xj * deltat**2
            yj2 = 2.0d0 * yj1 - yj0 + del_yj * deltat**2


            write(i, *) xt2, yt2, t
            write((i+4), *) xj2, yj2, t

            if (t > 6.0d0) then ! termina em 6 anos
                exit
            end if

            xt0 = xt1
            yt0 = yt1
            xt1 = xt2
            yt1 = yt2

            xj0 = xj1
            yj0 = yj1
            xj1 = xj2
            yj1 = yj2

        end do

        close(i)
        close(i+4)

    end do

end program exerB