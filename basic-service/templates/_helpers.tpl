{{/*
Expand the name of the chart.
*/}}
{{- define "basic-service.name" -}}
{{- default .Release.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "basic-service.labels" -}}
k8s-app: {{ include "basic-service.name" . }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "basic-service.selectorLabels" -}}
k8s-app: {{ include "basic-service.name" . }}
{{- end }}

{{/*
Determine if we should use StatefulSet
Logic: service.targetPort != null AND length(persistence.hostPaths) > 0
*/}}
{{- define "basic-service.useStatefulSet" -}}
{{- if and .Values.service.targetPort (not (empty .Values.persistence.hostPaths)) -}}
true
{{- end -}}
{{- end -}}
