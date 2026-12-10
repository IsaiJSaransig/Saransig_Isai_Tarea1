targetScope = 'resourceGroup'

@description('Ambiente lógico del despliegue.')
@allowed(['dev', 'test'])
param environment string

@description('Región para los recursos (predeterminada: región del grupo).')
param location string = resourceGroup().location

@description('Prefijo corto para la cuenta de almacenamiento.')
@minLength(3)
@maxLength(10)
param resourcePrefix string = 'stdevops'

@description('Nivel de redundancia del almacenamiento.')
@allowed(['Standard_LRS', 'Standard_GRS'])
param storageSku string = 'Standard_LRS'

@description('Días que se conservarán los blobs eliminados (entre 1 y 365).')
@minValue(1)
@maxValue(365)
param blobRetentionDays int

@description('Nombre del contenedor Blob (3 a 63 caracteres, en minúsculas).')
@minLength(3)
@maxLength(63)
param blobContainerName string

var accountName = '${resourcePrefix}${uniqueString(resourceGroup().id, environment)}'
var resourceTags = {
  proyecto: 'diplomado-devops'
  entorno: environment
  responsable: 'equipo-estudiante'
}

module storage './modules/storage.bicep' = {
  name: 'storage-${environment}'
  params: {
    storageName: accountName
    location: location
    skuName: storageSku
    tags: resourceTags
    blobRetentionDays: blobRetentionDays
    blobContainerName: blobContainerName
  }
}

output storageAccountName string = storage.outputs.storageAccountName
output storageAccountId string = storage.outputs.storageAccountId
