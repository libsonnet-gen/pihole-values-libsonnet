{
  // Use an existing secret for the admin password.
  admin: {
    // Specify [annotations](docs/Values.md#admin.annotations) to be added to the secret
    withAnnotations(annotations): { admin+: { annotations: annotations } },
    // If set to false admin password will be disabled, adminPassword specified above and the pre-existing secret (if specified) will be ignored.
    //
    // Default: `true`
    withEnabled(enabled): { admin+: { enabled: enabled } },
    // Specify an existing secret to use as admin password
    //
    // Default: `""`
    withExistingSecret(existingSecret): { admin+: { existingSecret: existingSecret } },
    // Specify the key inside the secret to use
    //
    // Default: `"password"`
    withPasswordKey(passwordKey): { admin+: { passwordKey: passwordKey } },
  },
  antiaff: {
    // Transforms each element using the function f.
    mapNamespaces(f): { antiaff+: { namespaces: std.map(f, super.namespaces) } },
    // Here you can set the pihole release (you set in `helm install <releasename> ...`) you want to avoid
    //
    // Default: `"pihole1"`
    withAvoidRelease(avoidRelease): { antiaff+: { avoidRelease: avoidRelease } },
    // set to true to enable antiaffinity (example: 2 pihole DNS in the same cluster)
    //
    // Default: `false`
    withEnabled(enabled): { antiaff+: { enabled: enabled } },
    // Here you can pass namespaces to be part of those inclueded in anti-affinity
    withNamespaces(namespaces): { antiaff+: { namespaces: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
    // Here you can pass namespaces to be part of those inclueded in anti-affinity
    //
    // **Note:** This function appends passed data to existing values
    withNamespacesMixin(namespaces): { antiaff+: { namespaces+: if std.isArray(v=namespaces) then namespaces else [namespaces] } },
    // Here you can choose between preferred or required
    //
    // Default: `true`
    withStrict(strict): { antiaff+: { strict: strict } },
  },
  customVolumes: {
    // any volume type can be used here
    withConfig(config): { customVolumes+: { config: config } },
    // any volume type can be used here
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { customVolumes+: { config+: config } },
    // set this to true to enable custom volumes
    //
    // Default: `false`
    withEnabled(enabled): { customVolumes+: { enabled: enabled } },
  },
  dnsHostPort: {
    // set this to true to enable dnsHostPort
    //
    // Default: `false`
    withEnabled(enabled): { dnsHostPort+: { enabled: enabled } },
    // default port for this pod
    //
    // Default: `53`
    withPort(port): { dnsHostPort+: { port: port } },
  },
  // DNS MASQ settings
  dnsmasq: {
    // Transforms each element using the function f.
    mapAdditionalHostsEntries(f): { dnsmasq+: { additionalHostsEntries: std.map(f, super.additionalHostsEntries) } },
    // Transforms each element using the function f.
    mapCustomCnameEntries(f): { dnsmasq+: { customCnameEntries: std.map(f, super.customCnameEntries) } },
    // Transforms each element using the function f.
    mapCustomDnsEntries(f): { dnsmasq+: { customDnsEntries: std.map(f, super.customDnsEntries) } },
    // Transforms each element using the function f.
    mapStaticDhcpEntries(f): { dnsmasq+: { staticDhcpEntries: std.map(f, super.staticDhcpEntries) } },
    // Transforms each element using the function f.
    mapUpstreamServers(f): { dnsmasq+: { upstreamServers: std.map(f, super.upstreamServers) } },
    // Dnsmasq reads the /etc/hosts file to resolve ips. You can add additional entries if you like
    withAdditionalHostsEntries(additionalHostsEntries): { dnsmasq+: { additionalHostsEntries: if std.isArray(v=additionalHostsEntries) then additionalHostsEntries else [additionalHostsEntries] } },
    // Dnsmasq reads the /etc/hosts file to resolve ips. You can add additional entries if you like
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalHostsEntriesMixin(additionalHostsEntries): { dnsmasq+: { additionalHostsEntries+: if std.isArray(v=additionalHostsEntries) then additionalHostsEntries else [additionalHostsEntries] } },
    // Here we specify custom cname entries that should point to `A` records or elements in customDnsEntries array. The format should be: - cname=cname.foo.bar,foo.bar - cname=cname.bar.foo,bar.foo - cname=cname record,dns record
    withCustomCnameEntries(customCnameEntries): { dnsmasq+: { customCnameEntries: if std.isArray(v=customCnameEntries) then customCnameEntries else [customCnameEntries] } },
    // Here we specify custom cname entries that should point to `A` records or elements in customDnsEntries array. The format should be: - cname=cname.foo.bar,foo.bar - cname=cname.bar.foo,bar.foo - cname=cname record,dns record
    //
    // **Note:** This function appends passed data to existing values
    withCustomCnameEntriesMixin(customCnameEntries): { dnsmasq+: { customCnameEntries+: if std.isArray(v=customCnameEntries) then customCnameEntries else [customCnameEntries] } },
    // Add custom dns entries to override the dns resolution. All lines will be added to the pihole dnsmasq configuration.
    withCustomDnsEntries(customDnsEntries): { dnsmasq+: { customDnsEntries: if std.isArray(v=customDnsEntries) then customDnsEntries else [customDnsEntries] } },
    // Add custom dns entries to override the dns resolution. All lines will be added to the pihole dnsmasq configuration.
    //
    // **Note:** This function appends passed data to existing values
    withCustomDnsEntriesMixin(customDnsEntries): { dnsmasq+: { customDnsEntries+: if std.isArray(v=customDnsEntries) then customDnsEntries else [customDnsEntries] } },
    // Other options
    withCustomSettings(customSettings): { dnsmasq+: { customSettings: customSettings } },
    // Load custom user configuration files from /etc/dnsmasq.d
    //
    // Default: `true`
    withEnableCustomDnsMasq(enableCustomDnsMasq): { dnsmasq+: { enableCustomDnsMasq: enableCustomDnsMasq } },
    // Static DHCP config
    withStaticDhcpEntries(staticDhcpEntries): { dnsmasq+: { staticDhcpEntries: if std.isArray(v=staticDhcpEntries) then staticDhcpEntries else [staticDhcpEntries] } },
    // Static DHCP config
    //
    // **Note:** This function appends passed data to existing values
    withStaticDhcpEntriesMixin(staticDhcpEntries): { dnsmasq+: { staticDhcpEntries+: if std.isArray(v=staticDhcpEntries) then staticDhcpEntries else [staticDhcpEntries] } },
    // Add upstream dns servers. All lines will be added to the pihole dnsmasq configuration
    withUpstreamServers(upstreamServers): { dnsmasq+: { upstreamServers: if std.isArray(v=upstreamServers) then upstreamServers else [upstreamServers] } },
    // Add upstream dns servers. All lines will be added to the pihole dnsmasq configuration
    //
    // **Note:** This function appends passed data to existing values
    withUpstreamServersMixin(upstreamServers): { dnsmasq+: { upstreamServers+: if std.isArray(v=upstreamServers) then upstreamServers else [upstreamServers] } },
  },
  doh: {
    // Transforms each element using the function f.
    mapCommand(f): { doh+: { command: std.map(f, super.command) } },
    monitoring: {
      podMonitor: {
        // Default: `false`
        withEnabled(enabled): { doh+: { monitoring+: { podMonitor+: { enabled: enabled } } } },
      },
      withPodMonitor(podMonitor): { doh+: { monitoring+: { podMonitor: podMonitor } } },
      // **Note:** This function merges passed data with existing values
      withPodMonitorMixin(podMonitor): { doh+: { monitoring+: { podMonitor+: podMonitor } } },
    },
    // Probes configuration
    probes: {
      // Configure the healthcheck for the doh container
      liveness: {
        // customize the liveness probe
        probe: {
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { doh+: { probes+: { liveness+: { probe+: { exec+: { command: std.map(f, super.command) } } } } } },
            withCommand(command): { doh+: { probes+: { liveness+: { probe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { doh+: { probes+: { liveness+: { probe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } } },
          },
          withExec(exec): { doh+: { probes+: { liveness+: { probe+: { exec: exec } } } } },
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { doh+: { probes+: { liveness+: { probe+: { exec+: exec } } } } },
        },
        // set to true to enable liveness probe
        //
        // Default: `true`
        withEnabled(enabled): { doh+: { probes+: { liveness+: { enabled: enabled } } } },
        // defines the failure threshold for the liveness probe
        //
        // Default: `10`
        withFailureThreshold(failureThreshold): { doh+: { probes+: { liveness+: { failureThreshold: failureThreshold } } } },
        // defines the initial delay for the liveness probe
        //
        // Default: `60`
        withInitialDelaySeconds(initialDelaySeconds): { doh+: { probes+: { liveness+: { initialDelaySeconds: initialDelaySeconds } } } },
        // customize the liveness probe
        withProbe(probe): { doh+: { probes+: { liveness+: { probe: probe } } } },
        // customize the liveness probe
        //
        // **Note:** This function merges passed data with existing values
        withProbeMixin(probe): { doh+: { probes+: { liveness+: { probe+: probe } } } },
        // defines the timeout in secondes for the liveness probe
        //
        // Default: `5`
        withTimeoutSeconds(timeoutSeconds): { doh+: { probes+: { liveness+: { timeoutSeconds: timeoutSeconds } } } },
      },
      readiness: {
        // customize the readiness probe
        probe: {
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { doh+: { probes+: { readiness+: { probe+: { exec+: { command: std.map(f, super.command) } } } } } },
            withCommand(command): { doh+: { probes+: { readiness+: { probe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { doh+: { probes+: { readiness+: { probe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } } },
          },
          withExec(exec): { doh+: { probes+: { readiness+: { probe+: { exec: exec } } } } },
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { doh+: { probes+: { readiness+: { probe+: { exec+: exec } } } } },
        },
        // set to true to enable readiness probe
        //
        // Default: `true`
        withEnabled(enabled): { doh+: { probes+: { readiness+: { enabled: enabled } } } },
        // defines the failure threshold for the readiness probe
        //
        // Default: `10`
        withFailureThreshold(failureThreshold): { doh+: { probes+: { readiness+: { failureThreshold: failureThreshold } } } },
        // defines the initial delay for the readiness probe
        //
        // Default: `60`
        withInitialDelaySeconds(initialDelaySeconds): { doh+: { probes+: { readiness+: { initialDelaySeconds: initialDelaySeconds } } } },
        // customize the readiness probe
        withProbe(probe): { doh+: { probes+: { readiness+: { probe: probe } } } },
        // customize the readiness probe
        //
        // **Note:** This function merges passed data with existing values
        withProbeMixin(probe): { doh+: { probes+: { readiness+: { probe+: probe } } } },
        // defines the timeout in secondes for the readiness probe
        //
        // Default: `5`
        withTimeoutSeconds(timeoutSeconds): { doh+: { probes+: { readiness+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Configure the healthcheck for the doh container
      withLiveness(liveness): { doh+: { probes+: { liveness: liveness } } },
      // Configure the healthcheck for the doh container
      //
      // **Note:** This function merges passed data with existing values
      withLivenessMixin(liveness): { doh+: { probes+: { liveness+: liveness } } },
      withReadiness(readiness): { doh+: { probes+: { readiness: readiness } } },
      // **Note:** This function merges passed data with existing values
      withReadinessMixin(readiness): { doh+: { probes+: { readiness+: readiness } } },
    },
    // Custom command to the DoH container
    withCommand(command): { doh+: { command: if std.isArray(v=command) then command else [command] } },
    // Custom command to the DoH container
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { doh+: { command+: if std.isArray(v=command) then command else [command] } },
    // set to true to enabled DNS over HTTPs via cloudflared
    //
    // Default: `false`
    withEnabled(enabled): { doh+: { enabled: enabled } },
    // Here you can pass environment variables to the DoH container, for example:
    withEnvVars(envVars): { doh+: { envVars: envVars } },
    // Here you can pass environment variables to the DoH container, for example:
    //
    // **Note:** This function merges passed data with existing values
    withEnvVarsMixin(envVars): { doh+: { envVars+: envVars } },
    withMonitoring(monitoring): { doh+: { monitoring: monitoring } },
    // **Note:** This function merges passed data with existing values
    withMonitoringMixin(monitoring): { doh+: { monitoring+: monitoring } },
    // name
    //
    // Default: `"cloudflared"`
    withName(name): { doh+: { name: name } },
    // Probes configuration
    withProbes(probes): { doh+: { probes: probes } },
    // Probes configuration
    //
    // **Note:** This function merges passed data with existing values
    withProbesMixin(probes): { doh+: { probes+: probes } },
    // Pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { doh+: { pullPolicy: pullPolicy } },
    // repository
    //
    // Default: `"crazymax/cloudflared"`
    withRepository(repository): { doh+: { repository: repository } },
    // Default: `"latest"`
    withTag(tag): { doh+: { tag: tag } },
  },
  dualStack: {
    // set this to true to enable creation of DualStack services or creation of separate IPv6 services if `serviceDns.type` is set to `"LoadBalancer"`
    //
    // Default: `false`
    withEnabled(enabled): { dualStack+: { enabled: enabled } },
  },
  // extraEnvironmentVars is a list of extra enviroment variables to set for pihole to use. You can use either scalars or project cm, secrets or pod fields via valueFrom
  extraEnvVars: {
    // Default: `"all"`
    withFtlconfDnsListeningMode(ftlconfDnsListeningMode): { extraEnvVars+: { FTLCONF_dns_listeningMode: ftlconfDnsListeningMode } },
  },
  image: {
    // the pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // the repostory to pull the image from
    //
    // Default: `"pihole/pihole"`
    withRepository(repository): { image+: { repository: repository } },
    // the docker tag, if left empty it will get it from the chart's appVersion
    //
    // Default: `""`
    withTag(tag): { image+: { tag: tag } },
  },
  // Configuration for the Ingress
  ingress: {
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    // Annotations for the ingress
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Annotations for the ingress
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Generate a Ingress resource
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  monitoring: {
    // Preferably adding prometheus scrape annotations rather than enabling podMonitor.
    podMonitor: {
      // set this to true to enable podMonitor
      //
      // Default: `false`
      withEnabled(enabled): { monitoring+: { podMonitor+: { enabled: enabled } } },
    },
    // Sidecar configuration
    sidecar: {
      image: {
        // Default: `"IfNotPresent"`
        withPullPolicy(pullPolicy): { monitoring+: { sidecar+: { image+: { pullPolicy: pullPolicy } } } },
        // the repository to use
        //
        // Default: `"ekofr/pihole-exporter"`
        withRepository(repository): { monitoring+: { sidecar+: { image+: { repository: repository } } } },
        // Default: `"v1.0.0"`
        withTag(tag): { monitoring+: { sidecar+: { image+: { tag: tag } } } },
      },
      resources: {
        limits: {
          // Default: `"128Mi"`
          withMemory(memory): { monitoring+: { sidecar+: { resources+: { limits+: { memory: memory } } } } },
        },
        withLimits(limits): { monitoring+: { sidecar+: { resources+: { limits: limits } } } },
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { monitoring+: { sidecar+: { resources+: { limits+: limits } } } },
      },
      // set this to true to enable podMonitor as sidecar
      //
      // Default: `false`
      withEnabled(enabled): { monitoring+: { sidecar+: { enabled: enabled } } },
      withImage(image): { monitoring+: { sidecar+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { monitoring+: { sidecar+: { image+: image } } },
      // Default: `9617`
      withPort(port): { monitoring+: { sidecar+: { port: port } } },
      withResources(resources): { monitoring+: { sidecar+: { resources: resources } } },
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { monitoring+: { sidecar+: { resources+: resources } } },
    },
    // Preferably adding prometheus scrape annotations rather than enabling podMonitor.
    withPodMonitor(podMonitor): { monitoring+: { podMonitor: podMonitor } },
    // Preferably adding prometheus scrape annotations rather than enabling podMonitor.
    //
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { monitoring+: { podMonitor+: podMonitor } },
    // Sidecar configuration
    withSidecar(sidecar): { monitoring+: { sidecar: sidecar } },
    // Sidecar configuration
    //
    // **Note:** This function merges passed data with existing values
    withSidecarMixin(sidecar): { monitoring+: { sidecar+: sidecar } },
  },
  // `spec.PersitentVolumeClaim` configuration
  persistentVolumeClaim: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistentVolumeClaim+: { accessModes: std.map(f, super.accessModes) } },
    withAccessModes(accessModes): { persistentVolumeClaim+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistentVolumeClaim+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Annotations for the `PersitentVolumeClaim`
    withAnnotations(annotations): { persistentVolumeClaim+: { annotations: annotations } },
    // Annotations for the `PersitentVolumeClaim`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistentVolumeClaim+: { annotations+: annotations } },
    // set to true to use pvc
    //
    // Default: `false`
    withEnabled(enabled): { persistentVolumeClaim+: { enabled: enabled } },
    // volume claim size
    //
    // Default: `"500Mi"`
    withSize(size): { persistentVolumeClaim+: { size: size } },
  },
  // configure a Pod Disruption Budget
  podDisruptionBudget: {
    // set to true to enable creating the PDB
    //
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // minimum number of pods Kubernetes should try to have running at all times
    //
    // Default: `1`
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
  },
  podDnsConfig: {
    // Transforms each element using the function f.
    mapNameservers(f): { podDnsConfig+: { nameservers: std.map(f, super.nameservers) } },
    // Default: `true`
    withEnabled(enabled): { podDnsConfig+: { enabled: enabled } },
    withNameservers(nameservers): { podDnsConfig+: { nameservers: if std.isArray(v=nameservers) then nameservers else [nameservers] } },
    // **Note:** This function appends passed data to existing values
    withNameserversMixin(nameservers): { podDnsConfig+: { nameservers+: if std.isArray(v=nameservers) then nameservers else [nameservers] } },
    // Default: `"None"`
    withPolicy(policy): { podDnsConfig+: { policy: policy } },
  },
  // Probes configuration
  probes: {
    // probes.liveness -- Configure the healthcheck for the ingress controller
    liveness: {
      // Transforms each element using the function f.
      mapCommand(f): { probes+: { liveness+: { command: std.map(f, super.command) } } },
      withCommand(command): { probes+: { liveness+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { probes+: { liveness+: { command+: if std.isArray(v=command) then command else [command] } } },
      // Default: `true`
      withEnabled(enabled): { probes+: { liveness+: { enabled: enabled } } },
      // threshold until the probe is considered failing
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { probes+: { liveness+: { failureThreshold: failureThreshold } } },
      // wait time before trying the liveness probe
      //
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { liveness+: { initialDelaySeconds: initialDelaySeconds } } },
      // timeout in seconds
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { probes+: { liveness+: { timeoutSeconds: timeoutSeconds } } },
      // Generate a liveness probe 'type' defaults to command, can be set to 'httpGet' to use a HTTP GET type liveness probe.
      //
      // Default: `"command"`
      withType(type): { probes+: { liveness+: { type: type } } },
    },
    readiness: {
      // Transforms each element using the function f.
      mapCommand(f): { probes+: { readiness+: { command: std.map(f, super.command) } } },
      withCommand(command): { probes+: { readiness+: { command: if std.isArray(v=command) then command else [command] } } },
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { probes+: { readiness+: { command+: if std.isArray(v=command) then command else [command] } } },
      // Default: `true`
      withEnabled(enabled): { probes+: { readiness+: { enabled: enabled } } },
      // threshold until the probe is considered failing
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { probes+: { readiness+: { failureThreshold: failureThreshold } } },
      // wait time before trying the readiness probe
      //
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { probes+: { readiness+: { initialDelaySeconds: initialDelaySeconds } } },
      // timeout in seconds
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { probes+: { readiness+: { timeoutSeconds: timeoutSeconds } } },
      // Generate a readiness probe 'type' defaults to command, can be set to 'httpGet' to use a HTTP GET type readiness probe.
      //
      // Default: `"command"`
      withType(type): { probes+: { readiness+: { type: type } } },
    },
    // probes.liveness -- Configure the healthcheck for the ingress controller
    withLiveness(liveness): { probes+: { liveness: liveness } },
    // probes.liveness -- Configure the healthcheck for the ingress controller
    //
    // **Note:** This function merges passed data with existing values
    withLivenessMixin(liveness): { probes+: { liveness+: liveness } },
    withReadiness(readiness): { probes+: { readiness: readiness } },
    // **Note:** This function merges passed data with existing values
    withReadinessMixin(readiness): { probes+: { readiness+: readiness } },
  },
  // Configuration for the DHCP service on port 67
  serviceDhcp: {
    // Annotations for the DHCP service
    withAnnotations(annotations): { serviceDhcp+: { annotations: annotations } },
    // Annotations for the DHCP service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceDhcp+: { annotations+: annotations } },
    // Generate a Service resource for DHCP traffic
    //
    // Default: `true`
    withEnabled(enabled): { serviceDhcp+: { enabled: enabled } },
    // `spec.externalTrafficPolicy` for the DHCP Service
    //
    // Default: `"Local"`
    withExternalTrafficPolicy(externalTrafficPolicy): { serviceDhcp+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Labels for the DHCP service
    withExtraLabels(extraLabels): { serviceDhcp+: { extraLabels: extraLabels } },
    // Labels for the DHCP service
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceDhcp+: { extraLabels+: extraLabels } },
    // `spec.loadBalancerClass` for the DHCP Service. Only used if type is LoadBalancer.
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { serviceDhcp+: { loadBalancerClass: loadBalancerClass } },
    // A fixed `spec.loadBalancerIP` for the DHCP Service
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { serviceDhcp+: { loadBalancerIP: loadBalancerIP } },
    // A fixed `spec.loadBalancerIP` for the IPv6 DHCP Service
    //
    // Default: `""`
    withLoadBalancerIPv6(loadBalancerIPv6): { serviceDhcp+: { loadBalancerIPv6: loadBalancerIPv6 } },
    // Optional node port for the DHCP service
    //
    // Default: `""`
    withNodePort(nodePort): { serviceDhcp+: { nodePort: nodePort } },
    // The port of the DHCP service
    //
    // Default: `67`
    withPort(port): { serviceDhcp+: { port: port } },
    // `spec.type` for the DHCP Service
    //
    // Default: `"NodePort"`
    withType(type): { serviceDhcp+: { type: type } },
  },
  // Configuration for the DNS service on port 53
  serviceDns: {
    // Annotations for the DNS service
    withAnnotations(annotations): { serviceDns+: { annotations: annotations } },
    // Annotations for the DNS service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceDns+: { annotations+: annotations } },
    // `spec.externalTrafficPolicy` for the DHCP Service
    //
    // Default: `"Local"`
    withExternalTrafficPolicy(externalTrafficPolicy): { serviceDns+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Labels for the DNS service
    withExtraLabels(extraLabels): { serviceDns+: { extraLabels: extraLabels } },
    // Labels for the DNS service
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceDns+: { extraLabels+: extraLabels } },
    // `spec.loadBalancerClass` for the DNS Service. Only used if type is LoadBalancer.
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { serviceDns+: { loadBalancerClass: loadBalancerClass } },
    // A fixed `spec.loadBalancerIP` for the DNS Service
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { serviceDns+: { loadBalancerIP: loadBalancerIP } },
    // A fixed `spec.loadBalancerIP` for the IPv6 DNS Service
    //
    // Default: `""`
    withLoadBalancerIPv6(loadBalancerIPv6): { serviceDns+: { loadBalancerIPv6: loadBalancerIPv6 } },
    // deploys a mixed (TCP + UDP) Service instead of separate ones
    //
    // Default: `false`
    withMixedService(mixedService): { serviceDns+: { mixedService: mixedService } },
    // Optional node port for the DNS service
    //
    // Default: `""`
    withNodePort(nodePort): { serviceDns+: { nodePort: nodePort } },
    // The port of the DNS service
    //
    // Default: `53`
    withPort(port): { serviceDns+: { port: port } },
    // `spec.type` for the DNS Service
    //
    // Default: `"NodePort"`
    withType(type): { serviceDns+: { type: type } },
  },
  // Configuration for the web interface service
  serviceWeb: {
    // Configuration for the HTTP web interface listener
    http: {
      // Generate a service for HTTP traffic
      //
      // Default: `true`
      withEnabled(enabled): { serviceWeb+: { http+: { enabled: enabled } } },
      // Optional node port for the web HTTP service
      //
      // Default: `""`
      withNodePort(nodePort): { serviceWeb+: { http+: { nodePort: nodePort } } },
      // The port of the web HTTP service
      //
      // Default: `80`
      withPort(port): { serviceWeb+: { http+: { port: port } } },
    },
    // Configuration for the HTTPS web interface listener
    https: {
      // Generate a service for HTTPS traffic
      //
      // Default: `true`
      withEnabled(enabled): { serviceWeb+: { https+: { enabled: enabled } } },
      // Optional node port for the web HTTPS service
      //
      // Default: `""`
      withNodePort(nodePort): { serviceWeb+: { https+: { nodePort: nodePort } } },
      // The port of the web HTTPS service
      //
      // Default: `443`
      withPort(port): { serviceWeb+: { https+: { port: port } } },
    },
    // Annotations for the DHCP service
    withAnnotations(annotations): { serviceWeb+: { annotations: annotations } },
    // Annotations for the DHCP service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceWeb+: { annotations+: annotations } },
    // `spec.externalTrafficPolicy` for the web interface Service
    //
    // Default: `"Local"`
    withExternalTrafficPolicy(externalTrafficPolicy): { serviceWeb+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Labels for the web interface service
    withExtraLabels(extraLabels): { serviceWeb+: { extraLabels: extraLabels } },
    // Labels for the web interface service
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceWeb+: { extraLabels+: extraLabels } },
    // Configuration for the HTTP web interface listener
    withHttp(http): { serviceWeb+: { http: http } },
    // Configuration for the HTTP web interface listener
    //
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { serviceWeb+: { http+: http } },
    // Configuration for the HTTPS web interface listener
    withHttps(https): { serviceWeb+: { https: https } },
    // Configuration for the HTTPS web interface listener
    //
    // **Note:** This function merges passed data with existing values
    withHttpsMixin(https): { serviceWeb+: { https+: https } },
    // `spec.loadBalancerClass` for the web interface Service. Only used if type is LoadBalancer.
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { serviceWeb+: { loadBalancerClass: loadBalancerClass } },
    // A fixed `spec.loadBalancerIP` for the web interface Service
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { serviceWeb+: { loadBalancerIP: loadBalancerIP } },
    // A fixed `spec.loadBalancerIP` for the IPv6 web interface Service
    //
    // Default: `""`
    withLoadBalancerIPv6(loadBalancerIPv6): { serviceWeb+: { loadBalancerIPv6: loadBalancerIPv6 } },
    // `spec.type` for the web interface Service
    //
    // Default: `"ClusterIP"`
    withType(type): { serviceWeb+: { type: type } },
  },
  // list of adlists to import during initial start of the container
  withAdlists(adlists): { adlists: adlists },
  // list of adlists to import during initial start of the container
  //
  // **Note:** This function merges passed data with existing values
  withAdlistsMixin(adlists): { adlists+: adlists },
  // Use an existing secret for the admin password.
  withAdmin(admin): { admin: admin },
  // Use an existing secret for the admin password.
  //
  // **Note:** This function merges passed data with existing values
  withAdminMixin(admin): { admin+: admin },
  // Administrator password when not using an existing secret (see below)
  //
  // Default: `"admin"`
  withAdminPassword(adminPassword): { adminPassword: adminPassword },
  withAffinity(affinity): { affinity: affinity },
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  withAntiaff(antiaff): { antiaff: antiaff },
  // **Note:** This function merges passed data with existing values
  withAntiaffMixin(antiaff): { antiaff+: antiaff },
  // list of blacklisted domains to import during initial start of the container
  withBlacklist(blacklist): { blacklist: blacklist },
  // list of blacklisted domains to import during initial start of the container
  //
  // **Note:** This function merges passed data with existing values
  withBlacklistMixin(blacklist): { blacklist+: blacklist },
  withCapabilities(capabilities): { capabilities: capabilities },
  // **Note:** This function merges passed data with existing values
  withCapabilitiesMixin(capabilities): { capabilities+: capabilities },
  withCustomVolumes(customVolumes): { customVolumes: customVolumes },
  // **Note:** This function merges passed data with existing values
  withCustomVolumesMixin(customVolumes): { customVolumes+: customVolumes },
  // default upstream DNS 1 server to use
  //
  // Default: `"8.8.8.8"`
  withDNS1(dnS1): { DNS1: dnS1 },
  // default upstream DNS 2 server to use
  //
  // Default: `"8.8.4.4"`
  withDNS2(dnS2): { DNS2: dnS2 },
  // Additional annotations for the deployment
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // Additional annotations for the deployment
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  withDnsHostPort(dnsHostPort): { dnsHostPort: dnsHostPort },
  // **Note:** This function merges passed data with existing values
  withDnsHostPortMixin(dnsHostPort): { dnsHostPort+: dnsHostPort },
  // DNS MASQ settings
  withDnsmasq(dnsmasq): { dnsmasq: dnsmasq },
  // DNS MASQ settings
  //
  // **Note:** This function merges passed data with existing values
  withDnsmasqMixin(dnsmasq): { dnsmasq+: dnsmasq },
  withDoh(doh): { doh: doh },
  // **Note:** This function merges passed data with existing values
  withDohMixin(doh): { doh+: doh },
  withDualStack(dualStack): { dualStack: dualStack },
  // **Note:** This function merges passed data with existing values
  withDualStackMixin(dualStack): { dualStack+: dualStack },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // extraEnvironmentVars is a list of extra enviroment variables to set for pihole to use. You can use either scalars or project cm, secrets or pod fields via valueFrom
  withExtraEnvVars(extraEnvVars): { extraEnvVars: extraEnvVars },
  // extraEnvironmentVars is a list of extra enviroment variables to set for pihole to use. You can use either scalars or project cm, secrets or pod fields via valueFrom
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvVarsMixin(extraEnvVars): { extraEnvVars+: extraEnvVars },
  // extraEnvVarsSecret is a list of secrets to load in as environment variables.
  withExtraEnvVarsSecret(extraEnvVarsSecret): { extraEnvVarsSecret: extraEnvVarsSecret },
  // extraEnvVarsSecret is a list of secrets to load in as environment variables.
  //
  // **Note:** This function merges passed data with existing values
  withExtraEnvVarsSecretMixin(extraEnvVarsSecret): { extraEnvVarsSecret+: extraEnvVarsSecret },
  // any initContainers you might want to run before starting pihole
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // any initContainers you might want to run before starting pihole
  //
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // any extra kubernetes manifests you might want
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // any extra kubernetes manifests you might want
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // any extra volume mounts you might want
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: extraVolumeMounts },
  // any extra volume mounts you might want
  //
  // **Note:** This function merges passed data with existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: extraVolumeMounts },
  // any extra volumes you might want
  withExtraVolumes(extraVolumes): { extraVolumes: extraVolumes },
  // any extra volumes you might want
  //
  // **Note:** This function merges passed data with existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: extraVolumes },
  // values that should be added to pihole-FTL.conf. You can use either scalars or project cm, secrets or pod fields via valueFrom
  withFtl(ftl): { ftl: ftl },
  // values that should be added to pihole-FTL.conf. You can use either scalars or project cm, secrets or pod fields via valueFrom
  //
  // **Note:** This function merges passed data with existing values
  withFtlMixin(ftl): { ftl+: ftl },
  // should the container use host network
  //
  // Default: `"false"`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  // hostname of pod
  //
  // Default: `""`
  withHostname(hostname): { hostname: hostname },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Configuration for the Ingress
  withIngress(ingress): { ingress: ingress },
  // Configuration for the Ingress
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // The maximum number of Pods that can be created over the desired number of `ReplicaSet` during updating.
  //
  // Default: `1`
  withMaxSurge(maxSurge): { maxSurge: maxSurge },
  // The maximum number of Pods that can be unavailable during updating
  //
  // Default: `1`
  withMaxUnavailable(maxUnavailable): { maxUnavailable: maxUnavailable },
  withMonitoring(monitoring): { monitoring: monitoring },
  // **Note:** This function merges passed data with existing values
  withMonitoringMixin(monitoring): { monitoring+: monitoring },
  // Node selector values
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node selector values
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // `spec.PersitentVolumeClaim` configuration
  withPersistentVolumeClaim(persistentVolumeClaim): { persistentVolumeClaim: persistentVolumeClaim },
  // `spec.PersitentVolumeClaim` configuration
  //
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeClaimMixin(persistentVolumeClaim): { persistentVolumeClaim+: persistentVolumeClaim },
  // Additional annotations for pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Additional annotations for pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // configure a Pod Disruption Budget
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // configure a Pod Disruption Budget
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodDnsConfig(podDnsConfig): { podDnsConfig: podDnsConfig },
  // **Note:** This function merges passed data with existing values
  withPodDnsConfigMixin(podDnsConfig): { podDnsConfig+: podDnsConfig },
  // should container run in privileged mode
  //
  // Default: `"false"`
  withPrivileged(privileged): { privileged: privileged },
  // Probes configuration
  withProbes(probes): { probes: probes },
  // Probes configuration
  //
  // **Note:** This function merges passed data with existing values
  withProbesMixin(probes): { probes+: probes },
  // list of blacklisted regex expressions to import during initial start of the container
  withRegex(regex): { regex: regex },
  // list of blacklisted regex expressions to import during initial start of the container
  //
  // **Note:** This function merges passed data with existing values
  withRegexMixin(regex): { regex+: regex },
  // The number of replicas
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // lines, adjust them as necessary, and remove the curly braces after 'resources:'.
  withResources(resources): { resources: resources },
  // lines, adjust them as necessary, and remove the curly braces after 'resources:'.
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // The number of old ReplicaSets to retain to allow rollback
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Configuration for the DHCP service on port 67
  withServiceDhcp(serviceDhcp): { serviceDhcp: serviceDhcp },
  // Configuration for the DHCP service on port 67
  //
  // **Note:** This function merges passed data with existing values
  withServiceDhcpMixin(serviceDhcp): { serviceDhcp+: serviceDhcp },
  // Configuration for the DNS service on port 53
  withServiceDns(serviceDns): { serviceDns: serviceDns },
  // Configuration for the DNS service on port 53
  //
  // **Note:** This function merges passed data with existing values
  withServiceDnsMixin(serviceDns): { serviceDns+: serviceDns },
  // Configuration for the web interface service
  withServiceWeb(serviceWeb): { serviceWeb: serviceWeb },
  // Configuration for the web interface service
  //
  // **Note:** This function merges passed data with existing values
  withServiceWebMixin(serviceWeb): { serviceWeb+: serviceWeb },
  // The `spec.strategyTpye` for updates
  //
  // Default: `"RollingUpdate"`
  withStrategyType(strategyType): { strategyType: strategyType },
  // Toleration
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Toleration
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Specify a priorityClassName priorityClassName: ""  Reference: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Specify a priorityClassName priorityClassName: ""  Reference: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Default: `"pi.hole"`
  withVirtualHost(virtualHost): { virtualHost: virtualHost },
  // port the container should use to expose HTTP traffic
  //
  // Default: `"80"`
  withWebHttp(webHttp): { webHttp: webHttp },
  // port the container should use to expose HTTPS traffic
  //
  // Default: `"443"`
  withWebHttps(webHttps): { webHttps: webHttps },
  // list of whitelisted domains to import during initial start of the container
  withWhitelist(whitelist): { whitelist: whitelist },
  // list of whitelisted domains to import during initial start of the container
  //
  // **Note:** This function merges passed data with existing values
  withWhitelistMixin(whitelist): { whitelist+: whitelist },
}
