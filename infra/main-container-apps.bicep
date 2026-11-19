@description('Region. The same as the resource group, unless you give another.')
param location string = resourceGroup().location

@description('Name of the container registry.')
param registryName string

@description('Name of the identity the container app pulls its image with.')
param pullIdentityName string

@description('Name of the Container Apps environment.')
param environmentName string

@description('Name of the container app.')
param containerAppName string

@description('The image tag: the commit the image was built from.')
param imageTag string

@description('Region for Container Apps.')
param containerAppsLocation string = location

module containerRegistry 'modules/container-registry.bicep' = {
  name: 'container-registry'
  params: {
    location: location
    registryName: registryName
  }
}

module pullIdentity 'modules/pull-identity.bicep' = {
  name: 'pull-identity'
  params: {
    location: location
    identityName: pullIdentityName
  }
}

module containerApp 'modules/container-app.bicep' = {
  name: 'container-app'
  params: {
    location: containerAppsLocation
    environmentName: environmentName
    containerAppName: containerAppName
    registryLoginServer: containerRegistry.outputs.loginServer
    pullIdentityId: pullIdentity.outputs.pullIdentityId
    imageTag: imageTag
  }
}

output registryLoginServer string = containerRegistry.outputs.loginServer

output pullIdentityPrincipalId string = pullIdentity.outputs.pullIdentityPrincipalId

output containerAppUrl string = containerApp.outputs.containerAppUrl