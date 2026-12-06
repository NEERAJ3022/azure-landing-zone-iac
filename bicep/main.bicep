targetScope = 'subscription'

@description('Primary and DR regions for the Enterprise Azure Landing Zone')
param indiaLocation string = 'centralindia'
param usaLocation string = 'eastus2'
param environment string = 'prod'
param tags object = {
  Environment: environment
  Owner: 'Platform-DevSecOps'
  ManagedBy: 'Bicep'
}

resource rgHubIndia 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-hub-ind-${environment}'
  location: indiaLocation
  tags: union(tags, { RegionRole: 'Primary-India' })
}

resource rgHubUsa 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: 'rg-hub-usa-${environment}'
  location: usaLocation
  tags: union(tags, { RegionRole: 'DR-USA' })
}

module hubSpokeIndia 'modules/hub-spoke.bicep' = {
  name: 'deploy-hub-spoke-india'
  scope: rgHubIndia
  params: {
    location: indiaLocation
    regionCode: 'ind'
    environment: environment
    hubAddressPrefix: '10.10.0.0/16'
    spokeAppAddressPrefix: '10.11.0.0/16'
    tags: union(tags, { RegionRole: 'Primary-India' })
  }
}

module hubSpokeUsa 'modules/hub-spoke.bicep' = {
  name: 'deploy-hub-spoke-usa'
  scope: rgHubUsa
  params: {
    location: usaLocation
    regionCode: 'usa'
    environment: environment
    hubAddressPrefix: '10.20.0.0/16'
    spokeAppAddressPrefix: '10.21.0.0/16'
    tags: union(tags, { RegionRole: 'DR-USA' })
  }
}
