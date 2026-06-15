{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $ModuleName := Camel .Module.Name }}
#include "{{$ModuleName}}ViewModelFactory.h"
#include "MVVMViewModelBase.h"
#include "MVVMGameSubsystem.h"
#include "Types/MVVMViewModelCollection.h"
#include "Types/MVVMViewModelContext.h"
#include "Engine/GameInstance.h"
#include "Kismet/GameplayStatics.h"
{{- range .Module.Interfaces }}
{{- $class := printf "%s%s" $ModuleName (Camel .Name) }}
#include "{{$class}}ViewModel.h"
{{- end }}

TArray<UMVVMViewModelBase*> U{{$ModuleName}}ViewModelFactory::Create{{$ModuleName}}ViewModels(UObject* WorldContextObject)
{
	TArray<UMVVMViewModelBase*> Result;

	UGameInstance* GameInstance = UGameplayStatics::GetGameInstance(WorldContextObject);
	if (!GameInstance)
	{
		return Result;
	}

	// Global viewmodel collection (widgets resolve from "Global View Model Collection").
	UMVVMViewModelCollectionObject* Collection = nullptr;
	if (UMVVMGameSubsystem* MVVMSubsystem = GameInstance->GetSubsystem<UMVVMGameSubsystem>())
	{
		Collection = MVVMSubsystem->GetViewModelCollection();
	}
{{- range .Module.Interfaces }}
{{- $class := printf "%s%s" $ModuleName (Camel .Name) }}

	{
		U{{$class}}ViewModel* ViewModel = NewObject<U{{$class}}ViewModel>(GameInstance);
		if (Collection)
		{
			FMVVMViewModelContext Context;
			Context.ContextClass = U{{$class}}ViewModel::StaticClass();
			Context.ContextName = TEXT("{{Camel .Name}}");
			Collection->AddViewModelInstance(Context, ViewModel);
		}
		Result.Add(ViewModel);
	}
{{- end }}

	return Result;
}
