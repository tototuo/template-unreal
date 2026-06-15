{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $API_MACRO := printf "%sVIEWMODELS_API" (CAMEL .Module.Name) }}
{{- $ModuleName := Camel .Module.Name }}
#pragma once

{{- $Class := printf "%s%s" $ModuleName (Camel .Interface.Name) }}
{{- $Category := printf "ApiGear|%s|%s|ViewModel" $ModuleName (Camel .Interface.Name) }}
#include "MVVMViewModelBase.h"
#include "{{$ModuleName}}/Generated/api/{{$ModuleName}}_data.h"
#include "{{$Class}}ViewModel.generated.h"

{{- with .Interface }}
{{- nl }}
/**
 * ViewModel for {{$Class}}.
 *
 * A passive Model-View-ViewModel data holder: one FieldNotify property per
 * {{$Class}} property. It has no knowledge of ApiGear, the interface, or its
 * publisher — whoever owns this viewmodel pushes values in, and widgets bind to
 * the FieldNotify properties.
 *
 * Each property follows the engine's settable-FieldNotify pattern (cf. UMG's
 * UCheckBox): a BlueprintSetter UFUNCTION that calls UE_MVVM_SET_PROPERTY_VALUE.
 * Setting it (Blueprint "Set <Prop>" node, or C++ Set<Prop>()) runs the setter
 * and broadcasts the change to bound widgets. (The literal "Set with Broadcast"
 * variable node is only generated for Blueprint-authored viewmodels — C++ FieldNotify
 * properties never get it; the BlueprintSetter is the C++ equivalent.)
 */
UCLASS(BlueprintType, Blueprintable)
class {{$API_MACRO}} U{{$Class}}ViewModel : public UMVVMViewModelBase
{
	GENERATED_BODY()

private:
	// ---- Bindable state (bind these in UMG) ----
{{- range $i, $e := .Properties }}
{{- if $i }}{{nl}}{{ end }}
{{- if .Description }}
	/** {{.Description}} */
{{- end }}
	UPROPERTY(BlueprintReadWrite, Transient, FieldNotify, Getter = "Get{{Camel .Name}}", Setter = "Set{{Camel .Name}}", BlueprintGetter = "Get{{Camel .Name}}", BlueprintSetter = "Set{{Camel .Name}}", Category = "{{$Category}}", meta = (AllowPrivateAccess))
	{{ueReturn "" .}} {{ueVar "" .}}{ {{- ueDefault "" . -}} };
{{- end }}

public:
	// ---- Getters (BlueprintGetter) ----
{{- range .Properties }}
	UFUNCTION(BlueprintGetter)
	{{ueReturn "" .}} Get{{Camel .Name}}() const { return {{ueVar "" .}}; }
{{- end }}

	// ---- Setters (BlueprintSetter): set value + broadcast to bound widgets ----
{{- range .Properties }}
	UFUNCTION(BlueprintSetter)
	void Set{{Camel .Name}}({{ueParam "In" .}});
{{- end }}
};
{{- end }}
