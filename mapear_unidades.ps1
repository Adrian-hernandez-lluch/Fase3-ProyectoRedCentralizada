# Script de mapeo de unidades según grupo del dominio
# Proyecto Red Centralizada - IES Jaume I

# Obtener usuario actual
$usuario = $env:USERNAME

# Obtener grupos del usuario
$grupos = (Get-ADUser $usuario -Properties MemberOf).MemberOf

# Limpiar unidades previas
Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Name -match "X|Y|Z|S" } | Remove-PSDrive -Force

# Mapeo común para todos los usuarios
New-PSDrive -Name "S" -PSProvider FileSystem -Root "\\SRV-IESJAUMEI\Publico" -Persist

# Mapeos por departamento
if ($grupos -match "GG-Administracion") {
    New-PSDrive -Name "X" -PSProvider FileSystem -Root "\\SRV-IESJAUMEI\Administracion" -Persist
}

if ($grupos -match "GG-Direccion") {
    New-PSDrive -Name "Y" -PSProvider FileSystem -Root "\\SRV-IESJAUMEI\Direccion" -Persist
}

if ($grupos -match "GG-Profesorado_ESOBAT") {
    New-PSDrive -Name "Z" -PSProvider FileSystem -Root "\\SRV-IESJAUMEI\Profesorado_ESOBAT" -Persist
}

if ($grupos -match "GG-Alumnado_Ciclos") {
    New-PSDrive -Name "X" -PSProvider FileSystem -Root "\\SRV-IESJAUMEI\Alumnado_Ciclos" -Persist
}
