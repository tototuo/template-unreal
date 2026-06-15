{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $ModuleName := Camel .Module.Name }}
#include "Modules/ModuleManager.h"

IMPLEMENT_MODULE(FDefaultModuleImpl, {{$ModuleName}}ViewModels)
