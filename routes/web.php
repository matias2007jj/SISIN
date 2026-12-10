<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BienController;
use App\Http\Controllers\CatalogoController;
use App\Http\Controllers\ContextoController;
use App\Http\Controllers\CuentaController;
use App\Http\Controllers\InstitucionController;
use App\Http\Controllers\InventarioController;
use App\Http\Controllers\MenuController;
use App\Http\Controllers\UsuarioController;

Route::get('/', function () {
    return redirect()->route('menu');
});

Route::get('/login', function () {
    return view('login');
})->name('login');

Route::get('/acceso', function () {
    return redirect()->route('login');
})->name('acceso.index');

Route::post('/login', [AuthController::class, 'login'])->name('login.submit');

Route::match(['get', 'post'], '/logout', function (Request $request) {
    Auth::logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();

    return redirect()->route('login');
})->name('logout');

Route::get('/salir', function (Request $request) {
    Auth::logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();

    return redirect()->route('login');
})->name('salir.index');

Route::middleware(['auth'])->group(function () {

    Route::get('/menu', [MenuController::class, 'index'])->name('menu');

    Route::middleware('superusuario')->group(function () {
        Route::get('mi-cuenta', [CuentaController::class, 'edit'])->name('cuenta.edit');
        Route::put('mi-cuenta', [CuentaController::class, 'update'])->name('cuenta.update');
    });

    Route::post('contexto/institucion', [ContextoController::class, 'institucion'])
        ->middleware('superusuario')
        ->name('contexto.institucion');

    Route::prefix('almacen/bienes')->name('bienes.')->middleware('permiso:bienes.ver')->group(function () {
        Route::get('/',                             [BienController::class, 'index'])->name('index');
        Route::get('/buscar-codigo/{codigo}',       [BienController::class, 'buscarPorCodigo'])->name('buscar.codigo');
        Route::post('/escaneo-remoto',              [BienController::class, 'enviarEscaneoRemoto'])->name('escaneo.remoto.enviar');
        Route::get('/escaneo-remoto',               [BienController::class, 'leerEscaneoRemoto'])->name('escaneo.remoto.leer');
        Route::post('/traslado-masivo',             [BienController::class, 'trasladoMasivo'])->middleware('permiso:bienes.registrar')->name('traslado.masivo');
        Route::get('/traslado-constancia/{token}',  [BienController::class, 'constanciaTraslado'])->name('traslado.constancia');
        Route::post('/',                            [BienController::class, 'store'])->middleware('permiso:bienes.registrar')->name('store');
        Route::post('/importar-excel',              [BienController::class, 'importarExcel'])->middleware('permiso:bienes.registrar')->name('importar.excel');
        Route::get('/plantilla-excel',              [BienController::class, 'plantillaExcel'])->name('plantilla.excel');
        Route::get('/exportar-excel',               [BienController::class, 'exportarExcel'])->name('exportar.excel');
        Route::get('/exportar-pdf',                 [BienController::class, 'exportarPdf'])->name('exportar.pdf');
        Route::put('/{id}',                         [BienController::class, 'update'])->middleware('permiso:bienes.registrar')->name('update');
        Route::delete('/{id}',                      [BienController::class, 'destroy'])->middleware('permiso:bienes.inactivar')->name('destroy');
    });

    Route::prefix('almacen/inventarios')->name('inventarios.')->middleware('permiso:inventarios.ver')->group(function () {
        Route::get('/', [InventarioController::class, 'index'])->name('index');

        Route::post('/', [InventarioController::class, 'store'])
            ->middleware('permiso:inventarios.registrar')->name('store');
        Route::get('/sala/{sala}/bienes', [InventarioController::class, 'bienesDeSala'])->name('sala.bienes');
        Route::patch('/detalles/{detalle}/drelm', [InventarioController::class, 'actualizarDrelm'])
            ->middleware('permiso:inventarios.registrar')->name('detalle.drelm');
        Route::post('/{inventario}/verificar-codigo', [InventarioController::class, 'verificarCodigo'])
            ->middleware('permiso:inventarios.registrar')->name('verificar.codigo');

        Route::get('/{inventario}',                    [InventarioController::class, 'show'])->name('show');
        Route::get('/{inventario}/exportar-excel',     [InventarioController::class, 'exportarExcel'])->name('exportar.excel');
        Route::get('/{inventario}/exportar-pdf',       [InventarioController::class, 'exportarPdf'])->name('exportar.pdf');
        Route::get('/{inventario}/exportar-auditoria', [InventarioController::class, 'exportarAuditoriaPdf'])->name('exportar.auditoria');
        Route::patch('/{inventario}/estado',           [InventarioController::class, 'cambiarEstado'])
            ->middleware('permiso:inventarios.registrar')->name('estado');
    });

    Route::prefix('almacen/tablas/{catalogo}')->name('catalogo.')->group(function () {
        Route::get('/',                [CatalogoController::class, 'index'])->middleware('permiso:catalogos.ver')->name('index');
        Route::post('/',               [CatalogoController::class, 'store'])->name('store');
        Route::put('/{id}',            [CatalogoController::class, 'update'])->middleware('permiso:catalogos.ver')->name('update');
        Route::delete('/{id}',         [CatalogoController::class, 'destroy'])->middleware('permiso:catalogos.ver')->name('destroy');

        Route::post('/importar-excel', [CatalogoController::class, 'importarExcel'])->middleware('permiso:catalogos.ver')->name('importar.excel');
        Route::get('/plantilla-excel', [CatalogoController::class, 'plantillaExcel'])->middleware('permiso:catalogos.ver')->name('plantilla.excel');
        Route::get('/exportar-excel',  [CatalogoController::class, 'exportarExcel'])->middleware('permiso:catalogos.ver')->name('exportar.excel');
        Route::get('/exportar-pdf',    [CatalogoController::class, 'exportarPdf'])->middleware('permiso:catalogos.ver')->name('exportar.pdf');
    });

    Route::resource('usuarios', UsuarioController::class)
        ->only(['index', 'store', 'update', 'destroy'])
        ->middleware('permiso:usuarios.gestionar');

    Route::resource('instituciones', InstitucionController::class)
        ->parameters(['instituciones' => 'institucion'])
        ->only(['index', 'store', 'update', 'destroy'])
        ->middleware('superusuario');

    Route::get('instituciones/{institucion}', [InstitucionController::class, 'show'])
        ->middleware('permiso:institucion.ver')
        ->name('instituciones.show');

    Route::middleware('permiso:institucion.gestionar')->group(function () {
        Route::post('instituciones/{institucion}/programas', [InstitucionController::class, 'storePrograma'])
            ->name('instituciones.programas.store');
        Route::put('instituciones/{institucion}/programas/{programa}', [InstitucionController::class, 'updatePrograma'])
            ->name('instituciones.programas.update');
        Route::delete('instituciones/{institucion}/programas/{programa}', [InstitucionController::class, 'destroyPrograma'])
            ->name('instituciones.programas.destroy');
    });

});