"
I declare the allowed dependencies of {{gtPackage:GToolkit-Examples-Zinc}}.
"
Class {
	#name : #ManifestGToolkitExamplesZinc,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Examples-Zinc'
}

{ #category : #dependencies }
ManifestGToolkitExamplesZinc class >> mustOnlyDependOn [
	^ {'Kernel'.
		'Network-Kernel'.
		'Zinc-HTTP'.
		'Zinc-Resource-Meta-Core'}
]
