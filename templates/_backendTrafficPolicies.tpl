{{- define "gitea.backendTrafficPolicies.annotations" -}}
{{- with .Values.gatewayAPI.envoy.backendTrafficPolicies.annotations }}
{{- toYaml . -}}
{{- end }}
{{- end }}

{{- define "gitea.backendTrafficPolicies.enabled" -}}
{{- if and .Values.gatewayAPI.enabled .Values.gatewayAPI.envoy.backendTrafficPolicies.enabled -}}
true
{{- else -}}
false
{{- end -}}
{{- end }}

{{- define "gitea.backendTrafficPolicies.labels" -}}
{{ include "gitea.labels" . }}
{{- with .Values.gatewayAPI.envoy.backendTrafficPolicies.labels }}
{{ toYaml . }}
{{- end }}
{{- end }}