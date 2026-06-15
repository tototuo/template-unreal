{{ template "copyright" }}
{{ template "generated_warning" }}
{{- $ModuleName := Camel .Module.Name }}
using UnrealBuildTool;
using System.IO;

public class {{$ModuleName}}ViewModels : ModuleRules
{
	public {{$ModuleName}}ViewModels(ReadOnlyTargetRules Target) : base(Target)
	{
		PCHUsage = ModuleRules.PCHUsageMode.UseExplicitOrSharedPCHs;
		#if UE_5_2_OR_LATER
			IWYUSupport = IWYUSupport.Full;
		#else
			bEnforceIWYU = true;
		#endif

		PublicDependencyModuleNames.AddRange(
			new string[]
			{
				"Core",
				"CoreUObject",
				"Engine",
				// MVVM runtime: UMVVMViewModelBase + UE_MVVM_SET_PROPERTY_VALUE + collection
				"ModelViewViewModel",
				"FieldNotification",
				// the generated API module, only for the data types (enums / structs)
				// used as property types. No interface / publisher / OLink coupling.
				"{{$ModuleName}}API"
{{- range $idx, $elem := .Module.Imports }}
				, "{{Camel .Name}}API"
{{- end }}
			}
			);

		PrivateDependencyModuleNames.AddRange(
			new string[]
			{
			}
			);
	}
}
