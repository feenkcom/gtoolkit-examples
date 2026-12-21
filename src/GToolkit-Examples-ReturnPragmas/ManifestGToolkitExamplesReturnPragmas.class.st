Class {
	#name : #ManifestGToolkitExamplesReturnPragmas,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Examples-ReturnPragmas'
}

{ #category : #dependencies }
ManifestGToolkitExamplesReturnPragmas class >> mustOnlyDependOn [
	^ {
		'GToolkit-Examples'.
		'Iceberg'.
		'Kernel'.
		'Refactoring-Core'.
	}
]

{ #category : #testing }
ManifestGToolkitExamplesReturnPragmas class >> shouldValidateBaseline [
	^ true
]
