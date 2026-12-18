Class {
	#name : #ManifestGToolkitExamplesReturnPragmas,
	#superclass : #PackageManifest,
	#category : #'GToolkit-Examples-ReturnPragmas'
}

{ #category : #dependencies }
ManifestGToolkitExamplesReturnPragmas class >> mustOnlyDependOn [
	^ {'Iceberg'.
		'Kernel'.
		'Refactoring-Core'}
]

{ #category : #testing }
ManifestGToolkitExamplesReturnPragmas class >> shouldValidateBaseline [
	^ true
]
