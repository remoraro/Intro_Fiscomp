program mandelbrot
    implicit none

    complex(4) :: c, z1, z0
    integer :: i, j, k, iteracoes

    read(*,*) iteracoes

    open(1, file="mandelbrot.dat", status="replace")


    c = cmplx(-2.000, -1.000, kind=4)
    
    do k = 1, 3000, 1

        c = cmplx(real(c), -1.000, kind=4)

        do j = 1, 2000, 1
            
            z0 = 0.0
            
            do i = 1, iteracoes, 1
                
                z1 = z0 * z0 + c
                
                if (abs(z1) > 2.0) then
                    exit
                end if
                
                z0 = z1
                
            end do

            if (abs(z1) < 2.0) then
                write(1, *) real(c), aimag(c)
            end if
            
            c = c + (0.000, 0.001)
            
        end do
        
        c = c + (0.001, 0.000)

        print *, c
        
    end do

    close(1)

end program mandelbrot