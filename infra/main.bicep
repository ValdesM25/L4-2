// main.bicep
// Fase 4 - Infraestructura como Código (IaC) para la práctica L4.2.
// Despliega un Azure App Service (plan F1, gratis) con identidad administrada
// (Managed Identity) para acceder a Azure Key Vault sin credenciales estáticas.

@description('Nombre base para los recursos (se usa como prefijo).')
param appNamePrefix string = 'l42devsecops'

@description('Región donde se despliegan los recursos.')
param location string = resourceGroup().location

var appServicePlanName = '${appNamePrefix}-plan'
var webAppName = '${appNamePrefix}-${uniqueString(resourceGroup().id)}'

resource appServicePlan 'Microsoft.Web/serverfarms@2023-01-01' = {
  name: appServicePlanName
  location: location
  sku: {
    name: 'F1'
    tier: 'Free'
  }
  properties: {
    reserved: true
  }
}

resource webApp 'Microsoft.Web/sites@2023-01-01' = {
  name: webAppName
  location: location
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    serverFarmId: appServicePlan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'NODE|20-lts'
      minTlsVersion: '1.2'
      ftpsState: 'Disabled'
    }
  }
}

output webAppName string = webApp.name
output webAppPrincipalId string = webApp.identity.principalId
output webAppUrl string = 'https://${webApp.properties.defaultHostName}'
