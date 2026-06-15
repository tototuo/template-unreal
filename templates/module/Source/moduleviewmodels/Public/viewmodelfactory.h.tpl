{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $API_MACRO := printf "%sVIEWMODELS_API" (CAMEL .Module.Name) }}
{{- $ModuleName := Camel .Module.Name }}
#pragma once

#include "Kismet/BlueprintFunctionLibrary.h"
#include "{{$ModuleName}}ViewModelFactory.generated.h"

class UMVVMViewModelBase;

/**
 * Convenience factory for the {{$ModuleName}} viewmodels.
 */
UCLASS()
class {{$API_MACRO}} U{{$ModuleName}}ViewModelFactory : public UBlueprintFunctionLibrary
{
	GENERATED_BODY()

public:
	/**
	 * Create one (passive) ViewModel per {{$ModuleName}} interface, register each into the
	 * global viewmodel collection (UMVVMGameSubsystem::GetViewModelCollection, context name
	 * = interface name), and also return them as an array for convenience.
	 *
	 * The viewmodels are NOT connected to any data source — that is up to you: subscribe to
	 * the ApiGear publishers (or whatever) in your own code and push values into the
	 * viewmodels via their Set* functions. After calling this once, widgets can bind to the
	 * "Global View Model Collection" and pick a viewmodel by name without creating their own.
	 * The viewmodels are outered to the GameInstance, so they live as long as it does.
	 */
	UFUNCTION(BlueprintCallable, Category = "ApiGear|{{$ModuleName}}|ViewModel", meta = (WorldContext = "WorldContextObject"))
	static TArray<UMVVMViewModelBase*> Create{{$ModuleName}}ViewModels(UObject* WorldContextObject);
};
