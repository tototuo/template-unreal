{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $ModuleName := Camel .Module.Name }}
{{- $Class := printf "%s%s" $ModuleName (Camel .Interface.Name) }}
#include "{{$Class}}ViewModel.h"

{{- with .Interface }}
{{- range .Properties }}
{{- nl }}
void U{{$Class}}ViewModel::Set{{Camel .Name}}({{ueParam "In" .}})
{
	UE_MVVM_SET_PROPERTY_VALUE({{ueVar "" .}}, {{ueVar "In" .}});
}
{{- end }}
{{- end }}
