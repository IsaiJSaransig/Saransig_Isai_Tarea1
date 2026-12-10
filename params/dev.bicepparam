using '../main.bicep'

param environment = 'dev'
param resourcePrefix = 'stdevops'
param storageSku = 'Standard_LRS'
param blobRetentionDays = 7
param blobContainerName = 'private-dev'
