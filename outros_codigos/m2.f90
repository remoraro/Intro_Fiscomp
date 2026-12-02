program mandelbrot
    implicit none

    integer, parameter :: nx = 12800, ny = 9600
    
    complex(8) :: c, z
    real(8) :: dx, dy, x, y
    integer :: i, j, k, iteracoes
    integer(1), allocatable :: img(:,:)

    read(*,*) iteracoes

    allocate(img(nx, ny))
    img = 0_1  ! Inicializa toda a imagem como 0 (fora do conjunto)

    dx = (3.0d0) / real(nx - 1, kind=8)
    dy = (2.0d0) / real(ny - 1, kind=8)

    do j = 1, ny

        y = -1.0d0 + (j - 1) * dy

        do i = 1, nx

            x = -2.0d0 + (i - 1) * dx
            c = cmplx(x, y, kind=8)
            z = (0.0d0, 0.0d0)

            do k = 1, iteracoes

                z = z*z + c
                ! Evita raiz quadrada (abs): verifica |z|^2 > 4.0
                if (real(z)**2 + aimag(z)**2 > 4.0d0) exit

            end do

            ! Se completou todas as iterações sem divergir, marca como 1
            if (k > iteracoes) then

                img(i, j) = 1_1

            end if

        end do

    end do

    ! Salva a matriz binária (30.7 MB exatos)
    open(unit=1, file="mandelbrot.bin", form="unformatted", access="stream", status="replace")
    write(1) img
    close(1)

    deallocate(img)
    print *, "Concluido! Arquivo mandelbrot.bin gerado."

end program mandelbrot
