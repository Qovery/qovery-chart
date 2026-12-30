{{/*
Allow the release namespace to be overridden for multi-namespace deployments in combined charts
*/}}
{{- define "qoveryClusterGateway.namespace" -}}
{{- if .Values.namespaceOverride }}
{{- .Values.namespaceOverride }}
{{- else }}
{{- .Release.Namespace }}
{{- end }}
{{- end }}

{{/*
Namespace of the public Gateway; its EnvoyPatchPolicies must live in it.
*/}}
{{- define "qoveryClusterGateway.publicGatewayNamespace" -}}
{{- .Values.namespace | default .Release.Namespace }}
{{- end }}

{{/*
xDS listener name of a public Gateway listener, under the v1 xDS name scheme.
Usage: include "qoveryClusterGateway.publicGatewayListenerName" (dict "context" $ "listener" "https")
*/}}
{{- define "qoveryClusterGateway.publicGatewayListenerName" -}}
{{- include "qoveryClusterGateway.publicGatewayNamespace" .context }}/qovery-cluster-public-gateway/{{ .listener }}
{{- end }}
