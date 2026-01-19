{{- define "devops-assessment-app.name" -}}
devops-assessment-app
{{- end -}}

{{- define "devops-assessment-app.fullname" -}}
{{ include "devops-assessment-app.name" . }}
{{- end -}}
