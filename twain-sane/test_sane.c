
#include <windows.h>
#include <stdio.h>
#include <sane/sane.h>

typedef SANE_Status (__cdecl *fn_init)(
    SANE_Int *, SANE_Auth_Callback
);

typedef SANE_Status (__cdecl *fn_devices)(
    const SANE_Device ***, SANE_Bool
);

int main(void) {
    fprintf(stderr, "PASO 1: iniciando\n");

    HMODULE dll = LoadLibraryA("cygsane-1.dll");
    fprintf(stderr, "PASO 2: LoadLibrary = %p\n", dll);

    if (!dll) {
        fprintf(stderr, "ERROR: %lu\n", GetLastError());
        return 1;
    }

    fn_init init = (fn_init)GetProcAddress(dll, "sane_init");
    fn_devices devices = (fn_devices)GetProcAddress(dll, "sane_get_devices");

    fprintf(stderr, "PASO 3: init = %p, devices = %p\n",
            init, devices);

    if (!init || !devices) return 2;

    fprintf(stderr, "PASO 4: antes de sane_init\n");

    SANE_Int version = 0;
    SANE_Status status = init(&version, NULL);

    fprintf(stderr, "PASO 5: sane_init = %d, version = %d\n",
            status, version);

    return 0;
}
